import 'package:get_it/get_it.dart';

/// Registers non-production features into the DI scopes.
///
/// The variant is selected by the flavor entrypoint (`main_<flavor>.dart`) and passed to `start`.
/// `main_prod.dart` must only use `DisabledNonProdModule` so that `package:non_prod` is never compiled into the
/// prod app. See README.md's non-production code splitting section.
abstract interface class NonProdModule {
  /// Called in the authenticated scope before [registerSferaMockCustomerOrientedDepartureRepository].
  void registerAuthenticatedScope(GetIt getIt);

  /// Supplies non-prod SFERA warning signals, or an empty stream in production.
  Future<Stream<void>> warnappEventStream(GetIt getIt);

  /// Registers the customer oriented departure repository used when connected to the SFERA mock instead of TMS.
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt);

  /// Called in the journey scope.
  void registerJourneyScope(GetIt getIt);
}
