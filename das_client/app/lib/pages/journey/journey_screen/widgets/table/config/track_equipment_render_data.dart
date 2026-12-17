import 'package:app/pages/journey/journey_screen/widgets/table/cell_row_builder.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/route_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/track_equipment_cell_body.dart';
import 'package:core_data/component.dart';
import 'package:sfera/component.dart';

/// Data class to hold all the information to visualize the track equipment.
class const TrackEquipmentRenderData({
  final double cumulativeHeight = 0.0,
  final bool isStart = false,
  final bool isEnd = false,
  final bool isConventionalExtendedSpeedBorder = false,
  final TrackEquipmentType? trackEquipmentType,
}) {
  /// Calculates the [TrackEquipmentRenderData] for all given [rows] in a single pass.
  ///
  /// The returned list has the same length as [rows]. An entry is `null` if the row at that index is not part of a
  /// [NonStandardTrackEquipmentSegment].
  static List<TrackEquipmentRenderData?> fromRows({
    required List<BaseData> rows,
    required Metadata metadata,
    BrakeSeries? currentBrakeSeries,
  }) {
    final allSegments = metadata.nonStandardTrackEquipmentSegments;
    final segments = [for (final row in rows) allSegments.appliesToOrder(row.order).firstOrNull];

    // first and last row of each segment, calculated lazily once per segment
    final segmentBounds = <NonStandardTrackEquipmentSegment, ({BaseData first, BaseData last})>{};
    ({BaseData first, BaseData last}) boundsOf(NonStandardTrackEquipmentSegment segment) =>
        segmentBounds.putIfAbsent(segment, () {
          final dataInSegment = rows.inNonStandardTrackEquipmentSegment(segment);
          return (first: dataInSegment.first, last: dataInSegment.last);
        });

    final result = List<TrackEquipmentRenderData?>.filled(rows.length, null);
    var previousCumulativeHeight = 0.0;
    var previousLineHeight = 0.0;

    for (var index = 0; index < rows.length; index++) {
      final data = rows[index];
      final segment = segments[index];
      if (segment == null) continue;

      final isStart = _isStart(data, segment, boundsOf);
      final isEnd = _isEnd(data, segment, boundsOf);
      final isBorder = _isConventionalExtendedSpeedBorder(segments, index);

      // cumulative height of the track equipment "line" of directly preceding rows with the same type.
      final previousSegment = index > 0 ? segments[index - 1] : null;
      final continuesLine = previousSegment != null && previousSegment.type == segment.type;
      final cumulativeHeight = continuesLine ? previousCumulativeHeight + previousLineHeight : 0.0;

      result[index] = TrackEquipmentRenderData(
        trackEquipmentType: segment.type,
        cumulativeHeight: cumulativeHeight,
        isConventionalExtendedSpeedBorder: isBorder,
        isStart: isStart,
        isEnd: isEnd,
      );

      previousCumulativeHeight = cumulativeHeight;
      previousLineHeight = _renderHeight(data, currentBrakeSeries, isStart: isStart, isEnd: isEnd);
      // if is conventional extended speed border, reduce by it's height as it is not part of the dashed line.
      if (isBorder) previousLineHeight -= TrackEquipmentCellBody.conventionalExtendedSpeedBorderSpace;
    }

    return result;
  }

  /// checks if current data is the end of the [NonStandardTrackEquipmentSegment] for the given rowData
  static bool _isEnd(
    BaseData data,
    NonStandardTrackEquipmentSegment segment,
    ({BaseData first, BaseData last}) Function(NonStandardTrackEquipmentSegment) boundsOf,
  ) {
    if (data is CABSignaling && data.isEnd) {
      return true;
    } else if (segment.isEtcsL2Segment) {
      // ETCS level 2 end is marked by CABSignaling
      return false;
    }

    return boundsOf(segment).last == data;
  }

  /// checks if current data is the start of the [NonStandardTrackEquipmentSegment] for the given rowData
  static bool _isStart(
    BaseData data,
    NonStandardTrackEquipmentSegment segment,
    ({BaseData first, BaseData last}) Function(NonStandardTrackEquipmentSegment) boundsOf,
  ) {
    if (data is CABSignaling && data.isStart) {
      return true;
    } else if (segment.isEtcsL2Segment) {
      // ETCS level 2 start is marked by CABSignaling
      return false;
    }

    return boundsOf(segment).first == data;
  }

  /// returns height of track equipment "line" for given row
  static double _renderHeight(
    BaseData data,
    BrakeSeries? currentBrakeSeries, {
    required bool isStart,
    required bool isEnd,
  }) {
    final rowHeight = CellRowBuilder.rowHeightForData(data, currentBrakeSeries);

    // handle positioning of stop circle on route
    final routeCircleCenterPoint = RouteCellBody.routeCirclePosition + RouteCellBody.routeCircleSize / 2;
    if (isStart && data is ServicePoint) {
      return rowHeight - routeCircleCenterPoint;
    } else if (isEnd && data is ServicePoint) {
      return rowHeight + routeCircleCenterPoint;
    }

    return isStart || isEnd ? rowHeight / 2 : rowHeight;
  }

  /// checks if between current and previous track equipment is a border between extended and conventional speed.
  static bool _isConventionalExtendedSpeedBorder(List<NonStandardTrackEquipmentSegment?> segments, int index) {
    if (index < 1) return false;

    final trackEquipment = segments[index];
    final previousTrackEquipment = segments[index - 1];
    if (previousTrackEquipment == null || trackEquipment == null) return false;

    return (trackEquipment.isConventionalSpeed && previousTrackEquipment.isExtendedSpeed) ||
        (trackEquipment.isExtendedSpeed && previousTrackEquipment.isConventionalSpeed);
  }
}
