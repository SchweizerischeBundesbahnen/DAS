import 'package:app/non_prod/non_prod_module.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:get_it/get_it.dart';

/// Prod variant: registers no non-production features. The only variant allowed in `main_prod.dart`.
class const DisabledNonProdModule() implements NonProdModule {
  @override
  void registerAuthenticatedScope(GetIt getIt) {}

  @override
  Future<Stream<void>> warnappEventStream(GetIt getIt) async => const Stream.empty();

  @override
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt) {
    getIt.registerSingletonAsync<CustomerOrientedDepartureRepository>(
      () async => _InactiveCustomerOrientedDepartureRepository(),
    );
  }

  @override
  void registerJourneyScope(GetIt getIt) {}
}

class _InactiveCustomerOrientedDepartureRepository implements CustomerOrientedDepartureRepository {
  @override
  Stream<CustomerOrientedDeparture> get customerOrientedDeparture => const Stream.empty();

  @override
  void requestLatestStatus() {}

  @override
  Future<bool> subscribe({
    required String evu,
    required String trainNumber,
    required DateTime? journeyEndTime,
    required bool isDriver,
  }) async => true;

  @override
  Future<bool> unsubscribe() async => true;

  @override
  void dispose() {}
}
