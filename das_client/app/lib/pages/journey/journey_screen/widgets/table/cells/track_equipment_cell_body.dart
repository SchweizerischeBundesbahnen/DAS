import 'dart:math';

import 'package:app/pages/journey/journey_screen/widgets/table/config/track_equipment_render_data.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:app/widgets/table/das_table_theme.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';

class TrackEquipmentCellBody extends StatelessWidget {
  static const Key conventionalExtendedSpeedBorderKey = Key('conventionalExtendedSpeedBorder');
  static const Key twoTracksWithSingleTrackEquipmentKey = Key('twoTracksWithSingleTrackEquipment');
  static const Key conventionalSpeedReversingImpossibleKey = Key('conventionalSpeedReversingImpossible');
  static const Key extendedSpeedReversingPossibleKey = Key('extendedSpeedReversingPossible');
  static const Key extendedSpeedReversingImpossibleKey = Key('extendedSpeedReversingImpossible');
  static const Key singleTrackNoBlockKey = Key('singleTrackNoBlock');

  const TrackEquipmentCellBody({
    this.renderData = const TrackEquipmentRenderData(),
    this.position,
    super.key,
  });

  final TrackEquipmentRenderData renderData;
  final double? position;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        final trackEquipmentType = renderData.trackEquipmentType;
        return Stack(
          clipBehavior: .none,
          alignment: .center,
          children: [
            if (renderData.isConventionalExtendedSpeedBorder) _conventionalExtendedSpeedBorder(context),
            if (trackEquipmentType == .etcsL2ExtSpeedReversingPossible) _extSpeedReversingPossible(context, height),
            if (trackEquipmentType == .etcsL2ExtSpeedReversingImpossible) _extSpeedReversingImpossible(context, height),
            if (trackEquipmentType == .etcsL2ConvSpeedReversingImpossible)
              _convSpeedReversingImpossible(context, height),
            if (trackEquipmentType == .etcsL1ls2TracksWithSingleTrackEquipment)
              _twoTracksWithSingleTrackEquipment(context, height),
            if (trackEquipmentType == .etcsL1lsSingleTrackNoBlock) _singleTrackNoBlock(context, height),
          ],
        );
      },
    );
  }

  Widget _extSpeedReversingPossible(BuildContext context, double height) {
    return Positioned(
      key: extendedSpeedReversingPossibleKey,
      top: _calculateTop(height),
      bottom: _calculateBottom(context, height),
      left: 2.0,
      child: Row(
        mainAxisSize: .min,
        children: [
          _extSpeedLine(context),
          SizedBox(width: 2.0),
          _extSpeedLine(context),
        ],
      ),
    );
  }

  Widget _conventionalExtendedSpeedBorder(BuildContext context) {
    return Positioned(
      key: conventionalExtendedSpeedBorderKey,
      top: 0.0,
      left: 0.0,
      child: CustomPaint(
        painter: _ConventionalExtendedSpeedBorderPainter(color: _lineColor(context)),
      ),
    );
  }

  Widget _extSpeedReversingImpossible(BuildContext context, double height) {
    return Positioned(
      key: extendedSpeedReversingImpossibleKey,
      top: _calculateTop(height),
      bottom: _calculateBottom(context, height),
      left: 2.0,
      child: _extSpeedLine(context),
    );
  }

  CustomPaint _extSpeedLine(BuildContext context) {
    final width = 3.0;
    return CustomPaint(
      painter: _CumulativeDashedLinePainter(
        cumulativeHeight: renderData.cumulativeHeight,
        dashHeights: [7.0],
        dashSpace: 5.0,
        width: width,
        color: _lineColor(context),
      ),
      child: SizedBox(height: double.infinity, width: width),
    );
  }

  Widget _convSpeedReversingImpossible(BuildContext context, double height) {
    final width = 3.0;
    return Positioned(
      key: TrackEquipmentCellBody.conventionalSpeedReversingImpossibleKey,
      top: _calculateTop(height),
      bottom: _calculateBottom(context, height),
      left: 2.0,
      child: CustomPaint(
        painter: _CumulativeDashedLinePainter(
          cumulativeHeight: renderData.cumulativeHeight,
          dashHeights: [3.0, 7.0],
          dashSpace: 5.0,
          width: width,
          color: _lineColor(context),
        ),
        child: SizedBox(height: double.infinity, width: width),
      ),
    );
  }

  Widget _twoTracksWithSingleTrackEquipment(BuildContext context, double height) {
    final width = 3.0;
    final borderWidth = 1.0;
    return Positioned(
      key: twoTracksWithSingleTrackEquipmentKey,
      top: _calculateTop(height),
      bottom: _calculateBottom(context, height),
      left: 1.0,
      child: CustomPaint(
        key: TrackEquipmentCellBody.conventionalSpeedReversingImpossibleKey,
        painter: _CumulativeDashedLinePainter(
          cumulativeHeight: renderData.cumulativeHeight,
          dashHeights: [7.0],
          dashSpace: 5.0,
          width: width,
          borderWidth: borderWidth,
          color: _lineColor(context),
        ),
        child: SizedBox(height: double.infinity, width: width + borderWidth * 2),
      ),
    );
  }

  Widget _singleTrackNoBlock(BuildContext context, double height) {
    final width = 9.0;
    return Positioned(
      key: singleTrackNoBlockKey,
      top: _calculateTop(height),
      bottom: _calculateBottom(context, height),
      left: 1.0,
      child: CustomPaint(
        key: TrackEquipmentCellBody.conventionalSpeedReversingImpossibleKey,
        painter: _SingleTrackNoBlockPainter(
          cumulativeHeight: renderData.cumulativeHeight,
          color: _lineColor(context),
        ),
        child: SizedBox(height: double.infinity, width: width),
      ),
    );
  }

  /// calculation of bottom is used to draw over table border and handle start or end if necessary
  double _calculateBottom(BuildContext context, double height) {
    if (renderData.isStart && renderData.isEnd) {
      return height * 0.25;
    } else if (renderData.isEnd) {
      return position != null ? height - position! : height * 0.5;
    }

    final tableBorder = DASTableTheme.of(context)?.data.tableBorder;
    return -(tableBorder?.horizontalInside.width ?? 0);
  }

  /// calculation of top is used to draw over table border and handle start or end if necessary
  double _calculateTop(double height) {
    if (renderData.isStart && renderData.isEnd) {
      return height * 0.25;
    } else if (renderData.isStart) {
      return position ?? height * 0.5;
    }

    return renderData.isConventionalExtendedSpeedBorder ? conventionalExtendedSpeedBorderSpace : 0;
  }

  static double get conventionalExtendedSpeedBorderSpace => 5.0 + _ConventionalExtendedSpeedBorderPainter.height;

  Color _lineColor(BuildContext context) =>
      DASTableCellStyle.of(context)?.foregroundColor ?? ThemeUtil.getIconColor(context);
}

class const _ConventionalExtendedSpeedBorderPainter({required final Color color}) extends CustomPainter {
  static const double height = 3.0;
  static const double width = 10.0;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final rect = Rect.fromLTWH(0, 0, width, height);
    canvas.drawRect(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _ConventionalExtendedSpeedBorderPainter oldDelegate) => oldDelegate.color != color;
}

class _CumulativeDashedLinePainter({
  required final double cumulativeHeight,
  required final Color color,
  final List<double> dashHeights = const [4.0],
  final double dashSpace = 4.0,
  final double width = 3.0,
  final double? borderWidth,
}) extends CustomPainter {
  this : assert(dashHeights.isNotEmpty);

  @override
  void paint(Canvas canvas, Size size) {
    // Determine the offset in the cycle based on the cumulative height
    final dashPatternLength = dashHeights.reduce((a, b) => a + b) + (dashSpace * (dashHeights.length));
    final offsetInPattern = cumulativeHeight % dashPatternLength;

    final paint = Paint()
      ..color = color
      ..strokeWidth = width;

    int dashIndex = 0;
    double startY = -offsetInPattern;
    double endY = 0;
    while (startY < size.height) {
      dashIndex = dashIndex % dashHeights.length;
      endY = startY + dashHeights[dashIndex];
      if (endY > 0) {
        canvas.drawLine(Offset(size.width * 0.5, startY), Offset(size.width * 0.5, endY), paint);
      }
      startY = endY + dashSpace;
      dashIndex++;
    }

    // adds border on left/right of dashed line
    if (borderWidth != null) {
      _drawBorder(canvas, size, endY);
    }
  }

  void _drawBorder(Canvas canvas, Size size, double patternEndY) {
    final borderPaint = Paint()
      ..color = color
      ..strokeWidth = borderWidth!;

    final endY = max(size.height, patternEndY);

    // Draw left border line
    final leftDx = (size.width - width - borderWidth!) * 0.5;
    canvas.drawLine(Offset(leftDx, 0), Offset(leftDx, endY), borderPaint);

    // Draw right border line
    final rightDx = (size.width + width + borderWidth!) * 0.5;
    canvas.drawLine(Offset(rightDx, 0), Offset(rightDx, endY), borderPaint);
  }

  @override
  bool shouldRepaint(covariant _CumulativeDashedLinePainter oldDelegate) =>
      oldDelegate.cumulativeHeight != cumulativeHeight ||
      oldDelegate.color != color ||
      oldDelegate.dashSpace != dashSpace ||
      oldDelegate.width != width ||
      oldDelegate.borderWidth != borderWidth ||
      !const ListEquality<double>().equals(oldDelegate.dashHeights, dashHeights);
}

class _SingleTrackNoBlockPainter({
  required final double cumulativeHeight,
  required final Color color,
}) extends CustomPainter {
  static const double _strokeWidth = 3.0;
  static const double _dashHeight = 6.0;
  static const double _crossSize = 9.0;
  static const double _spacing = 5.0;

  @override
  void paint(Canvas canvas, Size size) {
    // Determine the offset in the cycle based on the cumulative height
    final patternLength = _dashHeight + _crossSize + 2 * _spacing;
    final offsetInPattern = cumulativeHeight % patternLength;

    final paint = Paint()
      ..color = color
      ..strokeWidth = _strokeWidth;

    var drawCross = false;
    double startY = -offsetInPattern;
    double endY = 0;
    while (startY < size.height) {
      if (drawCross) {
        endY = startY + _crossSize;

        // to draw the rotated cross, the whole canvas is rotated.
        canvas.save();
        canvas.translate(_crossSize / 2, startY + _crossSize / 2);
        canvas.rotate(45 * (3.14159 / 180)); // Rotate the canvas by 45 degrees (in radians)
        canvas.drawLine(Offset(0, -_crossSize / 2), Offset(0, _crossSize / 2), paint); // vertical line
        canvas.drawLine(Offset(-_crossSize / 2, 0), Offset(_crossSize / 2, 0), paint); // horizontal line
        canvas.restore();
      } else {
        endY = startY + _dashHeight;
        canvas.drawLine(Offset(size.width * 0.5, startY), Offset(size.width * 0.5, endY), paint);
      }

      drawCross = !drawCross;
      startY = endY + _spacing;
    }
  }

  @override
  bool shouldRepaint(covariant _SingleTrackNoBlockPainter oldDelegate) =>
      oldDelegate.cumulativeHeight != cumulativeHeight || oldDelegate.color != color;
}
