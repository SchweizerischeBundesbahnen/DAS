import 'package:app/non_prod/enabled/non_prod_view_model_impl.dart';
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
  void registerAuthenticatedScope(GetIt getIt) {
    getIt.registerSingletonAsync<UxTestingRepository>(
      () async => NonProdComponent.createRepository(sferaRepo: getIt()),
      dependsOn: [SferaRepository],
      dispose: (repo) => repo.dispose(),
    );
  }

  @override
  void registerSferaMockCustomerOrientedDepartureRepository(GetIt getIt) {
    getIt.registerSingletonAsync<CustomerOrientedDepartureRepository>(
      () async => NonProdComponent.createCustomerOrientedDepartureRepository(
        sferaRepo: getIt(),
        uxTestingRepo: getIt(),
        isCustomerOrientedDepartureEnabled: () =>
            getIt<RuFeatureProvider>().isRuFeatureEnabled(.customerOrientedDeparture),
      ),
      dependsOn: [SferaRepository, RuFeatureProvider, UxTestingRepository],
      dispose: (repo) => repo.dispose(),
    );
  }

  @override
  void registerJourneyScope(GetIt getIt) {
    final viewModel = NonProdViewModelImpl(
      uxTestingRepo: getIt(),
      sferaRepo: getIt(),
      formationRepository: getIt(),
    );
    getIt.registerSingleton<NonProdViewModel>(viewModel, dispose: (_) => viewModel.dispose());
  }
}
