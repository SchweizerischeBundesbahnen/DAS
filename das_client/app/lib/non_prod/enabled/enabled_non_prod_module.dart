import 'package:app/di/scope_handler.dart';
import 'package:app/non_prod/enabled/non_prod_view_model_impl.dart';
import 'package:app/non_prod/enabled/sfera_mock_scope.dart';
import 'package:app/non_prod/non_prod_module.dart';
import 'package:app/non_prod/non_prod_view_model.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:get_it/get_it.dart';
import 'package:non_prod/component.dart';
import 'package:sfera/component.dart';

/// Non-prod variant: enables the features of `package:non_prod`. Must never be imported from `main_prod.dart`.
class const EnabledNonProdModule() implements NonProdModule {
  @override
  bool get isSferaMockAvailable => true;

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
  void registerAuthenticatedScope(GetIt getIt) {
    getIt.registerSingletonAsync<SferaTestingRepository>(
      () async => NonProdComponent.createSferaTestingRepository(sferaRepo: getIt()),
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
      () async => NonProdComponent.createCustomerOrientedDepartureRepository(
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
  void registerJourneyScope(GetIt getIt) {
    final viewModel = NonProdViewModelImpl(
      sferaTestingRepo: getIt(),
      sferaRepo: getIt(),
      formationRepository: getIt(),
    );
    getIt.registerSingleton<NonProdViewModel>(viewModel, dispose: (_) => viewModel.dispose());
  }
}
