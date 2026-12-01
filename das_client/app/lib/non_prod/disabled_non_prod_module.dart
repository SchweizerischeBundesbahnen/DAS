import 'package:app/di/scope_handler.dart';
import 'package:app/non_prod/non_prod_module.dart';
import 'package:get_it/get_it.dart';

/// Prod variant: registers no non-production features and only supports TMS. The only variant allowed in
/// `main_prod.dart`.
class const DisabledNonProdModule() implements NonProdModule {
  @override
  bool get isSferaMockAvailable => false;

  @override
  void registerScopes(GetIt getIt) {}

  @override
  Future<void> pushSferaMockScope(ScopeHandler scopeHandler) async =>
      throw UnsupportedError('SFERA mock is not available in production');

  @override
  Future<void> popSferaMockScope(ScopeHandler scopeHandler) async {}

  @override
  void registerAuthenticatedScope(GetIt getIt) {}

  @override
  Future<Stream<void>> warnappEventStream(GetIt getIt) async => const Stream.empty();

  @override
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt) =>
      throw UnsupportedError('SFERA mock is not available in production');

  @override
  void registerJourneyScope(GetIt getIt) {}
}
