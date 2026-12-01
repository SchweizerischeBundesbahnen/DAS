import 'package:app/di/app_module.dart';
import 'package:app/di/scope_handler.dart';
import 'package:get_it/get_it.dart';

/// Non-production features (SFERA mock, SFERA testing events).
///
/// Only implemented by `EnabledNonProdModule`, which must never be imported from `main_prod.dart` so that
/// `package:non_prod` is never compiled into the prod app. Shared code resolves it via `DI.module<NonProdModule>()`
/// and must fall back to production behavior (TMS only, no testing events) if it is absent.
abstract class NonProdModule extends AppModule {
  const NonProdModule();

  /// Pushes the SFERA mock scope if it is not already on top.
  Future<void> pushSferaMockScope(ScopeHandler scopeHandler);

  /// Pops the SFERA mock scope if it is on top.
  Future<void> popSferaMockScope(ScopeHandler scopeHandler);

  /// Supplies non-prod SFERA warning signals.
  Future<Stream<void>> warnappEventStream(GetIt getIt);

  /// Registers the customer oriented departure repository used when connected to the SFERA mock instead of TMS.
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt);
}
