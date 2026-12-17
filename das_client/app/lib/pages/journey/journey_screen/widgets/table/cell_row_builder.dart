import 'package:app/di/di.dart';
import 'package:app/extension/short_term_change_extension.dart';
import 'package:app/pages/journey/journey_screen/view_model/journey_table_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/chevron_position_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/journey_position_model.dart';
import 'package:app/pages/journey/journey_screen/widgets/communication_network_icon.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/advised_speed_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/bracket_station_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/calculated_speed_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/line_speed_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/route_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/route_chevron.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/show_speed_behaviour.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cells/track_equipment_cell_body.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/column_definition.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/journey_config.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/service_point_row.dart';
import 'package:app/pages/journey/journey_validation/multi_line_speed_cell_body.dart';
import 'package:app/pages/journey/journey_validation/validation_mode_view_model.dart';
import 'package:app/theme/das_colors.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/speed_display.dart';
import 'package:app/widgets/table/das_table_cell.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:app/widgets/table/row/das_table_row.dart';
import 'package:app/widgets/table/row/das_table_row_builder.dart';
import 'package:app/widgets/table/row/das_table_row_decoration.dart';
import 'package:collection/collection.dart';
import 'package:core_data/component.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class CellRowBuilder<T extends JourneyPoint> extends DASTableRowBuilder<T> {
  static const double rowHeight = 44.0;

  /// Maximum top padding of the cells of rows with [rowHeight] for [FontSize.big].
  static const double bigFontSizeMaxCellTopPadding = SBBSpacing.xxSmall;

  CellRowBuilder({
    required this.metadata,
    required super.data,
    required super.rowIndex,
    required this.journeyPosition,
    required this.chevronPosition,
    super.height = rowHeight,
    super.stickyLevel,
    super.key,
    this.style,
    this.decoration,
    this.config = const JourneyConfig(),
    this.defaultAlignment = .bottomCenter,
    this.onTap,
    this.onDoubleTap,
    this.onStartToEndDragReached,
    this.draggableBackgroundBuilder,
    this.isGrouped = false,
  });

  final DASTableCellStyle? style;
  final DASTableRowDecoration? decoration;
  final Alignment defaultAlignment;
  final Metadata metadata;
  final JourneyPositionModel journeyPosition;
  final ChevronPositionModel chevronPosition;
  final JourneyConfig config;
  final VoidCallback? onTap;
  final VoidCallback? onDoubleTap;
  final VoidCallback? onStartToEndDragReached;
  final Widget Function(BuildContext, bool)? draggableBackgroundBuilder;
  final bool isGrouped;

  @override
  DASTableRow build(BuildContext context) {
    final asrStyle = _additionalSpeedRestrictionStyle(context);
    return DASTableCellRow(
      key: key,
      height: height,
      style: style,
      decoration: _decorationWithOptionalShortTermChangeBorders(context),
      onTap: onTap,
      onDoubleTap: onDoubleTap,
      onStartToEndDragReached: onStartToEndDragReached,
      draggableBackgroundBuilder: draggableBackgroundBuilder,
      stickyLevel: stickyLevel,
      rowIndex: rowIndex,
      cells: {
        ColumnDefinition.kilometre.index: _withStyle(kilometreCell(context), asrStyle),
        ColumnDefinition.time.index: _withStyle(timeCell(context), asrStyle),
        ColumnDefinition.route.index: _withStyle(routeCell(context), asrStyle),
        ColumnDefinition.trackEquipment.index: _withStyle(trackEquipment(context), asrStyle),
        ColumnDefinition.icons1.index: iconsCell1(context),
        ColumnDefinition.bracketStation.index: bracketStation(context),
        ColumnDefinition.informationCell.index: informationCell(context),
        ColumnDefinition.icons2.index: iconsCell2(context),
        ColumnDefinition.icons3.index: iconsCell3(context),
        ColumnDefinition.localSpeed.index: localSpeedCell(context),
        ColumnDefinition.brakedWeightSpeed.index: brakedWeightSpeedCell(context),
        ColumnDefinition.advisedSpeed.index: advisedSpeedCell(context),
        ColumnDefinition.communicationNetwork.index: communicationNetworkCell(context),
        ColumnDefinition.gradientUphill.index: _withStyle(gradientUphillCell(context), asrStyle),
        ColumnDefinition.gradientDownhill.index: _withStyle(gradientDownhillCell(context), asrStyle),
      },
      markAsDeleted: data.isDeleted,
      maxCellTopPadding: _maxCellTopPadding(context),
    );
  }

  /// Reduces the top padding of standard rows for [FontSize.big] to fit the bigger line height into [rowHeight].
  double? _maxCellTopPadding(BuildContext context) {
    final isBigFontSize = context.textStyles.fontSize == .big;
    return isBigFontSize && height == rowHeight ? bigFontSizeMaxCellTopPadding : null;
  }

  DASTableCell kilometreCell(BuildContext context) {
    if (data.kilometre.isEmpty) {
      return DASTableCell.empty();
    }

    final hasShortTermChange = metadata.shortTermChanges.appliesToOrder(data.order).isNotEmpty;
    return DASTableCell(
      padding: hasShortTermChange ? EdgeInsets.all(SBBSpacing.xSmall).copyWith(left: SBBSpacing.small) : null,
      child: FittedBox(
        fit: .scaleDown,
        alignment: .bottomLeft,
        child: Column(
          mainAxisAlignment: .end,
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Text(data.kilometre[0].toStringAsFixed(1)),
            if (data.kilometre.length > 1) Text(data.kilometre[1].toStringAsFixed(1)),
          ],
        ),
      ),
      alignment: .bottomLeft,
    );
  }

  DASTableCell routeCell(BuildContext context) {
    final vm = context.read<JourneyTableViewModel>();

    return DASTableCell(
      padding: .all(0.0),
      alignment: null,
      clipBehavior: .none,
      child: RouteCellBody(
        isCurrentPosition: isCurrentChevronPosition,
        isRouteStart: vm.journeyStart == data,
        isRouteEnd: vm.journeyEnd == data,
        chevronAnimationData: config.chevronAnimationData,
        chevronPosition: calculatedChevronPosition,
        shortTermChangeData: routeCellShortTermChangeData,
      ),
    );
  }

  ShortTermChangeRouteCellData? get routeCellShortTermChangeData {
    ShortTermChange? shortTermChange = metadata.shortTermChanges.appliesToOrder(data.order).getHighestPriority;
    if (shortTermChange is! TrainRunReroutingChange) shortTermChange = null;
    if (shortTermChange == null) return null;

    return (
      drawMiddle: shortTermChange.startOrder != data.order && shortTermChange.endOrder != data.order,
      drawEnd: shortTermChange.endOrder == data.order,
      drawStart: shortTermChange.startOrder == data.order,
    );
  }

  bool get isCurrentChevronPosition => chevronPosition.currentPosition == data;

  DASTableCell trackEquipment(BuildContext context) {
    if (config.trackEquipmentRenderData == null) {
      return DASTableCell.empty();
    }

    return DASTableCell(
      padding: .all(0.0),
      alignment: null,
      child: TrackEquipmentCellBody(renderData: config.trackEquipmentRenderData!),
    );
  }

  DASTableCell localSpeedCell(BuildContext context) {
    return speedCell(data.localSpeeds);
  }

  DASTableCell brakedWeightSpeedCell(BuildContext context) {
    if (isInEtcsLevel2Segment && data.dataType != .cabSignaling) {
      return DASTableCell.empty();
    }
    final isValidationMode = DI.get<ValidationModeViewModel>().validationModeValue;
    return DASTableCell(
      alignment: .center,
      padding: .symmetric(vertical: 2.0, horizontal: isValidationMode ? 0 : SBBSpacing.xSmall),
      child: DI.get<ValidationModeViewModel>().validationModeValue
          ? MultiLineSpeedCellBody(
              order: data.order,
              showSpeedBehavior: showSpeedBehavior,
              isNextStop: _isNextStop,
            )
          : LineSpeedCellBody(
              order: data.order,
              showSpeedBehavior: showSpeedBehavior,
              isNextStop: _isNextStop,
            ),
    );
  }

  DASTableCell speedCell(List<TrainSeriesSpeed>? speedData) {
    final selectedBrakeSeries = config.settings.currentBrakeSeries;
    final trainSeriesSpeed = speedData.speedFor(
      selectedBrakeSeries?.trainSeries,
      brakedWeightPercentage: selectedBrakeSeries?.brakedWeightPercentage,
    );

    return DASTableCell(
      alignment: .center,
      padding: .symmetric(vertical: 2.0, horizontal: SBBSpacing.xSmall),
      child: SpeedDisplay(
        speed: trainSeriesSpeed?.speed,
        isNextStop: _isNextStop,
      ),
    );
  }

  DASTableCell bracketStation(BuildContext context) {
    final bracketStationRenderData = config.bracketStationRenderData;
    if (bracketStationRenderData == null) return DASTableCell.empty();

    return DASTableCell(
      padding: .all(0.0),
      clipBehavior: .none,
      child: BracketStationCellBody(
        stationAbbreviation: config.bracketStationRenderData!.isStart
            ? bracketStationRenderData.stationAbbreviation
            : null,
        height: height,
      ),
    );
  }

  DASTableCell communicationNetworkCell(BuildContext context) {
    final networkChange = metadata.communicationNetworkChanges.changeAtOrder(data.order);
    if (networkChange == null) return DASTableCell.empty();

    return DASTableCell(
      alignment: .bottomCenter,
      child: CommunicationNetworkIcon(networkType: networkChange),
    );
  }

  DASTableCell timeCell(BuildContext context) => DASTableCell.empty();

  DASTableCell informationCell(BuildContext context) => DASTableCell.empty();

  DASTableCell advisedSpeedCell(BuildContext context) {
    final advisedSpeedsSegment = metadata.advisedSpeedSegments.appliesToOrder(data.order);
    final isLastAdvisedSpeed = advisedSpeedsSegment.firstOrNull?.endData == data;
    final showAdvisedSpeed =
        advisedSpeedsSegment.isNotEmpty &&
        journeyPosition.currentPosition != null &&
        advisedSpeedsSegment.first.appliesToOrder(journeyPosition.currentPosition!.order);

    if (showAdvisedSpeed && !isLastAdvisedSpeed) {
      final isFirst = advisedSpeedsSegment.first.startOrder == data.order;

      return DASTableCell(
        padding: .all(0.0),
        clipBehavior: .none,
        child: AdvisedSpeedCellBody(
          metadata: metadata,
          order: data.order,
          showSpeedBehavior: isFirst ? .always : showSpeedBehavior,
        ),
      );
    }

    return DASTableCell(
      child: CalculatedSpeedCellBody(
        order: data.order,
        showSpeedBehavior: showAdvisedSpeed && isLastAdvisedSpeed ? .alwaysOrPrevious : showSpeedBehavior,
        isNextStop: _isNextStop,
      ),
    );
  }

  DASTableCell iconsCell1(BuildContext context) => DASTableCell.empty();

  DASTableCell iconsCell2(BuildContext context) => DASTableCell.empty();

  DASTableCell iconsCell3(BuildContext context) => DASTableCell.empty();

  DASTableCell gradientUphillCell(BuildContext context) => DASTableCell.empty();

  DASTableCell gradientDownhillCell(BuildContext context) => DASTableCell.empty();

  bool get isInEtcsLevel2Segment => metadata.nonStandardTrackEquipmentSegments.isInEtcsLevel2Segment(data.order);

  /// The style of the cells that are highlighted if an additional speed restriction applies to this row.
  ///
  /// The next stop highlighting takes precedence over the additional speed restriction.
  DASTableCellStyle? _additionalSpeedRestrictionStyle(BuildContext context) {
    if (_isNextStop || getAdditionalSpeedRestriction() == null) return null;
    return DASTableCellStyle(
      backgroundColor: DASColors.additionalSpeedRestriction,
      foregroundColor: ThemeUtil.getColor(context, SBBColors.black, SBBColors.white),
    );
  }

  /// Applies [style] beneath the own style of the [cell], so that the fields of the cell style win.
  DASTableCell _withStyle(DASTableCell cell, DASTableCellStyle? style) {
    if (style == null) return cell;
    return cell.copyWith(style: style.merge(cell.style));
  }

  AdditionalSpeedRestriction? getAdditionalSpeedRestriction() {
    return metadata.additionalSpeedRestrictions
        .where(
          (it) =>
              it.orderFrom <= data.order &&
              it.orderTo >= data.order &&
              it.isDisplayed(metadata.nonStandardTrackEquipmentSegments),
        )
        .firstOrNull;
  }

  ShowSpeedBehavior get showSpeedBehavior => .never;

  bool get _isNextStop => journeyPosition.nextStop == data;

  static double rowHeightForData(BaseData data, BrakeSeries? currentBrakeSeries) {
    return switch (data.dataType) {
      .servicePoint => ServicePointRow.calculateHeight(data as ServicePoint, currentBrakeSeries),
      _ => CellRowBuilder.rowHeight,
    };
  }

  double get calculatedChevronPosition => CellRowBuilder.calculateChevronPosition(data, height);

  static double calculateChevronPosition(BaseData data, double height) {
    switch (data.dataType) {
      case .servicePoint:
        final servicePoint = data as ServicePoint;
        if (servicePoint.isStop) {
          return RouteCellBody.routeCirclePosition - RouteChevron.chevronHeight;
        } else {
          return RouteCellBody.routeCirclePosition;
        }
      case .baliseLevelCrossingGroup:
        return height * 0.5;
      default:
        // additional -2.5 because line overdraws a bit from rotation
        return height - RouteChevron.chevronHeight - 2.5;
    }
  }

  DASTableRowDecoration? _decorationWithOptionalShortTermChangeBorders(BuildContext context) {
    final shortTermChange = metadata.shortTermChanges.appliesToOrder(data.order).getHighestPriority;
    if (shortTermChange == null) return decoration;
    final isShortTermChangeStart = shortTermChange.startOrder == data.order;
    final isShortTermChangeEnd = shortTermChange.endOrder == data.order;

    final borderSide = BorderSide(
      color: ThemeUtil.getDASOperationalChangeColor(context),
      width: 4.0,
    );
    final border = Border(
      left: borderSide,
      right: borderSide,
      top: isShortTermChangeStart ? borderSide.copyWith(width: 1) : BorderSide.none,
      bottom: isShortTermChangeEnd ? borderSide.copyWith(width: 1) : BorderSide.none,
    );

    return decoration?.copyWith(border: border) ?? DASTableRowDecoration(border: border);
  }
}
