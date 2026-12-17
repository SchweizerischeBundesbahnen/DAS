import 'package:app/brightness/brightness_manager.dart';
import 'package:app/brightness/brightness_manager_impl.dart';
import 'package:app/di/di.dart';
import 'package:app/flavor.dart';
import 'package:app/launcher/launcher.dart';
import 'package:app/launcher/launcher_impl.dart';
import 'package:app/model/app_info.dart';
import 'package:app/sfera_testing/sfera_testing_module.dart';
import 'package:app/pages/journey/journey_validation/validation_mode_view_model.dart';
import 'package:app/pages/login/login_view_model.dart';
import 'package:app/provider/local_key_value_store.dart';
import 'package:app/sound/das_sounds.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:app/util/time_constants.dart';
import 'package:app_links_x/component.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:connectivity_x/component.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/component.dart';
import 'package:logging/logging.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:preload/component.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:sfera/component.dart';
import 'package:warnapp/component.dart';

final _log = Logger('DASBaseScope');

/// Named 'DASBaseScope' to avoid confusion with GetIt's 'baseScope'.
class DASBaseScope extends DIScope {
  @override
  String get scopeName => 'DASBaseScope';

  @override
  Future<void> push() async {
    _log.fine('Pushing scope $scopeName');
    getIt.pushNewScope(scopeName: scopeName);

    getIt.registerAppInfoAsync();
    getIt.registerBrightnessManager();
    getIt.registerAudioPlayer();
    getIt.registerSounds();
    getIt.registerBattery();
    getIt.registerGeolocatorPlatform();
    getIt.registerMotionDataService();
    getIt.registerWarnapp();
    getIt.registerTimeConstants();
    getIt.registerUserSettings();
    getIt.registerConnectivityManager();
    getIt.registerLoginViewModel();
    getIt.registerAppLinksManager();
    getIt.registerLauncher();
    getIt.registerSferaLocalRepo();
    getIt.registerPreloadRepository();
    getIt.registerAppLifecycleViewModel();
    getIt.registerValidationModeViewModel();

    await getIt.allReady();
  }
}

extension BaseScopeExtension on GetIt {
  void registerAppInfoAsync() {
    _log.fine('Register AppInfo');
    registerSingletonAsync<AppInfo>(() async {
      final packageInfo = await PackageInfo.fromPlatform();
      return AppInfo(
        version: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
      );
    });
  }

  void registerLogger({required DASLogger logger}) {
    _log.fine('Register Logger');
    registerSingleton<DASLogger>(logger);
  }

  void registerBrightnessManager() {
    _log.fine('Register ScreenBrightness');
    registerSingleton<ScreenBrightness>(ScreenBrightness());

    _log.fine('Register BrightnessManager');
    registerSingleton<BrightnessManager>(BrightnessManagerImpl(DI.get<ScreenBrightness>()));
  }

  void registerBattery() {
    _log.fine('Register Battery');
    registerSingleton<Battery>(Battery());
  }

  void registerAudioPlayer() {
    registerLazySingleton<AudioPlayer>(
      () {
        _log.fine('Register AudioPlayer');
        return AudioPlayer();
      },
      dispose: (player) => player.dispose(),
    );
  }

  void registerSounds() {
    _log.fine('Register DASSounds');
    registerSingleton<DASSounds>(DASSounds());
  }

  void registerGeolocatorPlatform() {
    _log.fine('Register GeolocatorPlatform');
    registerSingleton<GeolocatorPlatform>(GeolocatorPlatform.instance);
  }

  void registerMotionDataService() {
    _log.fine('Register MotionDataService');
    registerSingleton(WarnappComponent.createDeviceMotionDataService(geolocatorPlatform: DI.get()));
  }

  void registerWarnapp() {
    _log.fine('Register WarnApp');
    registerSingleton(WarnappComponent.createWarnappRepository(motionDataService: DI.get()));
  }

  void registerTimeConstants() {
    _log.fine('Register TimeConstants');
    registerSingleton<TimeConstants>(TimeConstants());
  }

  void registerUserSettings() {
    _log.fine('Register UserSettings');
    registerSingleton<LocalKeyValueStore>(
      LocalKeyValueStore(),
      dispose: (store) => store.dispose(),
    );
  }

  void registerConnectivityManager() {
    _log.fine('Register ConnectivityManager');
    registerSingleton<ConnectivityManager>(
      ConnectivityComponent.connectivityManager(),
      dispose: (manager) => manager.dispose(),
    );
  }

  void registerLoginViewModel() {
    _log.fine('Register LoginViewModel');
    registerSingleton<LoginViewModel>(
      LoginViewModel(
        flavor: DI.get(),
        isSferaMockAvailable: DI.module<SferaTestingModule>() != null,
      ),
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerAppLinksManager() {
    factoryFunc() {
      _log.fine('Register AppLinks manager');
      return AppLinksComponent.appLinksManager();
    }

    registerLazySingleton<AppLinksManager>(
      factoryFunc,
      dispose: (manager) => manager.dispose(),
    );
  }

  void registerLauncher() {
    _log.fine('Register Launcher');
    registerSingleton<Launcher>(LauncherImpl(userSettings: DI.get(), flavor: DI.get()));
  }

  void registerSferaLocalRepo() {
    factoryFunc() {
      _log.fine('Register sfera local repo');
      return SferaComponent.createSferaLocalRepo();
    }

    registerLazySingleton<SferaLocalRepo>(factoryFunc);
  }

  void registerPreloadRepository() {
    registerSingleton<PreloadRepository>(
      PreloadComponent.createPreloadRepository(
        sferaLocalRepo: DI.get(),
        disablePreload: DI.get<Flavor>().disablePreload,
        connectivityManager: DI.get(),
      ),
      dispose: (repo) => repo.dispose(),
    );
  }

  void registerAppLifecycleViewModel() {
    _log.fine('Register Launcher');
    registerSingleton<AppLifecycleViewModel>(
      AppLifecycleViewModel(),
      dispose: (vm) => vm.dispose(),
    );
  }

  void registerValidationModeViewModel() {
    _log.fine('Register ValidationModeViewModel');
    registerSingleton<ValidationModeViewModel>(
      ValidationModeViewModel(),
      dispose: (vm) => vm.dispose(),
    );
  }
}
