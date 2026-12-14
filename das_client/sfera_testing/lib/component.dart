import 'package:customer_oriented_departure/component.dart';
import 'package:sfera_testing/src/repository/mock_customer_oriented_departure_repository_impl.dart';
import 'package:sfera_testing/src/repository/sfera_testing_repository.dart';
import 'package:sfera_testing/src/repository/sfera_testing_repository_impl.dart';
import 'package:sfera/component.dart';

export 'package:sfera_testing/src/model/sfera_testing_event.dart';
export 'package:sfera_testing/src/repository/sfera_testing_repository.dart';

/// Non-production features. Must never be reachable from the prod entrypoint, see ../README.md.
class const SferaTestingComponent._() {
  static SferaTestingRepository createSferaTestingRepository({required SferaRepository sferaRepo}) {
    return SferaTestingRepositoryImpl(sferaRepo: sferaRepo);
  }

  static CustomerOrientedDepartureRepository createCustomerOrientedDepartureRepository({
    required SferaRepository sferaRepository,
    required SferaTestingRepository sferaTestingRepository,
    required Future<bool> Function() isCustomerOrientedDepartureEnabled,
  }) {
    return MockCustomerOrientedDepartureRepositoryImpl(
      sferaRepository: sferaRepository,
      sferaTestingRepository: sferaTestingRepository,
      isCustomerOrientedDepartureEnabled: isCustomerOrientedDepartureEnabled,
    );
  }
}
