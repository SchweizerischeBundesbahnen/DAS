import 'package:customer_oriented_departure/component.dart';
import 'package:non_prod/src/repository/mock_customer_oriented_departure_repository_impl.dart';
import 'package:non_prod/src/repository/ux_testing_repository.dart';
import 'package:non_prod/src/repository/ux_testing_repository_impl.dart';
import 'package:sfera/component.dart';

export 'package:non_prod/src/model/ux_testing_event.dart';
export 'package:non_prod/src/repository/ux_testing_repository.dart';

/// Non-production features. Must never be reachable from the prod entrypoint, see AGENTS.md.
class const NonProdComponent._() {
  static UxTestingRepository createRepository({required SferaRepository sferaRepo}) {
    return UxTestingRepositoryImpl(sferaRepo: sferaRepo);
  }

  static CustomerOrientedDepartureRepository createCustomerOrientedDepartureRepository({
    required SferaRepository sferaRepo,
    required UxTestingRepository uxTestingRepo,
    required Future<bool> Function() isCustomerOrientedDepartureEnabled,
  }) {
    return MockCustomerOrientedDepartureRepositoryImpl(
      sferaRepo: sferaRepo,
      uxTestingRepo: uxTestingRepo,
      isCustomerOrientedDepartureEnabled: isCustomerOrientedDepartureEnabled,
    );
  }
}
