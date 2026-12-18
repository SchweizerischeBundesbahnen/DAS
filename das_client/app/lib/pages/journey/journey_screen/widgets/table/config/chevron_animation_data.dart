import 'package:app/extension/journey_point_extension.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/chevron_position_model.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cell_row_builder.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/route_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/route_chevron.dart';
import 'package:sfera/component.dart';

/// Data class to hold all the information to chevron animation.
class const ChevronAnimationData({
  required final double startOffset,
  required final double endOffset,
  required final JourneyPoint currentPosition,
  final JourneyPoint? lastPosition,
}) {
  /// Calculates the [ChevronAnimationData] for all given [journeyPoints] at once.
  ///
  /// The returned map only contains the journey points passed by the chevron animation. Lookup is done by identity,
  /// so the same instances as in [journeyPoints] must be used as keys.
  static Map<JourneyPoint, ChevronAnimationData> fromJourneyPoints({
    required List<JourneyPoint> journeyPoints,
    required ChevronPositionModel chevronPositionModel,
    required BrakeSeries? currentBrakeSeries,
    required List<int> expandedGroups,
    JourneyPoint? journeyEnd,
  }) {
    final result = Map<JourneyPoint, ChevronAnimationData>.identity();

    final currentPosition = chevronPositionModel.currentPosition;
    final lastPosition = chevronPositionModel.lastPosition;
    if (currentPosition == null || lastPosition == null || lastPosition == currentPosition) {
      return result;
    }

    var toIndex = journeyPoints.indexOfElementOrCollapsedGroup(currentPosition, expandedGroups);
    var fromIndex = journeyPoints.indexOfElementOrCollapsedGroup(lastPosition, expandedGroups);

    var reversed = false;
    if (fromIndex > toIndex) {
      reversed = true;
      final temp = fromIndex;
      fromIndex = toIndex;
      toIndex = temp;
    }

    if (fromIndex == -1 || toIndex == -1) return result;

    // row heights and chevron positions of all rows passed by the animation
    final rowHeights = <double>[];
    final chevronPositions = <double>[];
    for (var i = fromIndex; i <= toIndex; i++) {
      final row = journeyPoints[i];
      final rowHeight = CellRowBuilder.rowHeightForData(row, currentBrakeSeries);
      rowHeights.add(rowHeight);
      chevronPositions.add(CellRowBuilder.calculateChevronPosition(row, rowHeight));
    }
    final endRowChevronPosition = journeyEnd == journeyPoints[toIndex]
        ? RouteCellBody.routeCirclePosition - RouteChevron.chevronHeight
        : chevronPositions.last;

    for (var currentIndex = fromIndex; currentIndex <= toIndex; currentIndex++) {
      result[journeyPoints[currentIndex]] = _calculate(
        rowHeights: rowHeights,
        chevronPositions: chevronPositions,
        endRowChevronPosition: endRowChevronPosition,
        relativeIndex: currentIndex - fromIndex,
        reversed: reversed,
        currentPosition: currentPosition,
        lastPosition: lastPosition,
      );
    }

    return result;
  }

  /// Calculates the offsets for the row at [relativeIndex] where index 0 is the first row passed by the animation.
  static ChevronAnimationData _calculate({
    required List<double> rowHeights,
    required List<double> chevronPositions,
    required double endRowChevronPosition,
    required int relativeIndex,
    required bool reversed,
    required JourneyPoint currentPosition,
    required JourneyPoint lastPosition,
  }) {
    final lastIndex = rowHeights.length - 1;

    var startOffset = 0.0;
    var endOffset = 0.0;

    // First row chevron to end of cell
    endOffset += rowHeights.first - chevronPositions.first;

    // Full height for all rows in between
    for (var i = 1; i < lastIndex; i++) {
      final rowHeight = rowHeights[i];
      if (relativeIndex == i) {
        // swap startOffset when current cell is passed over
        final chevronPosition = chevronPositions[i];
        endOffset += chevronPosition;
        startOffset = endOffset * -1;
        endOffset = rowHeight - chevronPosition;
      } else {
        endOffset += rowHeight;
      }
    }

    // Last row cell start to chevron position
    endOffset += endRowChevronPosition;

    if (relativeIndex == lastIndex && !reversed) {
      startOffset = -endOffset;
      endOffset = 0.0;
    }

    if (reversed) {
      if (relativeIndex == lastIndex) {
        endOffset = -endOffset;
      } else {
        final temp = startOffset;
        startOffset = endOffset;
        endOffset = temp;
      }
    }

    return ChevronAnimationData(
      startOffset: startOffset,
      endOffset: endOffset,
      lastPosition: lastPosition,
      currentPosition: currentPosition,
    );
  }
}
