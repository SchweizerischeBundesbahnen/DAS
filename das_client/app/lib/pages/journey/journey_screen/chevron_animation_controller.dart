import 'package:app/di/di.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/chevron_position_model.dart';
import 'package:app/util/time_constants.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sfera/component.dart';

class ChevronAnimationController with ChangeNotifier {
  ChevronAnimationController(TickerProvider tickerProvider)
    : animationController = AnimationController(
        duration: DI.get<TimeConstants>().chevronAnimationDuration,
        vsync: tickerProvider,
      ) {
    animationController.addListener(notifyListeners);
  }

  final AnimationController animationController;
  Animation<double>? animation;

  JourneyPoint? currentPosition;
  JourneyPoint? lastPosition;

  void onPositionUpdate(ChevronPositionModel chevronPosition) {
    if (chevronPosition.currentPosition != chevronPosition.lastPosition) {
      currentPosition = chevronPosition.currentPosition;
      lastPosition = chevronPosition.lastPosition;

      animation = animationController;
      animationController.reset();
      animationController.forward();
    }
  }

  @override
  void dispose() {
    animationController.removeListener(notifyListeners);
    animationController.dispose();
    super.dispose();
  }
}
