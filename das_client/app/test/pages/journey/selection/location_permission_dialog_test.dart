import 'package:app/i18n/i18n.dart';
import 'package:app/pages/journey/selection/location_permission_dialog.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

import 'location_permission_dialog_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<GeolocatorPlatform>(),
])
void main() {
  late MockGeolocatorPlatform geolocatorPlatform;
  late AppLifecycleViewModel appLifecycleViewModel;

  setUp(() {
    geolocatorPlatform = MockGeolocatorPlatform();
    appLifecycleViewModel = AppLifecycleViewModel();
    GetIt.I.registerSingleton<GeolocatorPlatform>(geolocatorPlatform);
    GetIt.I.registerSingleton<AppLifecycleViewModel>(appLifecycleViewModel);
  });

  tearDown(() {
    appLifecycleViewModel.dispose();
    GetIt.I.reset();
  });

  Widget createTestWidget({required Future<bool?> Function(BuildContext) onShow}) {
    return MaterialApp(
      localizationsDelegates: localizationDelegates,
      supportedLocales: supportedLocales,
      locale: const Locale('de'),
      theme: SBBTheme.light(themeContext: .safety),
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => onShow(context),
              child: const Text('Show'),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('renders_dialogContentProperly', (tester) async {
    // GIVEN
    await tester.pumpWidget(
      createTestWidget(
        onShow: (context) => showLocationPermissionDialog(context),
      ),
    );

    // WHEN
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    // THEN
    expect(find.byType(LocationPermissionDialog), findsOneWidget);
    expect(find.text('Standortberechtigung erforderlich'), findsOneWidget);
    expect(find.text('Standortzugriff wird benötigt'), findsOneWidget);
    expect(find.byKey(LocationPermissionDialog.cancelButtonKey), findsOneWidget);
    expect(find.byKey(LocationPermissionDialog.settingsButtonKey), findsOneWidget);
  });

  testWidgets('cancelButton_whenTapped_thenPopsWithFalse', (tester) async {
    // GIVEN
    bool? dialogResult;
    await tester.pumpWidget(
      createTestWidget(
        onShow: (context) async {
          dialogResult = await showLocationPermissionDialog(context);
          return dialogResult;
        },
      ),
    );
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    // WHEN
    await tester.tap(find.byKey(LocationPermissionDialog.cancelButtonKey));
    await tester.pumpAndSettle();

    // THEN
    expect(find.byType(LocationPermissionDialog), findsNothing);
    expect(dialogResult, isFalse);
  });

  testWidgets('settingsButton_whenTapped_thenCallsOpenAppSettings', (tester) async {
    // GIVEN
    when(geolocatorPlatform.openAppSettings()).thenAnswer((_) async => true);
    await tester.pumpWidget(
      createTestWidget(
        onShow: (context) => showLocationPermissionDialog(context),
      ),
    );
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    // WHEN
    await tester.tap(find.byKey(LocationPermissionDialog.settingsButtonKey));
    await tester.pumpAndSettle();

    // THEN
    verify(geolocatorPlatform.openAppSettings()).called(1);
  });

  testWidgets('onResumed_whenPermissionGrantedInSettings_thenPopsWithTrue', (tester) async {
    // GIVEN
    bool? dialogResult;
    when(geolocatorPlatform.checkPermission()).thenAnswer((_) async => LocationPermission.whileInUse);

    await tester.pumpWidget(
      createTestWidget(
        onShow: (context) async {
          dialogResult = await showLocationPermissionDialog(context);
          return dialogResult;
        },
      ),
    );
    await tester.tap(find.text('Show'));
    await tester.pumpAndSettle();

    // WHEN: app backgrounds then resumes
    appLifecycleViewModel.updateState(AppLifecycleState.paused);
    appLifecycleViewModel.updateState(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    // THEN
    expect(find.byType(LocationPermissionDialog), findsNothing);
    expect(dialogResult, isTrue);
  });
}
