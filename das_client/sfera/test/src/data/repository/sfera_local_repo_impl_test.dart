import 'package:core_data/component.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:logging/logging.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';
import 'package:sfera/src/data/dto/journey_profile_dto.dart';
import 'package:sfera/src/data/dto/otn_id_dto.dart';
import 'package:sfera/src/data/dto/segment_profile_dto.dart';
import 'package:sfera/src/data/dto/segment_profile_list_dto.dart';
import 'package:sfera/src/data/dto/train_characteristics_dto.dart';
import 'package:sfera/src/data/dto/train_characteristics_ref_dto.dart';
import 'package:sfera/src/data/dto/train_identification_dto.dart';
import 'package:sfera/src/data/local/drift_sfera_local_database_service.dart';
import 'package:sfera/src/data/local/sfera_local_database_service.dart';
import 'package:sfera/src/data/repository/sfera_local_repo_impl.dart';

import 'sfera_local_repo_impl_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SferaLocalDatabaseService>(),
])
void main() {
  late SferaLocalRepo testee;
  late MockSferaLocalDatabaseService mockLocalDatabaseRepository;

  setUp(() {
    mockLocalDatabaseRepository = MockSferaLocalDatabaseService();
    testee = SferaLocalRepoImpl(
      databaseService: mockLocalDatabaseRepository,
    );
  });

  test('journeyStream_whenJourneyProfileIsObserved_thenEmitsJourney', () async {
    final company = '1085';
    final trainNumber = '719';
    final startDate = DateTime.now();
    final journeyProfile = JourneyProfileDto(
      children: [TrainIdentificationDto.create(otnId: OtnIdDto.create(company, trainNumber, startDate))],
    );

    final subject = BehaviorSubject<JourneyProfileTableData>();

    when(
      mockLocalDatabaseRepository.observeJourneyProfile(any, any, any),
    ).thenAnswer((_) => subject.stream);

    final subscription = testee
        .journeyStream(company: company, trainNumber: trainNumber, startDate: startDate)
        .listen(
          expectAsync1((journey) {
            expect(journey, isNotNull);
          }),
        );

    subject.add(
      JourneyProfileTableData(
        version: 1,
        company: company,
        operationalTrainNumber: trainNumber,
        startDate: startDate,
        xmlData: journeyProfile.toString(),
      ),
    );

    await Future.delayed(Duration(milliseconds: 100));

    verify(mockLocalDatabaseRepository.observeJourneyProfile(any, any, any)).called(1);

    subscription.cancel();
  });

  test('journeyStream_whenSegmentProfileReferenceExists_thenResolvesSegmentProfile', () async {
    final company = '1085';
    final trainNumber = '719';
    final startDate = DateTime.now();

    final spId = 'sp123';
    final majorVersion = '1';
    final minorVersion = '0';

    final journeyProfile = JourneyProfileDto(
      children: [
        TrainIdentificationDto.create(otnId: OtnIdDto.create(company, trainNumber, startDate)),
        SegmentProfileReferenceDto(
          attributes: {
            'SP_ID': spId,
            'SP_VersionMajor': majorVersion,
            'SP_VersionMinor': minorVersion,
          },
        ),
      ],
    );
    final segmentProfile = SegmentProfileTableData(
      spId: spId,
      majorVersion: majorVersion,
      minorVersion: minorVersion,
      xmlData: SegmentProfileDto().toString(),
    );

    final subject = BehaviorSubject<JourneyProfileTableData>();

    when(
      mockLocalDatabaseRepository.observeJourneyProfile(any, any, any),
    ).thenAnswer((_) => subject.stream);
    when(
      mockLocalDatabaseRepository.findSegmentProfile(spId, majorVersion, minorVersion),
    ).thenAnswer((_) => Future.value(segmentProfile));

    final subscription = testee
        .journeyStream(company: company, trainNumber: trainNumber, startDate: startDate)
        .listen(
          expectAsync1((journey) {
            expect(journey, isNotNull);
          }),
        );

    subject.add(
      JourneyProfileTableData(
        version: 1,
        company: company,
        operationalTrainNumber: trainNumber,
        startDate: startDate,
        xmlData: journeyProfile.toString(),
      ),
    );

    await Future.delayed(Duration(milliseconds: 100));

    verify(mockLocalDatabaseRepository.observeJourneyProfile(any, any, any)).called(1);
    verify(mockLocalDatabaseRepository.findSegmentProfile(spId, majorVersion, minorVersion)).called(1);

    subscription.cancel();
  });

  test('journeyStream_whenTrainCharacteristicsReferenceExists_thenResolvesTrainCharacteristics', () async {
    final company = '1085';
    final trainNumber = '719';
    final startDate = DateTime.now();

    final spId = 'sp123';
    final tcId = 'tc123';
    final majorVersion = '1';
    final minorVersion = '0';

    final journeyProfile = JourneyProfileDto(
      children: [
        TrainIdentificationDto.create(otnId: OtnIdDto.create(company, trainNumber, startDate)),
        SegmentProfileReferenceDto(
          attributes: {
            'SP_ID': spId,
            'SP_VersionMajor': majorVersion,
            'SP_VersionMinor': minorVersion,
          },
          children: [
            TrainCharacteristicsRefDto(
              attributes: {
                'TC_ID': tcId,
                'TC_VersionMajor': majorVersion,
                'TC_VersionMinor': minorVersion,
              },
              children: [
                SferaXmlElementDto(type: 'TC_RU_ID', value: 'RU123'),
              ],
            ),
          ],
        ),
      ],
    );

    final segmentProfile = SegmentProfileTableData(
      spId: spId,
      majorVersion: majorVersion,
      minorVersion: minorVersion,
      xmlData: SegmentProfileDto().toString(),
    );

    final trainCharacteristics = TrainCharacteristicsTableData(
      tcId: spId,
      majorVersion: majorVersion,
      minorVersion: minorVersion,
      xmlData: TrainCharacteristicsDto().toString(),
    );

    final subject = BehaviorSubject<JourneyProfileTableData>();

    when(
      mockLocalDatabaseRepository.observeJourneyProfile(any, any, any),
    ).thenAnswer((_) => subject.stream);
    when(
      mockLocalDatabaseRepository.findSegmentProfile(spId, majorVersion, minorVersion),
    ).thenAnswer((_) => Future.value(segmentProfile));
    when(
      mockLocalDatabaseRepository.findTrainCharacteristics(tcId, majorVersion, minorVersion),
    ).thenAnswer((_) => Future.value(trainCharacteristics));

    final subscription = testee
        .journeyStream(company: company, trainNumber: trainNumber, startDate: startDate)
        .listen(
          expectAsync1((journey) {
            expect(journey, isNotNull);
          }),
        );

    subject.add(
      JourneyProfileTableData(
        version: 1,
        company: company,
        operationalTrainNumber: trainNumber,
        startDate: startDate,
        xmlData: journeyProfile.toString(),
      ),
    );

    await Future.delayed(Duration(milliseconds: 100));

    verify(mockLocalDatabaseRepository.observeJourneyProfile(any, any, any)).called(1);
    verify(mockLocalDatabaseRepository.findSegmentProfile(spId, majorVersion, minorVersion)).called(1);
    verify(mockLocalDatabaseRepository.findTrainCharacteristics(tcId, majorVersion, minorVersion)).called(1);

    subscription.cancel();
  });

  test('saveData_whenInvalidDataIsPassed_thenReturnsFalse', () async {
    final invalidElement = SferaReplyParser.parse('<KM_Reference kmRef="abc"/>');
    expect(invalidElement.validate(), isFalse);
    expect(await testee.saveData([invalidElement]), isFalse);
  });

  test('saveData_whenUnsupportedDataIsPassed_thenReturnsFalse', () async {
    final validButUnsupportedElement = SferaReplyParser.parse('<KM_Reference kmRef="60"/>');
    expect(validButUnsupportedElement.validate(), isTrue);
    expect(await testee.saveData([validButUnsupportedElement]), isFalse);
  });

  test('saveData_whenValidAndInvalidDataIsPassed_thenSavesValidAndLogsValidationOncePerElement', () async {
    final validSp = SferaReplyParser.parse(
      '<SegmentProfile SP_ID="T35" SP_VersionMajor="1" SP_VersionMinor="4" SP_Length="800" SP_Status="Valid">'
      '</SegmentProfile>',
    );
    final invalidSp = SferaReplyParser.parse(
      '<SegmentProfile SP_ID="T36" SP_VersionMajor="1" SP_VersionMinor="4" SP_Status="Valid"></SegmentProfile>',
    );
    final records = <LogRecord>[];
    final logSubscription = Logger.root.onRecord.listen(records.add);

    expect(await testee.saveData([validSp, invalidSp]), isTrue);
    await logSubscription.cancel();

    verify(mockLocalDatabaseRepository.saveBulkSegmentProfiles(any)).called(1);
    expect(records.where((record) => record.loggerName == 'SferaXmlElementDto'), hasLength(1));
    expect(records.where((record) => record.loggerName == 'SferaLocalRepoImpl'), hasLength(1));
  });

  test('saveData_whenJourneyProfileDataIsPassed_thenReturnsTrue', () async {
    final jpElement = SferaReplyParser.parse(
      '<JourneyProfile JP_Version="1" JP_Status="Valid"><TrainIdentification>'
      '<OTN_ID>'
      '<teltsi_Company>1285</teltsi_Company>'
      '<teltsi_OperationalTrainNumber>T35</teltsi_OperationalTrainNumber>'
      '<teltsi_StartDate>2025-11-13</teltsi_StartDate>'
      '</OTN_ID>'
      '</TrainIdentification>'
      '</JourneyProfile>',
    );
    expect(await testee.saveData([jpElement]), isTrue);
    verify(mockLocalDatabaseRepository.saveBulkJourneyProfiles(any)).called(1);
  });

  test('saveData_whenSegmentProfileDataIsPassed_thenReturnsTrue', () async {
    final spElement = SferaReplyParser.parse(
      '<SegmentProfile SP_ID="T35" SP_VersionMajor="1" SP_VersionMinor="4" SP_Length="800" SP_Status="Valid">'
      '</SegmentProfile>',
    );
    expect(await testee.saveData([spElement]), isTrue);
    verify(mockLocalDatabaseRepository.saveBulkSegmentProfiles(any)).called(1);
  });

  test('saveData_whenTrainCharacteristicsDataIsPassed_thenReturnsTrue', () async {
    final tcElement = SferaReplyParser.parse(
      '<TrainCharacteristics TC_ID="T9999_1" TC_VersionMajor="1" TC_VersionMinor="1">'
      '<TC_RU_ID>1085</TC_RU_ID>'
      '<TC_Features trainCategoryCode="R" brakedWeightPercentage="150"/>'
      '</TrainCharacteristics>',
    );

    expect(await testee.saveData([tcElement]), isTrue);
    verify(mockLocalDatabaseRepository.saveBulkTrainCharacteristics(any)).called(1);
  });

  test('saveData_whenTrainCharacteristicsJourneyProfileAndSegmentProfileDataArePassed_thenReturnsTrue', () async {
    final jpElement = SferaReplyParser.parse(
      '<JourneyProfile JP_Version="1" JP_Status="Valid"><TrainIdentification>'
      '<OTN_ID>'
      '<teltsi_Company>1285</teltsi_Company>'
      '<teltsi_OperationalTrainNumber>T35</teltsi_OperationalTrainNumber>'
      '<teltsi_StartDate>2025-11-13</teltsi_StartDate>'
      '</OTN_ID>'
      '</TrainIdentification>'
      '</JourneyProfile>',
    );
    final spElement = SferaReplyParser.parse(
      '<SegmentProfile SP_ID="T35" SP_VersionMajor="1" SP_VersionMinor="4" SP_Length="800" SP_Status="Valid">'
      '</SegmentProfile>',
    );
    final tcElement = SferaReplyParser.parse(
      '<TrainCharacteristics TC_ID="T9999_1" TC_VersionMajor="1" TC_VersionMinor="1">'
      '<TC_RU_ID>1085</TC_RU_ID>'
      '<TC_Features trainCategoryCode="R" brakedWeightPercentage="150"/>'
      '</TrainCharacteristics>',
    );
    expect(await testee.saveData([tcElement, spElement, jpElement]), isTrue);
    verify(mockLocalDatabaseRepository.saveBulkTrainCharacteristics(any)).called(1);
    verify(mockLocalDatabaseRepository.saveBulkSegmentProfiles(any)).called(1);
    verify(mockLocalDatabaseRepository.saveBulkJourneyProfiles(any)).called(1);
  });

  group('retrieveLocalRegulationSections', () {
    SegmentProfileTableData createLocalRegulationSp({
      required String spId,
      required String title,
      required String content,
      String? children,
    }) {
      final xml =
          '<SegmentProfile SP_ID="$spId" SP_VersionMajor="0" SP_VersionMinor="" SP_Length="1000" SP_Status="Valid">'
          '<SP_Points>'
          '<NetworkSpecificPoint location="0">'
          '<NSP_GroupName>localRegulations</NSP_GroupName>'
          '<NetworkSpecificParameter name="title" value="$title"/>'
          '<NetworkSpecificParameter name="content" value="$content"/>'
          '${children != null ? '<NetworkSpecificParameter name="children" value="$children"/>' : ''}'
          '</NetworkSpecificPoint>'
          '</SP_Points>'
          '</SegmentProfile>';
      return SegmentProfileTableData(
        spId: spId,
        majorVersion: '0',
        minorVersion: '',
        xmlData: xml,
      );
    }

    test('whenSectionsAreSplit_thenCombinesContentAndUsesIdTitleChildrenFromFirst', () async {
      final locale = AppLocale.resolvedLocale();
      final sp1 = createLocalRegulationSp(
        spId: 'LR_12344-1_$locale',
        title: 'Title Part 1',
        content: '<p>Content 1</p>',
        children: 'LR_child1;LR_child2',
      );
      final sp2 = createLocalRegulationSp(
        spId: 'LR_12344-2_$locale',
        title: 'Title Part 2',
        content: '<p>Content 2</p>',
        children: 'LR_other',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-1_$locale', '0', ''))
          .thenAnswer((_) async => sp1);
      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-2_$locale', '0', ''))
          .thenAnswer((_) async => sp2);

      final result = await testee.retrieveLocalRegulationSections(['LR_12344-1', 'LR_12344-2']);

      expect(result, hasLength(1));
      expect(result.containsKey('LR_12344-1'), isTrue);
      expect(result.containsKey('LR_12344-2'), isFalse);

      final merged = result['LR_12344-1']!;
      expect(merged.id, 'LR_12344-1');
      expect(merged.title, 'Title Part 1');
      expect(merged.children, 'LR_child1;LR_child2');
      expect(merged.content, '<p>Content 1</p><p>Content 2</p>');
    });

    test('whenSplitSectionsAreInReverseOrder_thenSortsByPartAndCombinesCorrectly', () async {
      final locale = AppLocale.resolvedLocale();
      final sp1 = createLocalRegulationSp(
        spId: 'LR_12344-1_$locale',
        title: 'Title Part 1',
        content: 'Content 1 ',
        children: 'LR_child1',
      );
      final sp2 = createLocalRegulationSp(
        spId: 'LR_12344-2_$locale',
        title: 'Title Part 2',
        content: 'Content 2',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-1_$locale', '0', ''))
          .thenAnswer((_) async => sp1);
      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-2_$locale', '0', ''))
          .thenAnswer((_) async => sp2);

      final result = await testee.retrieveLocalRegulationSections(['LR_12344-2', 'LR_12344-1']);

      expect(result, hasLength(1));
      final merged = result['LR_12344-1']!;
      expect(merged.id, 'LR_12344-1');
      expect(merged.title, 'Title Part 1');
      expect(merged.children, 'LR_child1');
      expect(merged.content, 'Content 1 Content 2');
    });

    test('whenSplitSectionsHaveGap_thenLogsWarningAndCombinesContent', () async {
      final locale = AppLocale.resolvedLocale();
      final sp1 = createLocalRegulationSp(
        spId: 'LR_12344-1_$locale',
        title: 'Title Part 1',
        content: '<p>Content 1</p>',
      );
      final sp3 = createLocalRegulationSp(
        spId: 'LR_12344-3_$locale',
        title: 'Title Part 3',
        content: '<p>Content 3</p>',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-1_$locale', '0', ''))
          .thenAnswer((_) async => sp1);
      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-3_$locale', '0', ''))
          .thenAnswer((_) async => sp3);

      final records = <LogRecord>[];
      final logSubscription = Logger.root.onRecord.listen(records.add);

      final result = await testee.retrieveLocalRegulationSections(['LR_12344-1', 'LR_12344-3']);
      await logSubscription.cancel();

      expect(result, hasLength(1));
      final merged = result['LR_12344-1']!;
      expect(merged.content, '<p>Content 1</p><p>Content 3</p>');

      final warningLogs = records.where(
        (r) => r.level == Level.WARNING && r.message.contains('Gap detected in split local regulation parts'),
      );
      expect(warningLogs, hasLength(1));
      expect(warningLogs.first.message, contains('LR_12344'));
      expect(warningLogs.first.message, contains('[1, 3]'));
    });

    test('whenSplitSectionsStartWithGap_thenLogsWarning', () async {
      final locale = AppLocale.resolvedLocale();
      final sp2 = createLocalRegulationSp(
        spId: 'LR_12344-2_$locale',
        title: 'Title Part 2',
        content: '<p>Content 2</p>',
      );
      final sp3 = createLocalRegulationSp(
        spId: 'LR_12344-3_$locale',
        title: 'Title Part 3',
        content: '<p>Content 3</p>',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-2_$locale', '0', ''))
          .thenAnswer((_) async => sp2);
      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-3_$locale', '0', ''))
          .thenAnswer((_) async => sp3);

      final records = <LogRecord>[];
      final logSubscription = Logger.root.onRecord.listen(records.add);

      final result = await testee.retrieveLocalRegulationSections(['LR_12344-2', 'LR_12344-3']);
      await logSubscription.cancel();

      expect(result, hasLength(1));

      final warningLogs = records.where(
        (r) => r.level == Level.WARNING && r.message.contains('Gap detected in split local regulation parts'),
      );
      expect(warningLogs, hasLength(1));
      expect(warningLogs.first.message, contains('LR_12344'));
      expect(warningLogs.first.message, contains('[2, 3]'));
    });

    test('whenSplitSectionsHaveNoGap_thenDoesNotLogWarning', () async {
      final locale = AppLocale.resolvedLocale();
      final sp1 = createLocalRegulationSp(
        spId: 'LR_12344-1_$locale',
        title: 'Title Part 1',
        content: '<p>Content 1</p>',
      );
      final sp2 = createLocalRegulationSp(
        spId: 'LR_12344-2_$locale',
        title: 'Title Part 2',
        content: '<p>Content 2</p>',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-1_$locale', '0', ''))
          .thenAnswer((_) async => sp1);
      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344-2_$locale', '0', ''))
          .thenAnswer((_) async => sp2);

      final records = <LogRecord>[];
      final logSubscription = Logger.root.onRecord.listen(records.add);

      await testee.retrieveLocalRegulationSections(['LR_12344-1', 'LR_12344-2']);
      await logSubscription.cancel();

      final warningLogs = records.where(
        (r) => r.level == Level.WARNING && r.message.contains('Gap detected in split local regulation parts'),
      );
      expect(warningLogs, isEmpty);
    });

    test('whenSectionsAreNotSplit_thenKeepsThemAsIs', () async {
      final locale = AppLocale.resolvedLocale();
      final sp = createLocalRegulationSp(
        spId: 'LR_12344_$locale',
        title: 'Single Title',
        content: 'Single Content',
        children: 'LR_sub',
      );

      when(mockLocalDatabaseRepository.findSegmentProfile('LR_12344_$locale', '0', '')).thenAnswer((_) async => sp);

      final result = await testee.retrieveLocalRegulationSections(['LR_12344']);

      expect(result, hasLength(1));
      final section = result['LR_12344']!;
      expect(section.id, 'LR_12344');
      expect(section.title, 'Single Title');
      expect(section.content, 'Single Content');
      expect(section.children, 'LR_sub');
    });
  });
}
