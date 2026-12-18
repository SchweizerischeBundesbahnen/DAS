import 'dart:collection';

import 'package:collection/collection.dart';
import 'package:core_data/component.dart';
import 'package:logging/logging.dart';
import 'package:sfera/component.dart';
import 'package:sfera/src/data/dto/general_jp_information_dto.dart';
import 'package:sfera/src/data/dto/journey_profile_dto.dart';
import 'package:sfera/src/data/dto/multilingual_text_dto.dart';
import 'package:sfera/src/data/dto/operational_indication_nsp_dto.dart';
import 'package:sfera/src/data/dto/related_train_information_dto.dart';
import 'package:sfera/src/data/dto/segment_profile_dto.dart';
import 'package:sfera/src/data/dto/segment_profile_list_dto.dart';
import 'package:sfera/src/data/dto/temporary_constraints_dto.dart';
import 'package:sfera/src/data/dto/train_characteristics_dto.dart';
import 'package:sfera/src/data/dto/train_identification_dto.dart';
import 'package:sfera/src/data/mapper/segment_profile_mapper.dart';
import 'package:sfera/src/data/mapper/short_term_change_mapper.dart';
import 'package:sfera/src/data/mapper/speed_mapper.dart';
import 'package:sfera/src/data/mapper/track_equipment_mapper.dart';
import 'package:sfera/src/model/journey/bracket_station.dart';

final _log = Logger('SferaModelMapper');

/// Used to map SFERA data to [Journey] with relevant [Metadata].
class SferaModelMapper._() {
  static Journey mapToJourney({
    required JourneyProfileDto journeyProfile,
    List<SegmentProfileDto> segmentProfiles = const [],
    List<TrainCharacteristicsDto> trainCharacteristics = const [],
    RelatedTrainInformationDto? relatedTrainInformation,
  }) {
    try {
      return _tryMapToJourney(
        journeyProfile,
        segmentProfiles,
        trainCharacteristics,
        relatedTrainInformation,
      );
    } catch (e, s) {
      _log.severe('Error mapping journey-/segment profiles to journey:', e, s);
      return Journey.invalid();
    }
  }

  static Journey _tryMapToJourney(
    JourneyProfileDto journeyProfile,
    List<SegmentProfileDto> segmentProfiles,
    List<TrainCharacteristicsDto> trainCharacteristics,
    RelatedTrainInformationDto? relatedTrainInformation,
  ) {
    final journeyData = <BaseData>[];

    final segmentProfileReferences = journeyProfile.segmentProfileReferences.toList();

    final segmentJourneyData = segmentProfileReferences
        .mapIndexed((index, reference) => SegmentProfileMapper.parseSegmentProfile(reference, index, segmentProfiles))
        .flattened;

    final calculatedSpeeds = _parseCalculatedSpeeds(journeyProfile, segmentJourneyData.whereType<ServicePoint>());
    journeyData.addAll(segmentJourneyData);

    final trackEquipmentSegments = TrackEquipmentMapper.parseSegments(segmentProfileReferences, segmentProfiles);

    final servicePoints = journeyData.whereType<ServicePoint>().sortedBy((sP) => sP.order);
    final spOrders = servicePoints.map((s) => s.order).toSet();

    final additionalSpeedRestrictions = _parseAdditionalSpeedRestrictions(journeyProfile, servicePoints);
    final displayedSpeedRestrictions = additionalSpeedRestrictions
        .where((asr) => asr.isDisplayed(trackEquipmentSegments))
        .toList();

    journeyData.addAll(_cabSignalingStart(trackEquipmentSegments));
    journeyData.addAll(_cabSignalingEnd(trackEquipmentSegments, journeyData));
    journeyData.addAll(_consolidateAdditionalSpeedRestrictions(journeyData, displayedSpeedRestrictions));
    journeyData.addAll(_parseOperationalIndications(segmentProfileReferences));
    journeyData.addAll(_parseTramAreas(segmentProfiles));
    journeyData.addAll(_parseShuntingMovements(segmentProfileReferences, segmentProfiles));

    final communicationChanges = _parseCommunicationNetworkChanges(segmentProfileReferences, segmentProfiles, spOrders);
    journeyData.addAll(communicationChanges);

    journeyData.sort();

    final suspiciousSegments = [
      ..._parseSuspiciousSegments(
        journeyProfile.generalJpInformation,
        segmentProfileReferences,
        journeyData,
      ),
      ..._parseInvalidSegments(segmentProfileReferences),
    ];
    _replaceAllInSuspiciousSegment(journeyData, suspiciousSegments);

    journeyData.sort();

    final journeyPoints = journeyData.whereType<JourneyPoint>().toList();

    final trainCharacteristic = _resolveFirstTrainCharacteristics(journeyProfile, trainCharacteristics);

    final lineSpeeds = SegmentProfileMapper.parseLineSpeeds(segmentProfiles);

    return Journey(
      metadata: Metadata(
        trainIdentification: journeyProfile.trainIdentification.toModel(
          operatingDay: journeyProfile.generalJpInformation?.tmsDataNsp?.operatingDayNspDto?.operatingDay,
        ),
        signaledPosition: _signaledPosition(relatedTrainInformation, segmentProfileReferences),
        additionalSpeedRestrictions: additionalSpeedRestrictions,
        delay: _parseDelay(relatedTrainInformation),
        anyOperationalArrivalDepartureTimes: servicePoints.any(
          (sP) => sP.arrivalDepartureTime?.hasAnyOperationalTime ?? false,
        ),
        nonStandardTrackEquipmentSegments: trackEquipmentSegments,
        bracketStationSegments: _parseBracketStationSegments(servicePoints),
        advisedSpeedSegments: SpeedMapper.advisedSpeeds(journeyProfile, segmentProfiles, journeyData),
        shortTermChanges: ShortTermChangeMapper.mapShortTermChanges(
          journeyProfile.generalJpInformation,
          servicePoints,
        ),
        availableBrakeSeries: _parseAvailableBrakeSeries(journeyPoints, lineSpeeds),
        communicationNetworkChanges: communicationChanges,
        brakeSeries:
            trainCharacteristic?.tcFeatures.trainCategoryCode != null &&
                trainCharacteristic?.tcFeatures.brakedWeightPercentage != null
            ? BrakeSeries(
                trainSeries: trainCharacteristic!.tcFeatures.trainCategoryCode!,
                brakedWeightPercentage: trainCharacteristic.tcFeatures.brakedWeightPercentage!,
              )
            : null,
        lineFootNoteLocations: _generateLineFootNoteLocationMap(journeyData.whereType<LineFootNote>()),
        radioContactLists: _parseContactLists(segmentProfileReferences, segmentProfiles),
        lineSpeeds: lineSpeeds,
        calculatedSpeeds: calculatedSpeeds,
        levelCrossingGroups: _parseLevelCrossingAndBaliseGroups(journeyPoints),
        switchbackStationMap: _parseSwitchbackStationMap(servicePoints),
        suspiciousSegments: suspiciousSegments,
      ),
      data: journeyData,
    );
  }

  static SignaledPosition? _signaledPosition(
    RelatedTrainInformationDto? relatedTrainInformation,
    List<SegmentProfileReferenceDto> segmentProfileReferences,
  ) {
    final positionSpeed = relatedTrainInformation?.ownTrain.trainLocationInformation?.positionSpeed;

    if (positionSpeed == null) return null;

    final positionSegmentIndex = segmentProfileReferences.indexWhere((it) => it.spId == positionSpeed.spId);
    if (positionSegmentIndex == -1) {
      _log.warning('Received position on unknown segment with spId: ${positionSpeed.spId}');
      return null;
    } else {
      return SignaledPosition(order: calculateOrder(positionSegmentIndex, positionSpeed.location));
    }
  }

  static List<AdditionalSpeedRestrictionData> _consolidateAdditionalSpeedRestrictions(
    List<BaseData> journeyData,
    List<AdditionalSpeedRestriction> restrictions,
  ) {
    if (restrictions.isEmpty) return [];

    restrictions.sort((a, b) => a.orderFrom.compareTo(b.orderFrom));

    final List<List<AdditionalSpeedRestriction>> grouped = [];
    var currentGroup = [restrictions.first];

    // Parallel ASRs
    for (int i = 1; i < restrictions.length; i++) {
      final current = restrictions[i];
      final lastInGroup = currentGroup.getHighestByOrderTo;

      if (current.orderFrom <= lastInGroup.orderTo) {
        currentGroup.add(current);
      } else {
        grouped.add(currentGroup);
        currentGroup = [current];
      }
    }
    grouped.add(currentGroup);

    // Sequential ASRs
    for (int i = 0; i < grouped.length; i++) {
      final currentGroup = grouped[i];
      // Don't group with other groups
      if (currentGroup.isGrouped) continue;

      for (int j = i + 1; j < grouped.length; j++) {
        final nextGroup = grouped[j];
        // Don't group with other groups
        if (nextGroup.isGrouped) break;
        if (currentGroup[0].speed != nextGroup[0].speed) break;

        final currentGroupEnd = currentGroup.getHighestByOrderTo.orderTo;
        final nextGroupStart = nextGroup.getLowestByOrderFrom.orderFrom;

        final elementsBetween = journeyData.where((it) => it.order >= currentGroupEnd && it.order <= nextGroupStart);
        if (elementsBetween.isNotEmpty) break;

        currentGroup.addAll(nextGroup);
        grouped.removeAt(j);
        j--;
      }
    }

    final result = <AdditionalSpeedRestrictionData>[];
    for (final group in grouped) {
      result.add(AdditionalSpeedRestrictionData.start(group));
      if (group.any((restriction) => restriction.needsEndMarker(journeyData))) {
        result.add(AdditionalSpeedRestrictionData.end(group));
      }
    }
    return result;
  }

  static List<AdditionalSpeedRestriction> _parseAdditionalSpeedRestrictions(
    JourneyProfileDto journeyProfile,
    List<ServicePoint> servicePoints,
  ) {
    final List<AdditionalSpeedRestriction> result = [];
    final segmentProfilesReferences = journeyProfile.segmentProfileReferences.toList();

    final Map<String?, _SegmentMapperData> segmentsData = {};

    for (int segmentIndex = 0; segmentIndex < segmentProfilesReferences.length; segmentIndex++) {
      final segmentProfileReference = segmentProfilesReferences[segmentIndex];

      for (final asrTemporaryConstrain in segmentProfileReference.asrTemporaryConstraints) {
        if (_shouldSkipAsrDueToJourneyTimes(servicePoints, asrTemporaryConstrain)) continue;

        final parallelAsrId = asrTemporaryConstrain.parallelAsrConstraintDto?.idNsp.id;
        segmentsData.putIfAbsent(parallelAsrId, () => _SegmentMapperData());
        final segmentData = segmentsData[parallelAsrId]!;

        switch (asrTemporaryConstrain.startEndQualifier) {
          case .starts:
            segmentData.startLocation = asrTemporaryConstrain.startLocation;
            segmentData.startIndex = segmentIndex;
            segmentData.startKmRef = asrTemporaryConstrain.kmRefStart;
            break;
          case .startsEnds:
            segmentData.startLocation = asrTemporaryConstrain.startLocation;
            segmentData.startIndex = segmentIndex;
            segmentData.startKmRef = asrTemporaryConstrain.kmRefStart;
            continue next;
          next:
          case .ends:
            segmentData.endLocation = asrTemporaryConstrain.endLocation;
            segmentData.endIndex = segmentIndex;
            segmentData.endKmRef = asrTemporaryConstrain.kmRefEnd;
            break;
          case .wholeSp:
            break;
        }

        if (segmentData.isComplete) {
          final speed =
              asrTemporaryConstrain.additionalSpeedRestriction?.asrSpeed ??
              asrTemporaryConstrain.parallelAsrConstraintDto?.speedNsp.speed;

          result.add(
            AdditionalSpeedRestriction(
              kmFrom: segmentData.startKmRef!,
              kmTo: segmentData.endKmRef!,
              orderFrom: segmentData.startOrder!,
              orderTo: segmentData.endOrder!,
              restrictionFrom: asrTemporaryConstrain.startTime,
              restrictionUntil: asrTemporaryConstrain.endTime,
              speed: speed,
              reason: asrTemporaryConstrain.temporaryConstraintReasons.toLocalizedString,
            ),
          );

          segmentsData.remove(parallelAsrId);
        }
      }
    }

    for (final segmentData in segmentsData.values) {
      if (segmentData.isIncomplete) {
        _log.warning('Incomplete additional speed restriction found: $segmentData');
      }
    }

    return result;
  }

  static bool _shouldSkipAsrDueToJourneyTimes(
    List<ServicePoint> servicePoints,
    TemporaryConstraintsDto asrTemporaryConstrain,
  ) {
    const timeBuffer = Duration(minutes: 30);

    final journeyStartTime = servicePoints.firstOrNull?.arrivalDepartureTime?.operationalDepartureTime;
    final journeyEndTime = servicePoints.lastOrNull?.arrivalDepartureTime?.operationalArrivalTime;

    final journeyStartMinusBuffer = journeyStartTime?.subtract(timeBuffer);
    final journeyEndPlusBuffer = journeyEndTime?.add(timeBuffer);

    // Skip ASR if it ends before the journey start time minus timeBuffer
    if (asrTemporaryConstrain.endTime != null &&
        journeyStartMinusBuffer != null &&
        asrTemporaryConstrain.endTime!.isBefore(journeyStartMinusBuffer)) {
      return true;
    }

    // Skip ASR if it starts after the journey end time plus timeBuffer
    if (asrTemporaryConstrain.startTime != null &&
        journeyEndPlusBuffer != null &&
        asrTemporaryConstrain.startTime!.isAfter(journeyEndPlusBuffer)) {
      return true;
    }

    return false;
  }

  static Iterable<CABSignaling> _cabSignalingStart(Iterable<NonStandardTrackEquipmentSegment> trackEquipmentSegments) {
    return trackEquipmentSegments.withCABSignalingStart.map(
      (element) => CABSignaling(isStart: true, order: element.startOrder!, kilometre: element.startKm),
    );
  }

  /// Returns CAB signaling end for ETCS level 2 segments.
  ///
  /// NewLineSpeed is delivered by TMS VAD at the end location of an ETCS level 2 segment.
  /// NewLineSpeed needs to be added to [journeyData] first to get speedData for CAB signaling end.
  ///
  /// Used NewLineSpeed for CAB signaling end will be removed from [journeyData]
  static Iterable<CABSignaling> _cabSignalingEnd(
    Iterable<NonStandardTrackEquipmentSegment> trackEquipmentSegments,
    List<BaseData> journeyData,
  ) {
    final cabEndSpeedChanges = <BaseData>[];
    final cabSignalingEnds = <CABSignaling>[];
    for (final segment in trackEquipmentSegments.withCABSignalingEnd) {
      final speedChange = journeyData.firstWhereOrNull(
        (data) => data.dataType == .speedChange && data.order == segment.endOrder,
      );
      if (speedChange != null) {
        cabEndSpeedChanges.add(speedChange);
      }
      cabSignalingEnds.add(
        CABSignaling(
          isStart: false,
          order: segment.endOrder!,
          kilometre: segment.endKm,
        ),
      );
    }

    // remove SpeedChange that were used for CAB signaling end
    for (final speedChange in cabEndSpeedChanges) {
      journeyData.remove(speedChange);
    }

    return cabSignalingEnds;
  }

  static List<CommunicationNetworkChange> _parseCommunicationNetworkChanges(
    List<SegmentProfileReferenceDto> segmentProfileReferences,
    List<SegmentProfileDto> segmentProfiles,
    Set<int> servicePointOrders,
  ) {
    final changes = segmentProfileReferences
        .mapIndexed((index, reference) {
          final segmentProfile = segmentProfiles.firstMatch(reference);
          if (segmentProfile == null) return null;

          final kilometreMap = parseKilometre(segmentProfile);
          final communicationNetworks = segmentProfile.contextInformation?.communicationNetworks;

          return communicationNetworks?.map((element) {
            if (element.startLocation != element.endLocation) {
              _log.warning(
                'CommunicationNetwork found without identical location (start=${element.startLocation} end=${element.endLocation}).',
              );
            }
            // Simple Inter Modal network changes are displayed as foot notes and ignored in metadata
            // https://github.com/SchweizerischeBundesbahnen/DAS/issues/1126
            if (element.communicationNetworkType == .sim) return null;

            final order = calculateOrder(index, element.startLocation);

            return CommunicationNetworkChange(
              communicationNetworkType: element.communicationNetworkType.communicationNetworkType!,
              order: order,
              isServicePoint: servicePointOrders.contains(order),
              kilometre: kilometreMap[element.startLocation] ?? const [],
            );
          });
        })
        .nonNulls
        .flattened
        .nonNulls
        .toList();

    return changes;
  }

  static Iterable<RadioContactList> _parseContactLists(
    List<SegmentProfileReferenceDto> segmentProfileReferences,
    List<SegmentProfileDto> segmentProfiles,
  ) {
    return segmentProfileReferences
        .mapIndexed((index, reference) {
          final segmentProfile = segmentProfiles.firstMatch(reference);
          if (segmentProfile == null) return null;

          final contactLists = segmentProfile.contextInformation?.contactLists;

          // Simple Inter Modal network changes are identified by having unequal start and end locations
          // filter these, since they are displayed as foot notes and ignored in metadata
          // https://github.com/SchweizerischeBundesbahnen/DAS/issues/1126
          final relevantContactLists = contactLists?.whereNot((it) => it.startLocation != it.endLocation);
          return relevantContactLists?.map((contactList) {
            final identifiableContacts = contactList.contacts.where(
              (c) => c.otherContactType != null && c.otherContactType!.contactIdentifier != null,
            );
            return RadioContactList(
              order: calculateOrder(index, contactList.startLocation ?? 0),
              endOrder: calculateOrder(index, contactList.endLocation ?? 0),
              contacts: identifiableContacts.map(
                (e) => switch (e.mainContact) {
                  true => MainContact(
                    contactIdentifier: e.otherContactType!.contactIdentifier!,
                    contactRole: e.contactRole,
                  ),
                  false => SelectiveContact(
                    contactIdentifier: e.otherContactType!.contactIdentifier!,
                    contactRole: e.contactRole,
                  ),
                },
              ),
            );
          });
        })
        .nonNulls
        .flattened
        .toList();
  }

  static Set<BrakeSeries> _parseAvailableBrakeSeries(
    List<JourneyPoint> journeyPoints,
    SplayTreeMap<int, Iterable<TrainSeriesSpeed>> lineSpeeds,
  ) {
    final servicePoints = journeyPoints.whereType<ServicePoint>();
    final lastServicePoint = servicePoints.lastOrNull;

    final mainStation = lastServicePoint?.bracketMainStation;
    final excludedServicePoints = mainStation != null
        ? servicePoints.where((it) => it.bracketMainStation == mainStation).toSet()
        : {?lastServicePoint};

    final relevantJourneyPoints = journeyPoints.where((it) => !excludedServicePoints.contains(it));
    final speeds = relevantJourneyPoints.expand((it) => it.allStaticSpeeds).toList();

    final int? lineSpeedCutoffOrder = excludedServicePoints.map((it) => it.order).minOrNull;
    final relevantLineSpeeds = switch (lineSpeedCutoffOrder) {
      final cutoff? => lineSpeeds.entries.where((entry) => entry.key < cutoff).map((entry) => entry.value),
      null => lineSpeeds.values,
    };

    speeds.addAll(relevantLineSpeeds.flattened);

    return speeds
        .where((it) => it.brakedWeightPercentage != null)
        .map((it) => BrakeSeries(trainSeries: it.trainSeries, brakedWeightPercentage: it.brakedWeightPercentage!))
        .toSet();
  }

  static TrainCharacteristicsDto? _resolveFirstTrainCharacteristics(
    JourneyProfileDto journey,
    List<TrainCharacteristicsDto> trainCharacteristics,
  ) {
    final firstTrainRef = journey.trainCharacteristicsRefSet.firstOrNull;
    if (firstTrainRef == null) return null;

    return trainCharacteristics.firstWhereGivenOrNull(firstTrainRef);
  }

  static List<OperationalIndication> _parseOperationalIndications(
    Iterable<SegmentProfileReferenceDto> segmentProfileReferences,
  ) {
    return segmentProfileReferences.mapIndexed((index, reference) {
      final indications = reference.jpContextInformation?.operationalIndications;
      if (indications == null) return <OperationalIndication>[];

      mapToModel(OperationalIndicationNspDto uncoded) {
        final startLocation = uncoded.constraint.startLocation;
        if (startLocation == null) {
          _log.warning('Uncoded operational indication without location found: $uncoded');
          return null;
        }
        return OperationalIndication(
          order: calculateOrder(index, startLocation),
          texts: [uncoded.uncodedText],
        );
      }

      return indications
          .where((indication) => indication.operationalIndicationType == .uncoded)
          .map(mapToModel)
          .nonNulls
          .mergeOnSameLocation();
    }).flattenedToList;
  }

  static List<ShuntingMovement> _parseShuntingMovements(
    List<SegmentProfileReferenceDto> segmentProfilesReferences,
    List<SegmentProfileDto> segmentProfiles,
  ) {
    final List<ShuntingMovement> result = [];

    final segmentData = _SegmentMapperData();

    for (final reference in segmentProfilesReferences) {
      final nonStandardIndication = reference.jpContextInformation?.nonStandardIndications.firstOrNull;
      if (nonStandardIndication?.trainRunType == .shuntingOnOpenTrack) {
        final segmentProfile = segmentProfiles.firstMatch(reference);
        if (segmentProfile == null) continue;

        final segmentIndex = segmentProfiles.indexOf(segmentProfile);

        final constraint = nonStandardIndication!.constraint;
        switch (constraint.startEndQualifier) {
          case .starts:
            segmentData.startLocation = constraint.startLocation;
            segmentData.startIndex = segmentIndex;
            break;
          case .startsEnds:
            segmentData.startLocation = constraint.startLocation;
            segmentData.startIndex = segmentIndex;
            continue next;
          next:
          case .ends:
            segmentData.endLocation = constraint.endLocation;
            segmentData.endIndex = segmentIndex;
            break;
          case .wholeSp:
            break;
        }

        if (segmentData.isComplete) {
          result.add(ShuntingMovement(order: segmentData.startOrder!, isStart: true));
          result.add(ShuntingMovement(order: segmentData.endOrder!, isStart: false));
          segmentData.reset();
        }
      }
    }

    if (segmentData.isIncomplete && segmentData.startOrder != null) {
      result.add(ShuntingMovement(order: segmentData.startOrder!, isStart: true));
    } else if (segmentData.isIncomplete) {
      _log.warning('Incomplete non standard indication found: $segmentData');
    }

    return result;
  }

  static List<TramArea> _parseTramAreas(List<SegmentProfileDto> segmentProfiles) {
    final List<TramArea> result = [];

    final segmentData = _SegmentMapperData();
    int? amountTramSignals;

    for (int segmentIndex = 0; segmentIndex < segmentProfiles.length; segmentIndex++) {
      final segmentProfile = segmentProfiles[segmentIndex];

      if (segmentProfile.areas == null) continue;

      for (final tramArea in segmentProfile.areas!.tramAreas) {
        switch (tramArea.startEndQualifier) {
          case .starts:
            segmentData.startLocation = tramArea.startLocation;
            segmentData.startIndex = segmentIndex;
            amountTramSignals = tramArea.amountTramSignals?.amountTramSignals;
            break;
          case .startsEnds:
            segmentData.startLocation = tramArea.startLocation;
            segmentData.startIndex = segmentIndex;
            amountTramSignals = tramArea.amountTramSignals?.amountTramSignals;
            continue next;
          next:
          case .ends:
            segmentData.endLocation = tramArea.endLocation;
            segmentData.endIndex = segmentIndex;
            break;
          case .wholeSp:
            break;
        }

        if (segmentData.isComplete && amountTramSignals != null) {
          final startSegment = segmentProfiles[segmentData.startIndex!];
          final endSegment = segmentProfiles[segmentData.endIndex!];

          final startKilometreMap = parseKilometre(startSegment);
          final endKilometreMap = parseKilometre(endSegment);

          result.add(
            TramArea(
              order: segmentData.startOrder!,
              kilometre: startKilometreMap[segmentData.startLocation]!,
              endKilometre: endKilometreMap[segmentData.endLocation]!.first,
              amountTramSignals: amountTramSignals,
            ),
          );

          segmentData.reset();
          amountTramSignals = null;
        }
      }
    }

    if (segmentData.isIncomplete) {
      _log.warning('Incomplete tram area found: $segmentData');
    }

    return result;
  }

  static List<BracketStationSegment> _parseBracketStationSegments(Iterable<ServicePoint> servicePoints) {
    final Map<BracketMainStation, List<ServicePoint>> combinedBracketStations = {};

    for (final servicePoint in servicePoints) {
      final mainStation = servicePoint.bracketMainStation;
      if (mainStation != null) {
        if (!combinedBracketStations.containsKey(mainStation)) {
          combinedBracketStations[mainStation] = [];
        }
        combinedBracketStations[mainStation]!.add(servicePoint);
      }
    }

    return combinedBracketStations.values.map((bracketStations) {
      if (bracketStations.length < 2) {
        _log.warning(
          'There should at least be two bracket stations for a segment. '
          'Found service points: ${bracketStations.map((it) => '${it.name} (order: ${it.order})')}',
        );
      }

      final orders = bracketStations.map((it) => it.order);
      return BracketStationSegment(
        mainStationAbbreviation: bracketStations.first.bracketMainStation!.abbreviation,
        startOrder: orders.min,
        endOrder: orders.max,
      );
    }).toList();
  }

  static Map<String, List<String>> _generateLineFootNoteLocationMap(Iterable<LineFootNote> footNotes) {
    final lineFootNoteLocations = <String, List<String>>{};
    for (final lineNote in footNotes) {
      if (lineNote.footNote.identifier == null) continue;

      if (lineFootNoteLocations.containsKey(lineNote.footNote.identifier)) {
        lineFootNoteLocations[lineNote.footNote.identifier]!.add(lineNote.locationName);
      } else {
        lineFootNoteLocations[lineNote.footNote.identifier!] = [lineNote.locationName];
      }
    }
    return lineFootNoteLocations;
  }

  static Delay? _parseDelay(RelatedTrainInformationDto? relatedTrainInformation) {
    final duration = relatedTrainInformation?.ownTrain.trainLocationInformation?.delay?.delayAsDuration;
    final positionSpeed = relatedTrainInformation?.ownTrain.trainLocationInformation?.positionSpeed;
    final location = '${positionSpeed?.spId}${positionSpeed?.location}';
    return duration != null ? Delay(value: duration, location: location) : null;
  }

  static SplayTreeMap<int, SingleSpeed?> _parseCalculatedSpeeds(
    JourneyProfileDto journeyProfile,
    Iterable<ServicePoint> servicePoints,
  ) {
    final result = SplayTreeMap<int, SingleSpeed?>();
    for (final servicePoint in servicePoints) {
      result[servicePoint.order] = null;
    }

    journeyProfile.segmentProfileReferences.forEachIndexed((index, segmentProfileReference) {
      final vProDataNsps = segmentProfileReference.jpContextInformation?.vProData ?? [];
      for (final vProDataNsp in vProDataNsps) {
        final speedData = SpeedMapper.fromVProDataNsp(vProDataNsp);
        if (speedData != null && vProDataNsp.constraint.startLocation != null) {
          result[calculateOrder(index, vProDataNsp.constraint.startLocation!)] = speedData;
        }
      }
    });

    return result;
  }

  static List<LevelCrossingGroup> _parseLevelCrossingAndBaliseGroups(List<JourneyPoint> journeyPoints) {
    final List<LevelCrossingGroup> result = [];
    final Set<LevelCrossing> matchedLevelCrossings = {};

    // Precomputed lookups to avoid scanning journeyPoints for every balise.
    final Map<String, List<LevelCrossing>> levelCrossingsByIdentifier = {};
    final Map<LevelCrossing, int> levelCrossingIndices = {};
    for (int i = 0; i < journeyPoints.length; i++) {
      final point = journeyPoints[i];
      if (point is! LevelCrossing) continue;
      levelCrossingIndices.putIfAbsent(point, () => i);
      final identifier = point.identifier;
      if (identifier != null) {
        levelCrossingsByIdentifier.putIfAbsent(identifier, () => []).add(point);
      }
    }

    for (int i = 0; i < journeyPoints.length; i++) {
      final currentElement = journeyPoints[i];
      if (currentElement is Balise) {
        if (currentElement.identifier == null) {
          _log.warning('Balise without identifier found: $currentElement, unable to group with level crossings.');

          result.add(
            SupervisedLevelCrossingGroup(
              balise: currentElement,
              levelCrossings: const [],
              pointsBetween: const [],
            ),
          );
        } else {
          final levelCrossings = List<LevelCrossing>.of(
            levelCrossingsByIdentifier[currentElement.identifier] ?? const [],
          );
          final otherPoints = <JourneyPoint>[];
          matchedLevelCrossings.addAll(levelCrossings);

          if (levelCrossings.length < currentElement.amountLevelCrossings) {
            _log.warning(
              'Failed to find the amount of level crossings (${levelCrossings.length}/${currentElement.amountLevelCrossings}) expected for balise.',
            );
          }

          if (levelCrossings.isNotEmpty) {
            final lastLevelCrossingIndex = levelCrossingIndices[levelCrossings.last]!;
            final levelCrossingSet = levelCrossings.toSet();
            for (int j = i + 1; j < lastLevelCrossingIndex; j++) {
              final nextElement = journeyPoints[j];
              if (!levelCrossingSet.contains(nextElement)) {
                otherPoints.add(nextElement);
              }
            }
          }

          result.add(
            SupervisedLevelCrossingGroup(
              balise: currentElement,
              levelCrossings: levelCrossings,
              pointsBetween: otherPoints,
            ),
          );
        }
      }

      if (currentElement is LevelCrossing && !matchedLevelCrossings.contains(currentElement)) {
        final levelCrossings = [currentElement];
        for (int j = i + 1; j < journeyPoints.length; j++) {
          final nextElement = journeyPoints[j];
          if (nextElement is LevelCrossing) {
            levelCrossings.add(nextElement);
          } else {
            i = j - 1;
            break;
          }
        }
        if (levelCrossings.length > 1) {
          result.add(UnsupervisedLevelCrossingGroup(levelCrossings: levelCrossings));
        }
      }
    }

    return result;
  }

  static List<SuspiciousSegment> _parseSuspiciousSegments(
    GeneralJpInformationDto? generalJpInformation,
    List<SegmentProfileReferenceDto> segmentProfileReferences,
    List<BaseData> journeyData,
  ) {
    final suspiciousNsp = generalJpInformation?.suspiciousSegmentNsp;
    if (suspiciousNsp == null) return [];

    final result = <SuspiciousSegment>[];
    for (final spId in suspiciousNsp.suspiciousSpIds) {
      int refIdx = 0;
      final ref = segmentProfileReferences.firstWhereIndexedOrNull((idx, spRef) {
        refIdx = idx;
        return spRef.spId == spId;
      });
      if (ref == null) {
        _log.warning('Suspicious SP_ID "$spId" not found in segment profile references.');
        continue;
      }

      // find data just after / before previous / following service point for determining order
      final theoreticalStart = calculateOrder(refIdx, 0);
      final theoreticalEnd = calculateOrder(refIdx + 1, 0) - 1;
      final previousServicePointIdx = journeyData.lastIndexWhere(
        (it) => it.order < theoreticalStart && it.dataType == .servicePoint,
      );
      final followingServicePointIdx = journeyData.indexWhere(
        (it) => it.order > theoreticalEnd && it.dataType == .servicePoint,
      );
      int resultingStartOrder = theoreticalStart;
      int resultingEndOrder = theoreticalEnd;
      if (previousServicePointIdx != -1) {
        resultingStartOrder = journeyData[previousServicePointIdx + 1].order;
      }
      if (followingServicePointIdx != -1) {
        resultingEndOrder = journeyData[followingServicePointIdx - 1].order;
      }

      result.add(
        SuspiciousSegment(
          spId: spId,
          startOrder: resultingStartOrder,
          endOrder: resultingEndOrder,
        ),
      );
    }
    return result;
  }

  static List<SuspiciousSegment> _parseInvalidSegments(
    List<SegmentProfileReferenceDto> segmentProfileReferences,
  ) {
    return segmentProfileReferences
        .mapIndexed((index, segment) {
          if (segment.spId == SegmentProfileMapper.invalidSpId) {
            _log.warning(
              'Received reference to segment profile with empty id. This segment will be marked as suspicious.',
            );

            return SuspiciousSegment(
              spId: segment.spId,
              startOrder: calculateOrder(index, 0),

              /// endOrder null will make it apply (and remove) to all data after startOrder
              /// see [_replaceAllInSuspiciousSegment] and [SuspiciousSegment.appliesToOrder]
              endOrder: null,
            );
          }

          return null;
        })
        .nonNulls
        .toList();
  }

  static void _replaceAllInSuspiciousSegment(List<BaseData> journeyData, List<SuspiciousSegment> suspiciousSegments) {
    if (suspiciousSegments.isEmpty) return;

    for (final segment in suspiciousSegments) {
      journeyData.removeWhere((item) => segment.appliesToOrder(item.order));
      if (segment.startOrder != null) {
        journeyData.add(SuspiciousJourneyPoint(order: segment.startOrder!, kilometre: [], spId: segment.spId));
      }
    }
  }

  static Map<ServicePoint, SwitchbackStation> _parseSwitchbackStationMap(List<ServicePoint> servicePoints) {
    final Map<ServicePoint, SwitchbackStation> switchbackStationMap = {};
    ServicePoint? lastServicePoint;
    for (final servicePoint in servicePoints) {
      if (lastServicePoint != null && lastServicePoint.locationCode == servicePoint.locationCode) {
        switchbackStationMap[lastServicePoint] = SwitchbackStation(
          station: lastServicePoint,
          counterpartStation: servicePoint,
          isArrival: true,
        );
        switchbackStationMap[servicePoint] = SwitchbackStation(
          station: servicePoint,
          counterpartStation: lastServicePoint,
          isArrival: false,
        );
      }

      lastServicePoint = servicePoint;
    }
    return switchbackStationMap;
  }
}

class _SegmentMapperData {
  int? startIndex;
  int? endIndex;
  double? startLocation;
  double? endLocation;
  double? startKmRef;
  double? endKmRef;

  int? get startOrder => _calculateOrder(startIndex, startLocation);

  int? get endOrder => _calculateOrder(endIndex, endLocation);

  int? _calculateOrder(int? segmentIndex, double? location) {
    if (segmentIndex == null || location == null) return null;
    return calculateOrder(segmentIndex, location);
  }

  bool get isComplete => startIndex != null && endIndex != null && startLocation != null && endLocation != null;

  bool get isIncomplete => startIndex != null || endIndex != null || startLocation != null || endLocation != null;

  void reset() {
    startIndex = null;
    endIndex = null;
    startLocation = null;
    endLocation = null;
    startKmRef = null;
    endKmRef = null;
  }

  @override
  String toString() {
    return '_SegmentMapperData{startSegmentIndex: $startIndex, endSegmentIndex: $endIndex, startLocation: $startLocation, endLocation: $endLocation, startKmRef: $startKmRef, endKmRef: $endKmRef}';
  }
}
