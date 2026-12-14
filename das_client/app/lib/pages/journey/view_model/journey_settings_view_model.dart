import 'dart:async';

import 'package:app/pages/journey/journey_screen/view_model/model/journey_advancement_model.dart';
import 'package:app/pages/journey/view_model/journey_aware_view_model.dart';
import 'package:app/pages/journey/view_model/model/journey_settings.dart';
import 'package:app/provider/ru_feature_provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sfera/component.dart';

class JourneySettingsViewModel({required final RuFeatureProvider _featureProvider, super.journeyViewModel})
    extends JourneyAwareViewModel {
  final _rxSettings = BehaviorSubject<JourneySettings>.seeded(JourneySettings());

  Stream<JourneySettings> get model => _rxSettings.stream;

  JourneySettings get modelValue => _rxSettings.value;

  void updateBrakeSeries(BrakeSeries selectedBrakeSeries) {
    _rxSettings.add(_rxSettings.value.copyWith(selectedBrakeSeries: selectedBrakeSeries));
  }

  void updateExpandedGroups(List<int> expandedGroups) {
    _rxSettings.add(_rxSettings.value.copyWith(expandedGroups: expandedGroups));
  }

  void updateJourneyAdvancement(JourneyAdvancementModel journeyAdvancementModel) {
    _rxSettings.add(_rxSettings.value.copyWith(journeyAdvancementModel: journeyAdvancementModel));
  }

  void toggleShowAcknowledgedModifications() {
    final currentValue = _rxSettings.value;
    _rxSettings.add(currentValue.copyWith(showAcknowledgedModifications: !currentValue.showAcknowledgedModifications));
  }

  @override
  void onJourneyChanged(Journey? journey) async {
    final isTrainSeriesN = TrainSeries.N == journey?.metadata.brakeSeries?.trainSeries;

    if (!isTrainSeriesN) {
      _rxSettings.add(JourneySettings(initialBrakeSeries: journey?.metadata.brakeSeries));
    } else {
      final trainSeriesNAvailable = await _featureProvider.isRuFeatureEnabled(.trainSeriesNAvailable);
      _rxSettings.add(
        JourneySettings(initialBrakeSeries: trainSeriesNAvailable ? journey?.metadata.brakeSeries : null),
      );
    }
  }

  Future<Set<BrakeSeries>> availableBrakeSeries(Metadata? metadata) async {
    if (metadata == null) return {};

    final trainSeriesNAvailable = await _featureProvider.isRuFeatureEnabled(.trainSeriesNAvailable);
    return trainSeriesNAvailable
        ? metadata.availableBrakeSeries
        : metadata.availableBrakeSeries.where((it) => it.trainSeries != TrainSeries.N).toSet();
  }

  @override
  void dispose() {
    super.dispose();
    _rxSettings.close();
  }
}
