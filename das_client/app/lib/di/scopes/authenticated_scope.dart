import 'package:app/di/di.dart';
import 'package:app/flavor.dart';
import 'package:app/launcher/launcher.dart';
import 'package:app/launcher/launcher_impl.dart';
import 'package:app/model/app_info.dart';
import 'package:app/sfera_testing/sfera_testing_module.dart';
import 'package:app/pages/journey/journey_screen/view_model/notification_priority_view_model.dart';
import 'package:app/pages/journey/journey_validation/multi_brake_series_selection_view_model.dart';
import 'package:app/pages/journey/selection/journey_selection_view_model.dart';
import 'package:app/pages/journey/view_model/app_expiration_view_model.dart';
import 'package:app/pages/journey/view_model/journey_navigation_view_model.dart';
import 'package:app/pages/journey/view_model/journey_scope_view_model.dart';
import 'package:app/pages/journey/view_model/journey_settings_view_model.dart';
import 'package:app/pages/journey/view_model/journey_view_model.dart';
import 'package:app/pages/journey/view_model/warnapp_location_permission_view_model.dart';
import 'package:app/pages/journey/view_model/sfera_journey_view_model.dart';
import 'package:app/pages/journey/view_model/view_mode_view_model.dart';
import 'package:app/pages/journey/view_model/warn_app_view_model.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:app/provider/ru_feature_provider_impl.dart';
import 'package:app/provider/timed_route_provider.dart';
import 'package:app/provider/timed_route_provider_impl.dart';
import 'package:app/sync/app_sync_handler.dart';
import 'package:app/util/device_id_info.dart';
import 'package:auth/component.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:external_links/component.dart';
import 'package:formation/component.dart';
import 'package:get_it/get_it.dart';
import 'package:http_x/component.dart';
import 'package:local_regulations/component.dart';
import 'package:logger/component.dart';
import 'package:logging/logging.dart';
import 'package:mqtt/component.dart';
import 'package:personal_notes/component.dart';
import 'package:preload/component.dart';
import 'package:ru_indications/component.dart';
import 'package:settings/component.dart';
import 'package:sfera/component.dart';
import 'package:train_identification/component.dart';
import 'package:user_properties/component.dart';

final _log = Logger('AuthenticatedScope');

class AuthenticatedScope extends DIScope {
  @override
  String get scopeName => 'AuthenticatedScope';

  @override
  Future<void> push() async {
    _log.fine('Pushing scope $scopeName');
    getIt.pushNewScope(scopeName: scopeName);

    final tmsScopeName = DI.get<TmsScope>().scopeName;
    final inTmsScope = getIt.hasScope(tmsScopeName);

    getIt.registerAuthProvider();
    getIt.registerSferaAuthProvider();
    getIt.registerHttpClient();
    getIt.registerUserPropertiesRepository();
    getIt.registerLauncher();
    getIt.registerMqttAuthProvider();
    getIt.registerMqttService();
    getIt.registerSferaRemoteRepository();
    getIt.registerSettingsRepository();
    getIt.registerAppExpirationViewModel();
    getIt.registerRuFeatureProvider();
    getIt.registerFormationRepository();
    DI.get<AppModules>().registerForAuthenticatedScope(getIt);
    getIt.registerCustomerOrientedDepartureRepository(inTmsScope: inTmsScope);
    getIt.registerExternalLinksRepository();
    getIt.registerRuIndicationsRepository();
    getIt.registerTrainIdentificationRepository();
    getIt.registerTimedRouteProvider();
    getIt.registerPersonalNotesRepository();
    getIt.registerAcknowledgedModificationRepository();
    getIt.registerAppSyncHandler();

    getIt.registerJourneyScopeViewModel();
    getIt.registerSferaJourneyViewModel();
    getIt.registerJourneyViewModel();
    getIt.registerJourneyNavigationViewModel();
    getIt.registerJourneySelectionViewModel();
    getIt.registerNotificationPriorityViewModel();
    getIt.registerJourneySettingsViewModel();
    getIt.registerWarnappLocationPermissionViewModel();
    getIt.registerViewModeViewModel();
    getIt.registerWarnAppViewModel();
    getIt.registerMultiBrakeSeriesSelectionViewModel();
    getIt.registerLocalRegulationHtmlGenerator();

    await getIt.allReady();
  }
}

extension AuthenticatedScopeExtension on GetIt {
  void registerUserPropertiesRepository() {
    _log.fine('Register UserPropertiesRepository');
    final flavor = DI.get<Flavor>();

    registerSingleton<UserPropertiesRepository>(
      UserPropertiesComponent.createRepository(
        baseUrl: flavor.backendUrl,
        client: DI.get(),
        appVersion: DI.get<AppInfo>().version,
        userIdProvider: _PropsUserIdProvider(authenticator: DI.get()),
      ),
      dispose: (repo) async {
        try {
          await repo.clearLocalUserProperties();
        } finally {
          await repo.dispose();
        }
      },
    );
  }

  void registerLauncher() {
    _log.fine('Register Launcher');
    registerSingleton<Launcher>(LauncherImpl(userPropertiesRepository: DI.get(), flavor: DI.get()));
  }

  void registerViewModeViewModel() {
    registerSingletonAsync<ViewModeViewModel>(
      () async => ViewModeViewModel(journeySettingsViewModel: DI.get()),
      dependsOn: [JourneySettingsViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerAuthProvider() {
    registerSingleton<AuthProvider>(_AuthProvider(authenticator: DI.get()));
  }

  void registerSferaAuthProvider() {
    registerSingleton<SferaAuthProvider>(_SferaAuthProvider(authenticator: DI.get()));
  }

  void registerMqttAuthProvider() {
    registerSingleton<MqttAuthProvider>(
      _MqttAuthProvider(
        authenticator: DI.get(),
        oauthProfile: DI.get<Flavor>().mqttOauthProfile,
      ),
    );
  }

  void registerMqttService() {
    final flavor = DI.get<Flavor>();

    registerSingletonAsync<MqttService>(
      () async => MqttComponent.createMqttService(
        mqttUrl: flavor.mqttUrl,
        mqttClientConnector: DI.get(),
        connectivityManager: DI.get(),
        prefix: flavor.mqttTopicPrefix,
        deviceId: await DeviceIdInfo.getDeviceId(),
        sferaVersion: flavor.sferaVersion,
      ),
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerHttpClient() {
    factoryFunc() {
      return HttpXComponent.createHttpClient(authProvider: DI.get());
    }

    registerLazySingleton<Client>(factoryFunc);
  }

  Future<void> registerSferaRemoteRepository() async {
    final flavor = DI.get<Flavor>();

    registerSingletonAsync<SferaRepository>(
      () async => SferaComponent.createSferaRepository(
        mqttService: DI.get(),
        sferaAuthProvider: DI.get(),
        localRepo: DI.get(),
        connectivityManager: DI.get(),
        deviceId: await DeviceIdInfo.getDeviceId(),
        authenticator: DI.get(),
        sferaVersion: flavor.sferaVersion,
      ),
      dependsOn: [MqttService],
      dispose: (repo) => repo.dispose(),
    );
  }

  void registerSettingsRepository() {
    final flavor = DI.get<Flavor>();
    final appVersion = DI.get<AppInfo>().version;

    final settingsRepository = SettingsComponent.createRepository(
      baseUrl: flavor.backendUrl,
      client: DI.get(),
      onAwsCredentialsChanged: (credentials) {
        DI.get<PreloadRepository>().updateConfiguration(credentials);
      },
      onSettingsLoaded: (success) {
        final userProperties = DI.get<UserPropertiesRepository>();
        userProperties.saveUserProperty(.lastSettingsRequestSuccessful, success);
        if (success) {
          userProperties.saveUserProperty(.lastSuccessfulSettingsTimestamp, DateTime.now().toIso8601String());
        }
      },
      appVersion: appVersion,
    );

    registerSingleton<SettingsRepository>(settingsRepository);
    registerSingleton<LogEndpoint>(settingsRepository);
  }

  void registerAcknowledgedModificationRepository() {
    registerSingleton<AcknowledgedModificationRepository>(
      SferaComponent.createAcknowledgedModificationRepository(),
      dispose: (repo) => repo.dispose(),
    );
  }

  void registerAppSyncHandler() {
    registerSingletonAsync<AppSyncHandler>(
      () async => AppSyncHandler(
        acknowledgedModificationRepository: DI.get(),
        personalNotesRepository: DI.get(),
        appLifecycleVM: DI.get(),
      ),
      dependsOn: [PersonalNotesRepository],
      dispose: (handler) => handler.dispose(),
    );
  }

  void registerAppExpirationViewModel() {
    final appVersion = DI.get<AppInfo>().version;
    final vm = AppExpirationViewModel(
      settingsRepository: DI.get<SettingsRepository>(),
      currentAppVersion: appVersion,
    );
    registerSingleton<AppExpirationViewModel>(vm, dispose: (vm) => vm.dispose());
  }

  void registerRuFeatureProvider() {
    registerSingletonAsync<RuFeatureProvider>(
      () async => RuFeatureProviderImpl(
        sferaRepo: DI.get(),
        settingsRepository: DI.get(),
      ),
      dependsOn: [SferaRepository],
    );
  }

  void registerFormationRepository() {
    final flavor = DI.get<Flavor>();
    registerSingleton<FormationRepository>(
      FormationComponent.createRepository(baseUrl: flavor.backendUrl, client: DI.get()),
    );
  }

  void registerExternalLinksRepository() {
    final flavor = DI.get<Flavor>();
    final repo = ExternalLinksComponent.createRepository(baseUrl: flavor.backendUrl, client: DI.get());
    registerSingleton<ExternalLinksRepository>(repo);

    final companyCodes = DI.get<UserPropertiesRepository>().companyCodes;
    repo.reloadExternalLinksByCompanies(companyCodes);
  }

  void registerRuIndicationsRepository() {
    final flavor = DI.get<Flavor>();
    registerSingleton<RuIndicationsRepository>(
      RuIndicationsComponent.createRepository(baseUrl: flavor.backendUrl, client: DI.get()),
    );
  }

  void registerTrainIdentificationRepository() {
    final flavor = DI.get<Flavor>();
    registerSingleton<TrainIdentificationRepository>(
      TrainIdentificationComponent.createRepository(
        baseUrl: flavor.backendUrl,
        client: DI.get(),
        sferaLocalRepo: DI.get(),
      ),
    );
  }

  void registerPersonalNotesRepository() {
    final flavor = DI.get<Flavor>();
    registerSingletonAsync<PersonalNotesRepository>(
      () async => PersonalNotesComponent.createRepository(
        baseUrl: flavor.backendUrl,
        client: DI.get(),
        userIdProvider: _PersonalNoteUserIdProvider(authenticator: DI.get()),
      ),
      dispose: (repo) => repo.dispose(),
    );
  }

  void registerJourneyNavigationViewModel() {
    registerSingletonAsync<JourneyNavigationViewModel>(
      () async => JourneyNavigationViewModel(sferaRepo: DI.get(), userPropertiesRepository: DI.get()),
      dependsOn: [SferaRepository],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerJourneySelectionViewModel() {
    factoryFunc() async {
      return JourneySelectionViewModel(
        sferaRepo: DI.get(),
        settingsRepository: DI.get(),
        trainIdentificationRepository: DI.get(),
        userPropertiesRepository: DI.get(),
        onJourneySelected: (trainId) => DI.get<JourneyNavigationViewModel>().replaceWith([?trainId]),
      );
    }

    registerSingletonAsync<JourneySelectionViewModel>(
      factoryFunc,
      dependsOn: [SferaRepository, JourneyNavigationViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerJourneyViewModel() {
    registerSingletonAsync(
      () async => JourneyViewModel(
        sferaJourneyViewModel: DI.get(),
        ruIndicationsRepository: DI.get(),
        settingsRepository: DI.get(),
        personalNotesRepository: DI.get(),
      ),
      dependsOn: [SferaJourneyViewModel, PersonalNotesRepository],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerSferaJourneyViewModel() {
    registerSingletonAsync<SferaJourneyViewModel>(
      () async => SferaJourneyViewModel(sferaRepository: DI.get()),
      dependsOn: [SferaRepository],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerNotificationPriorityViewModel() {
    registerSingletonAsync(
      () async => NotificationPriorityQueueViewModel(),
      dependsOn: [JourneyViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerMultiBrakeSeriesSelectionViewModel() {
    registerSingletonAsync(
      () async => MultiBrakeSeriesSelectionViewModel(),
      dependsOn: [JourneyViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerWarnAppViewModel() {
    registerSingletonAsync(
      () async => WarnAppViewModel(
        flavor: DI.get(),
        sferaRepo: DI.get(),
        warnappEventStream: await DI.module<SferaTestingModule>()?.warnappEventStream(this) ?? const Stream.empty(),
        warnappRepo: DI.get(),
        ruFeatureProvider: DI.get(),
        notificationViewModel: DI.get(),
      ),
      dependsOn: [
        SferaRepository,
        RuFeatureProvider,
        NotificationPriorityQueueViewModel,
      ],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerJourneyScopeViewModel() {
    registerSingleton<JourneyScopeViewModel>(
      JourneyScopeViewModel(scopeHandler: DI.get()),
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerJourneySettingsViewModel() {
    registerSingletonAsync<JourneySettingsViewModel>(
      () async => JourneySettingsViewModel(featureProvider: DI.get()),
      dependsOn: [JourneyViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerWarnappLocationPermissionViewModel() {
    registerSingletonAsync<WarnappLocationPermissionViewModel>(
      () async => WarnappLocationPermissionViewModel(
        ruFeatureProvider: DI.get(),
        appLifecycleViewModel: DI.get(),
        geolocatorPlatform: DI.get(),
      ),
      dependsOn: [RuFeatureProvider, JourneyViewModel],
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerLocalRegulationHtmlGenerator() {
    registerSingleton(LocalRegulationComponent.createLocalRegulationHtmlGenerator());
  }

  void registerCustomerOrientedDepartureRepository({required bool inTmsScope}) {
    if (inTmsScope) {
      factoryFunc() async {
        _log.fine('Register customer oriented departure repository');
        final flavor = DI.get<Flavor>();
        final deviceId = await DeviceIdInfo.getDeviceId();
        return CustomerOrientedDepartureComponent.createRepository(
          baseUrl: flavor.backendUrl,
          client: DI.get(),
          deviceId: deviceId,
        );
      }

      registerSingletonAsync<CustomerOrientedDepartureRepository>(
        factoryFunc,
        dispose: (repo) => repo.dispose(),
      );
    } else {
      _log.fine('Register sfera mock customer oriented departure repository');
      final sferaTestingModule = DI.module<SferaTestingModule>();
      if (sferaTestingModule == null) throw UnsupportedError('SFERA mock is not available without SferaTestingModule');
      sferaTestingModule.registerSferaMockCustomerOrientedDepartureRepository(this);
    }
  }

  void registerTimedRouteProvider() {
    registerSingleton<TimedRouteProvider>(TimedRouteProviderImpl());
  }
}

class const _AuthProvider({required final Authenticator authenticator}) implements AuthProvider {
  @override
  Future<String> call({String? tokenId}) async {
    final oidcToken = await authenticator.token(tokenId: tokenId);
    return oidcToken.authorizationHeader;
  }
}

class const _SferaAuthProvider({required final Authenticator authenticator}) implements SferaAuthProvider {
  @override
  Future<bool> isDriver() async {
    final user = await authenticator.user();
    return user.roles.contains(Role.driver);
  }
}

class const _PersonalNoteUserIdProvider({required final Authenticator authenticator}) implements UserIdProvider {
  @override
  Future<String> call() async {
    final user = await authenticator.user();
    return user.userId;
  }
}

class const _PropsUserIdProvider({required final Authenticator authenticator}) implements UserIdProviderProperties {
  @override
  Future<String> call() async {
    final user = await authenticator.user();
    return user.userId;
  }
}

class const _MqttAuthProvider({
  required final Authenticator authenticator,
  @override required final String oauthProfile,
}) implements MqttAuthProvider {
  @override
  Future<String> token() async {
    final token = await authenticator.token();
    return token.accessToken;
  }

  @override
  Future<String?> tid() async {
    final user = await authenticator.user();
    return user.tid;
  }

  @override
  Future<String> userId() async {
    final user = await authenticator.user();
    return user.userId;
  }
}
