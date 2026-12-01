import 'package:get_it/get_it.dart';

/// Optional feature set that hooks into the DI scopes.
///
/// Modules are selected by the flavor entrypoint (`main_<flavor>.dart`) and passed to `start`. Code that must not be
/// compiled into an app flavor (e.g. `NonProdModule`) is excluded by simply not passing (and thus not importing) its
/// module in that entrypoint. `main_prod.dart` passes an empty list. See README.md's non-production code splitting
/// section.
///
/// Hooks default to no-ops so modules only override what they need.
abstract class AppModule {
  const AppModule();

  /// Called in GetIt's base scope to register additional DI scopes.
  void registerScopes(GetIt getIt) {}

  /// Called in the authenticated scope.
  void registerAuthenticatedScope(GetIt getIt) {}

  /// Called in the journey scope.
  void registerJourneyScope(GetIt getIt) {}
}

/// The [AppModule]s of the running app, invoked in the given order.
class AppModules {
  const AppModules(this._modules);

  final List<AppModule> _modules;

  /// Returns the module of type [T] or `null` if the entrypoint did not provide it.
  T? get<T extends AppModule>() => _modules.whereType<T>().firstOrNull;

  void registerScopes(GetIt getIt) {
    for (final module in _modules) {
      module.registerScopes(getIt);
    }
  }

  void registerAuthenticatedScope(GetIt getIt) {
    for (final module in _modules) {
      module.registerAuthenticatedScope(getIt);
    }
  }

  void registerJourneyScope(GetIt getIt) {
    for (final module in _modules) {
      module.registerJourneyScope(getIt);
    }
  }
}
