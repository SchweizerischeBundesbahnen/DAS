import 'package:app/di/app_module.dart';
import 'package:app/di/scope_handler.dart';
import 'package:app/di/scope_handler_impl.dart';
import 'package:app/di/scopes/journey_scope.dart';
import 'package:app/di/scopes/scopes.dart';
import 'package:app/flavor.dart';
import 'package:app/sfera_testing/sfera_testing_module.dart';
import 'package:auth/component.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/component.dart';
import 'package:logging/logging.dart';

export 'package:app/di/app_module.dart';
export 'package:app/di/scopes/scopes.dart';

final _log = Logger('DI');

class const DI._() {
  /// Initializes dependency injection for the given [flavor], registering the
  /// optional app [modules] and scopes. Completes once all async registrations are ready.
  static Future<void> init(Flavor flavor, {required List<AppModule> modules}) {
    _log.fine('Initialize dependency injection');
    GetIt.I.registerFlavor(flavor);
    GetIt.I.registerAppModules(AppModules(modules));
    GetIt.I.registerScopes();
    DI.get<AppModules>().registerScopes(GetIt.I);
    GetIt.I.registerScopeHandler();
    return GetIt.I.allReady();
  }

  static Future<void> resetToUnauthenticatedScope({required bool useTms}) async {
    _log.info('LoginScope with useTms=$useTms');

    final scopeHandler = DI.get<ScopeHandler>();
    if (scopeHandler.isInStack<AuthenticatedScope>()) await scopeHandler.pop<AuthenticatedScope>();

    getOrNull<DASLogger>()?.useSferaMock = !useTms;

    final sferaTestingModule = module<SferaTestingModule>();
    if (useTms) {
      await sferaTestingModule?.popSferaMockScope(scopeHandler);
      if (!scopeHandler.isTop<TmsScope>()) await scopeHandler.push<TmsScope>();
    } else {
      if (sferaTestingModule == null) throw UnsupportedError('SFERA mock is not available without SferaTestingModule');
      if (scopeHandler.isTop<TmsScope>()) await scopeHandler.pop<TmsScope>();
      await sferaTestingModule.pushSferaMockScope(scopeHandler);
    }
  }

  /// Returns the [AppModule] of type [T] or `null` if the flavor entrypoint did not provide it.
  static T? module<T extends AppModule>() => get<AppModules>().get<T>();

  static T? getOrNull<T extends Object>({
    String? instanceName,
    dynamic param1,
    dynamic param2,
  }) {
    try {
      return get<T>(
        instanceName: instanceName,
        param1: param1,
        param2: param2,
      );
    } catch (e) {
      return null;
    }
  }

  static T get<T extends Object>({
    String? instanceName,
    dynamic param1,
    dynamic param2,
  }) {
    return GetIt.I.get(
      instanceName: instanceName,
      param1: param1,
      param2: param2,
    );
  }
}

extension DiExtension on GetIt {
  void registerScopeHandler() {
    _log.fine('Register scope handler');
    registerSingleton<ScopeHandler>(ScopeHandlerImpl(), dispose: (it) => (it as ScopeHandlerImpl).dispose());
  }

  void registerFlavor(Flavor flavor) {
    _log.fine('Register flavor');
    registerSingleton<Flavor>(flavor);
  }

  void registerAppModules(AppModules modules) {
    _log.fine('Register app modules');
    registerSingleton<AppModules>(modules);
  }

  void registerAzureAuthenticator() {
    factoryFunc() {
      _log.fine('Register azure authenticator');
      final flavor = DI.get<Flavor>();
      final authenticatorConfig = flavor.authenticatorConfig;
      return AuthenticationComponent.createAzureAuthenticator(config: authenticatorConfig);
    }

    registerSingleton<Authenticator>(factoryFunc());
  }

  void registerScopes() {
    _log.fine('Registering scopes');
    registerSingleton<DASBaseScope>(DASBaseScope());
    registerSingleton<TmsScope>(TmsScope());
    registerSingleton<AuthenticatedScope>(AuthenticatedScope());
    registerSingleton<JourneyScope>(JourneyScope());
  }
}
