import 'package:app/di/scope_handler.dart';
import 'package:get_it/get_it.dart';

/// Registers non-production features into the DI scopes.
///
/// The variant is selected by the flavor entrypoint (`main_<flavor>.dart`) and passed to `start`.
/// `main_prod.dart` must only use `DisabledNonProdModule` so that `package:non_prod` is never compiled into the
/// prod app. See README.md's non-production code splitting section.
abstract interface class NonProdModule {
  /// Whether the app can connect to the SFERA mock instead of TMS. Production only connects to TMS.
  bool get isSferaMockAvailable;

  /// Called in GetIt's base scope to register the non-prod DI scopes.
  void registerScopes(GetIt getIt);

  /// Pushes the SFERA mock scope if it is not already on top. Only supported if [isSferaMockAvailable].
  Future<void> pushSferaMockScope(ScopeHandler scopeHandler);

  /// Pops the SFERA mock scope if it is on top.
  Future<void> popSferaMockScope(ScopeHandler scopeHandler);

  /// Called in the authenticated scope before [registerSferaMockCustomerOrientedDepartureRepository].
  void registerAuthenticatedScope(GetIt getIt);

  /// Supplies non-prod SFERA warning signals, or an empty stream in production.
  Future<Stream<void>> warnappEventStream(GetIt getIt);

  /// Registers the customer oriented departure repository used when connected to the SFERA mock instead of TMS.
  /// Only supported if [isSferaMockAvailable].
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt);

  /// Called in the journey scope.
  void registerJourneyScope(GetIt getIt);
}
