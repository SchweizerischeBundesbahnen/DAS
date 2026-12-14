import 'package:sfera_testing/src/model/sfera_testing_event.dart';

abstract class const SferaTestingRepository._() {
  /// Emits UX testing events received over SFERA.
  Stream<SferaTestingEvent?> get testingEvents;

  /// Emits warning signals received over SFERA.
  Stream<void> get warnappEvents;

  void dispose();
}
