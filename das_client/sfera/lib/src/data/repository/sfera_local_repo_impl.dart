import 'package:core_data/component.dart';
import 'package:logging/logging.dart';
import 'package:sfera/src/data/api/task/request_local_regulations_task.dart';
import 'package:sfera/src/data/dto/journey_profile_dto.dart';
import 'package:sfera/src/data/dto/segment_profile_dto.dart';
import 'package:sfera/src/data/dto/sfera_xml_element_dto.dart';
import 'package:sfera/src/data/dto/train_characteristics_dto.dart';
import 'package:sfera/src/data/local/drift_sfera_local_database_service.dart';
import 'package:sfera/src/data/local/sfera_local_database_service.dart';
import 'package:sfera/src/data/local/tables/journey_profile_table.dart';
import 'package:sfera/src/data/local/tables/segment_profile_table.dart';
import 'package:sfera/src/data/local/tables/train_characteristics_table.dart';
import 'package:sfera/src/data/mapper/datetime_x.dart';
import 'package:sfera/src/data/mapper/sfera_model_mapper.dart';
import 'package:sfera/src/data/repository/sfera_local_repo.dart';
import 'package:sfera/src/model/journey/journey.dart';
import 'package:sfera/src/model/journey/local_regulation_section.dart';
import 'package:sfera/src/model/sfera_db_metrics.dart';

final _log = Logger('SferaLocalRepoImpl');

class const SferaLocalRepoImpl({required final SferaLocalDatabaseService _databaseService}) implements SferaLocalRepo {
  @override
  Stream<Journey?> journeyStream({required String company, required String trainNumber, required DateTime startDate}) {
    return _databaseService
        .observeJourneyProfile(company, trainNumber, startDate.floorToDay())
        .asyncMap((entity) => _loadAndMapJourney(entity));
  }

  @override
  Future<Journey?> getJourney({
    required String company,
    required String trainNumber,
    required DateTime startDate,
  }) async {
    final entity = await _databaseService.findJourneyProfile(company, trainNumber, startDate.floorToDay());
    return _loadAndMapJourney(entity);
  }

  Future<Journey?> _loadAndMapJourney(JourneyProfileTableData? entity) async {
    if (entity == null) {
      return Future.value(null);
    }

    final journeyProfile = entity.toDomain();
    final segmentProfiles = await _loadSegmentProfiles(journeyProfile);
    final trainCharacteristics = await _loadTrainCharacteristics(journeyProfile);

    return SferaModelMapper.mapToJourney(
      journeyProfile: journeyProfile,
      segmentProfiles: segmentProfiles,
      trainCharacteristics: trainCharacteristics,
    );
  }

  Future<List<TrainCharacteristicsDto>> _loadTrainCharacteristics(JourneyProfileDto journeyProfile) async {
    final trainCharacteristics = <TrainCharacteristicsDto>[];
    for (final tcReference in journeyProfile.trainCharacteristicsRefSet) {
      final trainCharacteristic = await _databaseService.findTrainCharacteristics(
        tcReference.tcId,
        tcReference.versionMajor,
        tcReference.versionMinor,
      );
      if (trainCharacteristic != null) {
        trainCharacteristics.add(trainCharacteristic.toDomain());
      }
    }
    return trainCharacteristics;
  }

  Future<List<SegmentProfileDto>> _loadSegmentProfiles(JourneyProfileDto journeyProfile) async {
    final segmentProfiles = <SegmentProfileDto>[];
    for (final spReference in journeyProfile.segmentProfileReferences) {
      final segmentProfile = await _databaseService.findSegmentProfile(
        spReference.spId,
        spReference.versionMajor,
        spReference.versionMinor,
      );
      if (segmentProfile != null) {
        segmentProfiles.add(segmentProfile.toDomain());
      }
    }
    return segmentProfiles;
  }

  @override
  Future<Set<CompanyMatch>> findCompanyMatchesByTrainNumber(
    String operationalTrainNumber, {
    required List<DateTime> startDates,
  }) async {
    final entities = await _databaseService.findJourneyProfilesByTrainNumber(operationalTrainNumber);
    final normalizedDates = startDates.map((d) => d.floorToDay()).toSet();
    return entities
        .where((e) => normalizedDates.contains(e.startDate))
        .map((e) => CompanyMatch(companyCode: e.company, startDate: e.startDate))
        .toSet();
  }

  @override
  Future<int> cleanup() {
    _log.info('Cleaning up local database...');
    return _databaseService.cleanup();
  }

  @override
  Future<bool> saveData(Iterable<SferaXmlElementDto> elements) async {
    try {
      final (validElements, invalidElements) = elements.whereIsSupportedType().partitionByValidity();
      if (invalidElements.isNotEmpty) {
        _log.warning('Skipping ${invalidElements.length} invalid elements: ${invalidElements.countByType()}');
      }
      if (validElements.isEmpty) {
        _log.warning('No valid or supported SferaXmlElementDto passed to save');
        return false;
      }

      final journeyProfiles = validElements.whereType<JourneyProfileDto>();
      if (journeyProfiles.isNotEmpty) {
        await _databaseService.saveBulkJourneyProfiles(journeyProfiles);
      }

      final segmentProfiles = validElements.whereType<SegmentProfileDto>();
      if (segmentProfiles.isNotEmpty) {
        await _databaseService.saveBulkSegmentProfiles(segmentProfiles);
      }

      final trainCharacteristics = validElements.whereType<TrainCharacteristicsDto>();
      if (trainCharacteristics.isNotEmpty) {
        await _databaseService.saveBulkTrainCharacteristics(trainCharacteristics);
      }

      return true;
    } catch (e, s) {
      _log.severe('Failed to save data', e, s);
      return false;
    }
  }

  @override
  Future<SferaDbMetrics> getMetrics() => _databaseService.getMetrics();

  @override
  Future<Map<String, LocalRegulationSection>> retrieveLocalRegulationSections(List<String> ids) async {
    if (ids.isEmpty) return {};

    final locale = AppLocale.resolvedLocale();
    final localRegulationsSections = <String, LocalRegulationSection>{};

    for (final id in ids) {
      final segmentProfileData = await _databaseService.findSegmentProfile(
        '${id}_$locale',
        RequestLocalRegulationsTask.localRegulationVersionMajor,
        RequestLocalRegulationsTask.localRegulationVersionMinor,
      );

      if (segmentProfileData == null) {
        _log.warning('Could not resolve local regulation segment profile for id: $id');
        continue;
      }

      final segmentProfile = segmentProfileData.toDomain();

      final localRegulations = segmentProfile.points?.localRegulationsNsp ?? [];
      for (final localRegulation in localRegulations) {
        localRegulationsSections[id] = LocalRegulationSection(
          id: id,
          title: localRegulation.title,
          content: localRegulation.content,
          children: localRegulation.localRegulationChildren,
        );
      }
    }

    _mergeSplitSections(localRegulationsSections);

    return localRegulationsSections;
  }

  void _mergeSplitSections(Map<String, LocalRegulationSection> localRegulationsSections) {
    // Local regulations with splits have following pattern: LR_<id>-<part>_<language>
    final splitPattern = RegExp(r'^(LR_.+)-(\d+)');
    final groupedSections = <String, List<({LocalRegulationSection section, int part})>>{};

    for (final section in localRegulationsSections.values) {
      final match = splitPattern.firstMatch(section.id);
      if (match != null) {
        final baseId = match.group(1)!;
        final part = int.tryParse(match.group(2)!) ?? 0;
        groupedSections.putIfAbsent(baseId, () => []).add((section: section, part: part));
      }
    }

    for (final entry in groupedSections.entries) {
      final baseId = entry.key;
      final group = entry.value;

      group.sort((a, b) => a.part.compareTo(b.part));

      final parts = group.map((item) => item.part).toList();
      if (_hasGap(parts)) {
        _log.warning('Gap detected in split local regulation parts for $baseId: $parts');
      }

      if (group.length <= 1) continue;

      final first = group.first.section;
      final combinedContent = group.every((item) => item.section.content == null)
          ? null
          : group.map((item) => item.section.content ?? '').join();

      localRegulationsSections[first.id] = LocalRegulationSection(
        id: first.id,
        title: first.title,
        content: combinedContent,
        children: first.children,
      );

      for (var i = 1; i < group.length; i++) {
        localRegulationsSections.remove(group[i].section.id);
      }
    }
  }

  bool _hasGap(List<int> sortedParts) {
    if (sortedParts.isEmpty) return false;
    if (sortedParts.first != 1) return true;
    for (var i = 1; i < sortedParts.length; i++) {
      if (sortedParts[i] != sortedParts[i - 1] + 1) {
        return true;
      }
    }
    return false;
  }
}

extension _SferaElementIterableExtension on Iterable<SferaXmlElementDto> {
  (List<SferaXmlElementDto>, List<SferaXmlElementDto>) partitionByValidity() {
    final valid = <SferaXmlElementDto>[];
    final invalid = <SferaXmlElementDto>[];
    for (final element in this) {
      (element.validate() ? valid : invalid).add(element);
    }
    return (valid, invalid);
  }

  Map<Type, int> countByType() {
    final counts = <Type, int>{};
    for (final element in this) {
      counts.update(element.runtimeType, (count) => count + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Iterable<SferaXmlElementDto> whereIsSupportedType() => where(
    (element) => element is JourneyProfileDto || element is SegmentProfileDto || element is TrainCharacteristicsDto,
  );
}
