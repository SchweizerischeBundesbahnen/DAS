import 'package:app/pages/journey/journey_screen/chevron_animation_controller.dart';
import 'package:app/pages/journey/journey_screen/widgets/chevron_animation_wrapper.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/chevron_animation_data.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class RouteChevron extends StatefulWidget {
  static const Key chevronKey = Key('chevronCell');
  static const double chevronHeight = 12.0;

  const RouteChevron({
    required this.chevronWidth,
    required this.chevronPosition,
    this.chevronAnimationData,
    super.key,
  });

  final double chevronWidth;
  final double chevronPosition;

  final ChevronAnimationData? chevronAnimationData;

  @override
  State<RouteChevron> createState() => _RouteChevronState();
}

class _RouteChevronState extends State<RouteChevron> {
  double currentOffsetValue = 0;
  ChevronAnimationController? controller;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    controller?.removeListener(_animationListener);
    controller = ChevronAnimationWrapper.of(context);
    controller?.addListener(_animationListener);
    _animationListener();
  }

  @override
  void didUpdateWidget(covariant RouteChevron oldWidget) {
    super.didUpdateWidget(oldWidget);
    _animationListener();
  }

  void _animationListener() {
    if (widget.chevronAnimationData != null && controller?.animation != null) {
      final start = widget.chevronAnimationData!.startOffset;
      final end = widget.chevronAnimationData!.endOffset;
      final reversed = start > end;
      final diff = (start - end).abs();

      final double newOffsetValue;
      if (controller?.currentPosition == widget.chevronAnimationData?.currentPosition &&
          controller?.lastPosition == widget.chevronAnimationData?.lastPosition) {
        newOffsetValue =
            start + (reversed ? -(diff * controller!.animation!.value) : (diff * controller!.animation!.value));
      } else {
        newOffsetValue = end;
      }

      if (newOffsetValue == currentOffsetValue) return;
      setState(() => currentOffsetValue = newOffsetValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: .hardEdge,
      alignment: .center,
      children: [
        Positioned(
          top: widget.chevronPosition,
          child: RepaintBoundary(
            child: Transform.translate(
              offset: Offset(0, currentOffsetValue),
              child: CustomPaint(
                key: RouteChevron.chevronKey,
                size: Size(widget.chevronWidth, RouteChevron.chevronHeight),
                painter: _ChevronPainter(
                  color:
                      DASTableCellStyle.of(context)?.foregroundColor ??
                      ThemeUtil.getColor(context, SBBColors.black, SBBColors.white),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    controller?.removeListener(_animationListener);
    super.dispose();
  }
}

class _ChevronPainter({final Color color = SBBColors.black}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_) => false;
}
