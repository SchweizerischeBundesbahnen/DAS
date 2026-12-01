import 'package:non_prod/src/model/ux_testing_event.dart';

abstract class const UxTestingRepository._() {
  /// Emits UX testing events received over SFERA.
  ///
  /// Replays the latest event to new listeners. Emits `null` initially and when SFERA disconnects.
  Stream<UxTestingEvent?> get events;

  void dispose();
}
