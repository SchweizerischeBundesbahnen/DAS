import 'package:app/di/scope_handler.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:app/sfera_testing/enabled/sfera_mock_scope.dart';
import 'package:app/sfera_testing/enabled/sfera_testing_view_model_impl.dart';
import 'package:app/sfera_testing/sfera_testing_module.dart';
import 'package:app/sfera_testing/sfera_testing_view_model.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:get_it/get_it.dart';
import 'package:sfera/component.dart';
import 'package:sfera_testing/component.dart';

/// Non-prod variant: enables the features of `package:sfera_testing`. Must never be imported from `main_prod.dart`.
class const EnabledSferaTestingModule() extends SferaTestingModule {
  @override
  void registerScopes(GetIt getIt) {
    getIt.registerSingleton<SferaMockScope>(SferaMockScope());
  }

  @override
  Future<void> pushSferaMockScope(ScopeHandler scopeHandler) async {
    if (!scopeHandler.isTop<SferaMockScope>()) await scopeHandler.push<SferaMockScope>();
  }

  @override
  Future<void> popSferaMockScope(ScopeHandler scopeHandler) async {
    if (scopeHandler.isTop<SferaMockScope>()) await scopeHandler.pop<SferaMockScope>();
  }

  @override
  void registerForAuthenticatedScope(GetIt getIt) {
    getIt.registerSingletonAsync<SferaTestingRepository>(
      () async => SferaTestingComponent.createSferaTestingRepository(sferaRepo: getIt()),
      dependsOn: [SferaRepository],
      dispose: (repo) => repo.dispose(),
    );
  }

  @override
  Future<Stream<void>> warnappEventStream(GetIt getIt) async =>
      (await getIt.getAsync<SferaTestingRepository>()).warnappEvents;

  @override
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt) {
    getIt.registerSingletonAsync<CustomerOrientedDepartureRepository>(
      () async => SferaTestingComponent.createCustomerOrientedDepartureRepository(
        sferaRepository: getIt(),
        sferaTestingRepository: getIt(),
        isCustomerOrientedDepartureEnabled: () =>
            getIt<RuFeatureProvider>().isRuFeatureEnabled(.customerOrientedDeparture),
      ),
      dependsOn: [SferaRepository, RuFeatureProvider, SferaTestingRepository],
      dispose: (repo) => repo.dispose(),
    );
  }

  @override
  void registerForJourneyScope(GetIt getIt) {
    final viewModel = SferaTestingViewModelImpl(
      sferaTestingRepo: getIt(),
      sferaRepo: getIt(),
      formationRepository: getIt(),
    );
    getIt.registerSingleton<SferaTestingViewModel>(viewModel, dispose: (_) => viewModel.dispose());
  }
}
