import 'package:app/pages/journey/journey_screen/header/view_model/connectivity_view_model.dart';

/// Seam for non-production features shown on the journey screen.
///
/// Only registered by `EnabledSferaTestingModule`. Always read it as nullable.
abstract interface class SferaTestingViewModel {
  /// Overrides the device connectivity status if not `null`.
  Stream<ConnectivityDisplayStatus?> get connectivityDisplayStatus;

  /// Triggers a warnapp notification on every event.
  Stream<void> get warnappEvents;
}
