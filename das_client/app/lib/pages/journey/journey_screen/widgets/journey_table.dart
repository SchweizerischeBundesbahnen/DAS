import 'dart:io';
import 'dart:math';

import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/pages/journey/brake_load_slip/brake_load_slip_view_model.dart';
import 'package:app/pages/journey/journey_screen/detail_modal/additional_speed_restriction_modal/additional_speed_restriction_modal_view_model.dart';
import 'package:app/pages/journey/journey_screen/detail_modal/detail_modal_view_model.dart';
import 'package:app/pages/journey/journey_screen/journey_overview.dart';
import 'package:app/pages/journey/journey_screen/journey_table_scroll_controller.dart';
import 'package:app/pages/journey/journey_screen/view_model/arrival_departure_time_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/collapsible_rows_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/journey_table_advancement_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/journey_table_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/chevron_position_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/journey_position_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/model/journey_table_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/switchback_annotation.dart';
import 'package:app/pages/journey/journey_screen/widgets/brake_series_selection.dart';
import 'package:app/pages/journey/journey_screen/widgets/chevron_animation_wrapper.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/additional_speed_restriction_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/balise_level_crossing_group_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/balise_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/basic_text_accordion_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cab_signaling_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cell_row_builder.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/column_definition.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/combined_foot_note_and_text_annotations.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/combined_foot_note_and_text_annotations_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/communication_network_change_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/bracket_station_render_data.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/chevron_animation_data.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/journey_config.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/config/track_equipment_render_data.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/connection_track_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/curve_point_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/foot_note_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/level_crossing_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/loading_table.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/protection_section_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/service_point_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/shunting_movement_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/signal_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/speed_change_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/suspicious_journey_point_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/switchback_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/train_driver_turnover_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/tram_area_row.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/whistle_row.dart';
import 'package:app/pages/journey/journey_validation/multi_brake_series_selection.dart';
import 'package:app/pages/journey/journey_validation/multi_brake_series_selection_view_model.dart';
import 'package:app/pages/journey/journey_validation/validation_mode_view_model.dart';
import 'package:app/pages/journey/view_model/decisive_gradient_view_model.dart';
import 'package:app/pages/journey/view_model/journey_settings_view_model.dart';
import 'package:app/pages/journey/view_model/model/journey_settings.dart';
import 'package:app/theme/das_colors.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/accordion/accordion.dart';
import 'package:app/widgets/assets.dart';
import 'package:app/widgets/table/das_table.dart';
import 'package:app/widgets/table/das_table_column.dart';
import 'package:app/widgets/table/row/das_table_row_builder.dart';
import 'package:collection/collection.dart';
import 'package:core_data/component.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';
import 'package:user_properties/component.dart';

class JourneyTable extends StatelessWidget {
  const JourneyTable({super.key});

  static const Key loadedJourneyTableKey = Key('loadedJourneyTable');
  static const Key brakeSeriesHeaderKey = Key('brakeSeriesHeader');
  static const Key differentBrakeSeriesWarningKey = Key('differentBrakeSeriesWarning');

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<JourneyTableViewModel>();
    final advancementViewModel = context.read<JourneyTableAdvancementViewModel>();
    final multiBrakeSeriesVM = DI.get<MultiBrakeSeriesSelectionViewModel>();

    return StreamBuilder(
      stream: multiBrakeSeriesVM.brakeSeriesModel,
      builder: (context, asyncSnapshot) {
        return StreamBuilder<JourneyTableModel>(
          stream: viewModel.model,
          initialData: viewModel.modelValue,
          builder: (context, snapshot) {
            final model = snapshot.requireData;
            return switch (model) {
              TableLoading() => JourneyLoadingTable.withDefaults(context),
              TableLoaded() => KeyedSubtree(
                key: loadedJourneyTableKey,
                child: NotificationListener<UserScrollNotification>(
                  onNotification: (_) {
                    advancementViewModel.resetIdleScrollTimer();
                    return false;
                  },
                  child: _table(context, model),
                ),
              ),
            };
          },
        );
      },
    );
  }

  Widget _table(BuildContext context, TableLoaded model) {
    final columns = _generateColumns(context, model.journeyMetadata, model.journeySettings, model.detailModalType);

    final rowBuilders = _generateRowBuilders(
      context: context,
      journeyTableRowData: model.journeyTableRowData,
      metadata: model.journeyMetadata,
      settings: model.journeySettings,
      collapsedRows: model.collapsedRows,
      journeyPosition: model.journeyPosition,
      chevronPosition: model.chevronPosition,
      leftOffsetToInformationCell: columns.leftOffsetTo(columnId: ColumnDefinition.informationCell.index),
      leftOffsetToRouteCell: columns.leftOffsetTo(columnId: ColumnDefinition.route.index),
      acknowledgedModifications: model.acknowledgedModifications,
    );
    final journeyTableScrollController = DI.get<JourneyTableScrollController>();
    journeyTableScrollController.updateRenderedRows(rowBuilders);

    return Padding(
      padding: const .symmetric(horizontal: JourneyOverview.horizontalPadding),
      child: ChevronAnimationWrapper(
        chevronPosition: model.chevronPosition,
        child: DASTable(
          key: journeyTableScrollController.tableKey,
          scrollController: journeyTableScrollController.scrollController,
          columns: columns,
          rows: rowBuilders.map((it) => it.build(context)).toList(),
          bottomMarginAdjustment: _platformDependentBottomMarginAdjustment(rowBuilders),
        ),
      ),
    );
  }

  List<DASTableRowBuilder> _generateRowBuilders({
    required BuildContext context,
    required List<BaseData> journeyTableRowData,
    required Metadata metadata,
    required JourneySettings settings,
    required Map<int, CollapsedState> collapsedRows,
    required JourneyPositionModel journeyPosition,
    required ChevronPositionModel chevronPosition,
    required double leftOffsetToInformationCell,
    required double leftOffsetToRouteCell,
    required Set<Modification> acknowledgedModifications,
  }) {
    final groupedRows = journeyTableRowData
        .whereType<BaliseLevelCrossingGroup>()
        .map((it) => it.groupedElements)
        .expand((it) => it)
        .toList();

    final journeyTableVM = context.read<JourneyTableViewModel>();

    // Calculated once for all rows to avoid iterating over all rows per row.
    final trackEquipmentRenderData = TrackEquipmentRenderData.fromRows(
      rows: journeyTableRowData,
      metadata: metadata,
      currentBrakeSeries: settings.currentBrakeSeries,
    );
    final chevronAnimationData = ChevronAnimationData.fromJourneyPoints(
      journeyPoints: journeyTableRowData.whereType<JourneyPoint>().toList(),
      chevronPositionModel: chevronPosition,
      currentBrakeSeries: settings.currentBrakeSeries,
      expandedGroups: settings.expandedGroups,
      journeyEnd: journeyTableVM.journeyEnd,
    );

    return List.generate(journeyTableRowData.length, (index) {
      final rowData = journeyTableRowData[index];
      final modification = rowData is JourneyPoint ? rowData.modification : null;

      final journeyConfig = JourneyConfig(
        settings: settings,
        trackEquipmentRenderData: trackEquipmentRenderData[index],
        bracketStationRenderData: BracketStationRenderData.from(data: rowData, metadata: metadata),
        chevronAnimationData: chevronAnimationData[rowData],
        showModification: settings.showAcknowledgedModifications || !acknowledgedModifications.contains(modification),
      );

      var attachAnnotationToPrevious = false;
      if (index > 0) {
        final previous = journeyTableRowData[index - 1];
        attachAnnotationToPrevious =
            previous is JourneyAnnotation || (previous is ServicePoint && previous.order == rowData.order);
      }

      final acknowledgeModificationCallback = _acknowledgeModificationCallback(context, modification, journeyTableVM);

      switch (rowData.dataType) {
        case .servicePoint:
          return ServicePointRow(
            metadata: metadata,
            data: rowData as ServicePoint,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            context: context,
            rowIndex: index,
            onDoubleTap: acknowledgeModificationCallback,
          );
        case .protectionSection:
          return ProtectionSectionRow(
            metadata: metadata,
            data: rowData as ProtectionSection,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
            onDoubleTap: acknowledgeModificationCallback,
          );
        case .curvePoint:
          return CurvePointRow(
            metadata: metadata,
            data: rowData as CurvePoint,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
            onDoubleTap: acknowledgeModificationCallback,
          );
        case .signal:
          return SignalRow(
            metadata: metadata,
            data: rowData as Signal,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
            onDoubleTap: acknowledgeModificationCallback,
          );
        case .additionalSpeedRestriction:
          return AdditionalSpeedRestrictionRow(
            metadata: metadata,
            data: rowData as AdditionalSpeedRestrictionData,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            onTap: () => _onAdditionalSpeedRestrictionTap(context, rowData),
            rowIndex: index,
          );
        case .connectionTrack:
          return ConnectionTrackRow(
            metadata: metadata,
            data: rowData as ConnectionTrack,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
          );
        case .speedChange:
          return SpeedChangeRow(
            metadata: metadata,
            data: rowData as SpeedChange,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
            onDoubleTap: acknowledgeModificationCallback,
          );
        case .cabSignaling:
          return CABSignalingRow(
            metadata: metadata,
            data: rowData as CABSignaling,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
          );
        case .balise:
          return BaliseRow(
            metadata: metadata,
            data: rowData as Balise,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            isGrouped: groupedRows.contains(rowData),
            rowIndex: index,
          );
        case .whistle:
          return WhistleRow(
            metadata: metadata,
            data: rowData as Whistle,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
          );
        case .levelCrossing:
          return LevelCrossingRow(
            metadata: metadata,
            data: rowData as LevelCrossing,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            isGrouped: groupedRows.contains(rowData),
            rowIndex: index,
          );
        case .tramArea:
          return TramAreaRow(
            metadata: metadata,
            data: rowData as TramArea,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
          );
        case .baliseLevelCrossingGroup:
          return BaliseLevelCrossingGroupRow(
            metadata: metadata,
            data: rowData as BaliseLevelCrossingGroup,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            onTap: () => _onBaliseLevelCrossingGroupTap(context, rowData, settings),
            rowIndex: index,
            context: context,
            isExpanded: settings.expandedGroups.contains(rowData.order),
          );
        case .opFootNote || .lineFootNote || .trackFootNote:
          return FootNoteRow(
            metadata: metadata,
            data: rowData as BaseFootNote,
            config: journeyConfig,
            isExpanded: collapsedRows.stateOf(rowData) != .collapsed,
            addTopMargin: !attachAnnotationToPrevious,
            rowIndex: index,
            leftPadding: leftOffsetToInformationCell - Accordion.contentPadding,
          );
        case .ruIndication || .operationalIndication || .personalNote:
          return BasicTextAccordionRow(
            metadata: metadata,
            data: rowData as JourneyAnnotation,
            config: journeyConfig,
            collapsedState: collapsedRows.stateOf(rowData),
            rowIndex: index,
            leftPadding: leftOffsetToInformationCell - Accordion.contentPadding,
          );
        case .combinedFootNoteAndTextAnnotations:
          return CombinedFootNoteAndTextAnnotationsRow(
            rowIndex: index,
            metadata: metadata,
            data: rowData as CombinedFootNoteAndTextAnnotations,
            footNoteState: collapsedRows.stateOf(rowData.footNote),
            textAnnotationStates: collapsedRows.whereContains(rowData.textAnnotations),
            leftPadding: leftOffsetToInformationCell - Accordion.contentPadding,
          );
        case .communicationNetworkChannel:
          return CommunicationNetworkChangeRow(
            metadata: metadata,
            data: rowData as CommunicationNetworkChange,
            journeyPosition: journeyPosition,
            chevronPosition: chevronPosition,
            config: journeyConfig,
            rowIndex: index,
            context: context,
          );
        case .shuntingMovement:
          return ShuntingMovementRow(
            metadata: metadata,
            data: rowData as ShuntingMovement,
            rowIndex: index,
          );
        case .trainDriverTurnover:
          return TrainDriverTurnoverRow(
            metadata: metadata,
            data: rowData as TrainDriverTurnover,
            rowIndex: index,
          );
        case .suspiciousJourneyPoint:
          return SuspiciousJourneyPointRow(
            metadata: metadata,
            data: rowData as SuspiciousJourneyPoint,
            rowIndex: index,
          );
        case Datatype.switchback:
          return SwitchbackRow(
            metadata: metadata,
            data: rowData as SwitchbackAnnotation,
            rowIndex: index,
            routePadding: leftOffsetToRouteCell,
            informationPadding: leftOffsetToInformationCell,
          );
      }
    });
  }

  List<DASTableColumn> _generateColumns(
    BuildContext context,
    Metadata? metadata,
    JourneySettings? settings,
    DetailModalType? openModalType,
  ) {
    if (DI.get<ValidationModeViewModel>().validationModeValue) return _validationJourneyTable(context);

    final currentBrakeSeries = settings?.currentBrakeSeries;

    final decisiveGradientVM = context.read<DecisiveGradientViewModel>();
    final timeViewModel = context.read<ArrivalDepartureTimeViewModel>();
    final userPropertiesRepository = DI.get<UserPropertiesRepository>();

    return [
      if (openModalType == null || openModalType == .additionalSpeedRestriction) ...[
        if (userPropertiesRepository.showDecisiveGradient ||
            (!userPropertiesRepository.showDecisiveGradient && !decisiveGradientVM.showDecisiveGradientValue))
          DASTableColumn(
            id: ColumnDefinition.kilometre.index,
            child: Text(context.l10n.p_journey_table_kilometre_label),
            width: 66.0,
            onTap: !userPropertiesRepository.showDecisiveGradient
                ? () => decisiveGradientVM.toggleShowDecisiveGradient()
                : null,
          ),
        if (userPropertiesRepository.showDecisiveGradient || decisiveGradientVM.showDecisiveGradientValue) ...[
          DASTableColumn(
            id: ColumnDefinition.gradientDownhill.index,
            child: Text('-'),
            width: 40.0,
            onTap: !userPropertiesRepository.showDecisiveGradient
                ? () => decisiveGradientVM.toggleShowDecisiveGradient()
                : null,
          ),
          DASTableColumn(
            id: ColumnDefinition.gradientUphill.index,
            child: Text('+'),
            width: 40.0,
            onTap: !userPropertiesRepository.showDecisiveGradient
                ? () => decisiveGradientVM.toggleShowDecisiveGradient()
                : null,
          ),
        ],
      ],
      if (openModalType == null || openModalType != .additionalSpeedRestriction)
        DASTableColumn(
          id: ColumnDefinition.time.index,
          child: StreamBuilder(
            stream: timeViewModel.showOperationalTime,
            builder: (context, showOperationalTimeSnap) => Text(
              showOperationalTimeSnap.data ?? false
                  ? context.l10n.p_journey_table_time_label_new
                  : context.l10n.p_journey_table_time_label_planned,
            ),
          ),
          width: 111.0,
          onTap: () => timeViewModel.toggleOperationalTime(),
        ),
      DASTableColumn(id: ColumnDefinition.route.index, width: 48.0), // route column
      DASTableColumn(id: ColumnDefinition.trackEquipment.index, width: 20.0), // track equipment column
      DASTableColumn(id: ColumnDefinition.icons1.index, width: 64.0), // icons column
      DASTableColumn(id: ColumnDefinition.bracketStation.index, width: 0.0), // bracket station column
      DASTableColumn(
        id: ColumnDefinition.informationCell.index,
        child: Text(context.l10n.p_journey_table_journey_information_label),
        expanded: true,
        alignment: .centerLeft,
      ),
      DASTableColumn(id: ColumnDefinition.icons2.index, width: 68.0), // icons column
      DASTableColumn(id: ColumnDefinition.icons3.index, width: 48.0), // icons column
      DASTableColumn(
        id: ColumnDefinition.localSpeed.index,
        child: Text(context.l10n.p_journey_table_graduated_speed_label),
        width: 100.0,
        decoration: DASTableColumnDecoration(
          border: Border(
            right: BorderSide(color: ThemeUtil.getDASTableBorderColor(context), width: 2.0),
          ),
        ),
      ),
      DASTableColumn(
        id: ColumnDefinition.brakedWeightSpeed.index,
        child: _brakedWeightSpeedHeader(context, currentBrakeSeries),
        padding: EdgeInsets.zero,
        width: 62.0,
        onTap: () => _onBrakeSeriesTap(context, metadata, settings),
        headerKey: brakeSeriesHeaderKey,
        decoration: DASTableColumnDecoration(
          border: Border(
            right: BorderSide(color: ThemeUtil.getDASTableBorderColor(context), width: 2.0),
          ),
        ),
      ),
      DASTableColumn(
        id: ColumnDefinition.advisedSpeed.index,
        child: Text(context.l10n.p_journey_table_advised_speed_label),
        width: 62.0,
      ),
    ];
  }

  Widget _brakedWeightSpeedHeader(BuildContext context, BrakeSeries? currentBrakeSeries) {
    final brakeLoadSlipVM = context.read<BrakeLoadSlipViewModel>();

    return StreamBuilder(
      stream: brakeLoadSlipVM.formationRun,
      initialData: brakeLoadSlipVM.formationRunValue,
      builder: (context, _) {
        return brakeLoadSlipVM.isJourneyAndActiveFormationRunBrakeSeriesDifferent()
            ? _brakedWeightHeaderNotification(context, currentBrakeSeries)
            : Text(
                currentBrakeSeries?.name ?? '??',
                style: sbbTextStyle.lightStyle.small,
              );
      },
    );
  }

  Stack _brakedWeightHeaderNotification(BuildContext context, BrakeSeries? currentBrakeSeries) {
    return Stack(
      key: differentBrakeSeriesWarningKey,
      clipBehavior: Clip.none,
      children: [
        Positioned(
          top: -2,
          left: -SBBSpacing.xSmall,
          right: -2,
          bottom: -2,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(color: SBBColors.peach, width: SBBSpacing.xSmall),
                top: BorderSide(color: SBBColors.peach, width: 2),
                right: BorderSide(color: SBBColors.peach, width: 2),
                bottom: BorderSide(color: SBBColors.peach, width: 2),
              ),
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(SBBSpacing.small),
                right: Radius.circular(SBBSpacing.xSmall),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  currentBrakeSeries?.name ?? '??',
                  style: sbbTextStyle.boldStyle.small,
                ),
                SvgPicture.asset(
                  AppAssets.iconSignExclamationPoint,
                  colorFilter: ColorFilter.mode(ThemeUtil.getIconColor(context), BlendMode.srcIn),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _onBaliseLevelCrossingGroupTap(
    BuildContext context,
    BaliseLevelCrossingGroup group,
    JourneySettings settings,
  ) {
    final newList = List<int>.from(settings.expandedGroups);
    if (settings.expandedGroups.contains(group.order)) {
      newList.remove(group.order);
    } else {
      newList.add(group.order);
    }

    context.read<JourneySettingsViewModel>().updateExpandedGroups(newList);
  }

  Future<void> _onBrakeSeriesTap(BuildContext context, Metadata? metadata, JourneySettings? settings) async {
    final viewModel = context.read<JourneySettingsViewModel>();
    final availableBrakeSeries = await viewModel.availableBrakeSeries(metadata);

    if (!context.mounted) return;

    final selectedBrakeSeries = await showSBBBottomSheet<BrakeSeries>(
      context: context,
      titleText: context.l10n.p_journey_brake_series,
      isScrollControlled: true,
      style: const SBBBottomSheetStyle(constraints: BoxConstraints()),
      body: BrakeSeriesSelection(
        availableBrakeSeries: availableBrakeSeries,
        selectedBrakeSeries: settings?.currentBrakeSeries,
      ),
    );

    if (selectedBrakeSeries != null) viewModel.updateBrakeSeries(selectedBrakeSeries);
  }

  void _onAdditionalSpeedRestrictionTap(BuildContext context, AdditionalSpeedRestrictionData data) {
    final viewModel = context.read<AdditionalSpeedRestrictionModalViewModel>();
    viewModel.open(context, data);
  }

  double _platformDependentBottomMarginAdjustment(List<DASTableRowBuilder<dynamic>> rowBuilders) {
    final marginAdjustment = Platform.isIOS
        ? rowBuilders.lastWhereOrNull((it) => it.stickyLevel == .first)?.height ?? CellRowBuilder.rowHeight
        : 0.0;
    return marginAdjustment;
  }

  List<DASTableColumn> _validationJourneyTable(BuildContext context) {
    final multiBrakeSeriesVM = DI.get<MultiBrakeSeriesSelectionViewModel>();
    return [
      DASTableColumn(
        id: ColumnDefinition.kilometre.index,
        child: Text(context.l10n.p_journey_table_kilometre_label),
        width: 66.0,
      ),
      DASTableColumn(
        id: ColumnDefinition.informationCell.index,
        child: Text(context.l10n.p_journey_table_journey_information_label),
        expanded: true,
        alignment: .centerLeft,
      ),
      DASTableColumn(
        id: ColumnDefinition.brakedWeightSpeed.index,
        child: _multiBrakeSeriesHeader(multiBrakeSeriesVM),
        padding: EdgeInsets.zero,
        width: 62.0 * max(multiBrakeSeriesVM.brakeSeriesModelValue.selectedBrakeSeries.length, 1),
        onTap: () => _onMultiBrakeSeriesTap(context),
        headerKey: brakeSeriesHeaderKey,
      ),
    ];
  }

  Future<void> _onMultiBrakeSeriesTap(BuildContext context) async {
    final viewModel = context.read<JourneySettingsViewModel>();

    final selectedBrakeSeries = await showSBBBottomSheet<BrakeSeries>(
      context: context,
      titleText: context.l10n.p_journey_brake_series,
      isScrollControlled: true,
      style: const SBBBottomSheetStyle(constraints: BoxConstraints()),
      body: MultiBrakeSeriesSelection(),
    );

    if (selectedBrakeSeries != null) viewModel.updateBrakeSeries(selectedBrakeSeries);
  }

  Widget? _multiBrakeSeriesHeader(MultiBrakeSeriesSelectionViewModel multiBrakeSeriesVM) {
    final selectedBrakeSeries = multiBrakeSeriesVM.brakeSeriesModelValue.selectedBrakeSeries;
    if (selectedBrakeSeries.isEmpty) return Text('??', style: sbbTextStyle.lightStyle.small);

    return Row(
      mainAxisAlignment: .spaceEvenly,
      children: multiBrakeSeriesVM.brakeSeriesModelValue.selectedBrakeSeries
          .map(
            (it) => ConstrainedBox(
              constraints: BoxConstraints(minWidth: 62.0),
              child: Center(child: Text(it.name, style: sbbTextStyle.lightStyle.small)),
            ),
          )
          .toList(growable: false),
    );
  }

  VoidCallback? _acknowledgeModificationCallback(
    BuildContext context,
    Modification? modification,
    JourneyTableViewModel vm,
  ) {
    return modification != null
        ? () {
            vm.acknowledgeModification(modification);
            SBBToast.of(context).show(
              style: SBBToastStyle(
                titleTextStyle: SBBTextStyles.mediumLight,
                backgroundColor: DASColors.modificationToastColor,
                padding: EdgeInsets.symmetric(horizontal: SBBSpacing.xLarge, vertical: SBBSpacing.small),
              ),
              titleText: context.l10n.w_journey_table_modification_acknowledged,
              action: GestureDetector(
                onTap: () {
                  vm.undoModificationAcknowledgement(modification);
                },
                child: Text(
                  context.l10n.w_journey_table_modification_acknowledged_undo,
                  style: SBBTextStyles.mediumBold,
                ),
              ),
              duration: SBBToast.durationLong,
            );
          }
        : null;
  }
}
