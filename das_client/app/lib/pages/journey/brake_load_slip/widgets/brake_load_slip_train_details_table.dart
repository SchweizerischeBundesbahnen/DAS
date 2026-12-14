import 'package:app/i18n/i18n.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/das_badge_overlay.dart';
import 'package:app/widgets/das_circle_badge.dart';
import 'package:material_ui/material_ui.dart';
import 'package:formation/component.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

typedef TextFunction = Text Function(String);

class BrakeLoadSlipTrainDetailsTable extends StatelessWidget {
  static const double _rowHeight = 32.0;

  const BrakeLoadSlipTrainDetailsTable({required this.formationRunChange, super.key});

  final FormationRunChange formationRunChange;

  @override
  Widget build(BuildContext context) {
    return DataTable(
      dataRowMinHeight: _rowHeight,
      dataRowMaxHeight: _rowHeight,
      headingRowHeight: _rowHeight,
      columnSpacing: SBBSpacing.medium,
      horizontalMargin: SBBSpacing.xSmall,
      dividerThickness: 1,
      headingTextStyle: context.textStyles.lightStyle.small,
      dataTextStyle: context.textStyles.romanStyle.small,
      columns: [
        DataColumn(
          label: Text(''),
        ),
        DataColumn(
          label: Align(
            alignment: Alignment.center,
            child: Text(context.l10n.p_brake_load_slip_train_data_table_header_traction),
          ),
          numeric: true,
        ),
        DataColumn(
          label: Align(
            alignment: Alignment.center,
            child: Text(context.l10n.p_brake_load_slip_train_data_table_header_hauled_load),
          ),
          numeric: true,
        ),
        DataColumn(
          label: Align(
            alignment: Alignment.center,
            child: Text(context.l10n.p_brake_load_slip_train_data_table_header_formation),
          ),
          numeric: true,
        ),
      ],
      rows: [
        _buildDataRow(
          context.l10n.p_brake_load_slip_train_data_table_vmax,
          formationRunChange.formationRun.tractionMaxSpeedInKmh?.toString(),
          formationRunChange.hasChanged(.tractionMaxSpeedInKmh),
          formationRunChange.formationRun.hauledLoadMaxSpeedInKmh?.toString(),
          formationRunChange.hasChanged(.hauledLoadMaxSpeedInKmh),
          formationRunChange.formationRun.formationMaxSpeedInKmh?.toString(),
          formationRunChange.hasChanged(.formationMaxSpeedInKmh),
          context,
        ),
        _buildDataRow(
          context.l10n.p_brake_load_slip_train_data_table_length,
          (formationRunChange.formationRun.tractionLengthInCm / 100).toString(),
          formationRunChange.hasChanged(.tractionLengthInCm),
          (formationRunChange.formationRun.hauledLoadLengthInCm / 100).toString(),
          formationRunChange.hasChanged(.hauledLoadLengthInCm),
          (formationRunChange.formationRun.formationLengthInCm / 100).toString(),
          formationRunChange.hasChanged(.formationLengthInCm),
          context,
        ),
        _buildDataRow(
          context.l10n.p_brake_load_slip_train_data_table_weight,
          formationRunChange.formationRun.tractionWeightInT.toString(),
          formationRunChange.hasChanged(.tractionWeightInT),
          formationRunChange.formationRun.hauledLoadWeightInT.toString(),
          formationRunChange.hasChanged(.hauledLoadWeightInT),
          formationRunChange.formationRun.formationWeightInT.toString(),
          formationRunChange.hasChanged(.formationWeightInT),
          context,
        ),
        _buildDataRow(
          context.l10n.p_brake_load_slip_train_data_table_braked_weight,
          formationRunChange.formationRun.tractionBrakedWeightInT.toString(),
          formationRunChange.hasChanged(.tractionBrakedWeightInT),
          formationRunChange.formationRun.hauledLoadBrakedWeightInT.toString(),
          formationRunChange.hasChanged(.hauledLoadBrakedWeightInT),
          formationRunChange.formationRun.formationBrakedWeightInT.toString(),
          formationRunChange.hasChanged(.formationBrakedWeightInT),
          context,
        ),
        _buildDataRow(
          context.l10n.p_brake_load_slip_brake_details_holding_force,
          (formationRunChange.formationRun.tractionHoldingForceInHectoNewton / 10).toString(),
          formationRunChange.hasChanged(.tractionHoldingForceInHectoNewton),
          ((formationRunChange.formationRun.hauledLoadHoldingForceInHectoNewton ?? 0) / 10).toString(),
          formationRunChange.hasChanged(.hauledLoadHoldingForceInHectoNewton),
          (formationRunChange.formationRun.formationHoldingForceInHectoNewton / 10).toString(),
          formationRunChange.hasChanged(.formationHoldingForceInHectoNewton),
          context,
        ),
      ],
    );
  }

  DataRow _buildDataRow(
    String label,
    String? c1,
    bool hasChangeC1,
    String? c2,
    bool hasChangeC2,
    String? c3,
    bool hasChangeC3,
    BuildContext context,
  ) {
    return DataRow(
      cells: [
        DataCell(
          Text(label, style: context.textStyles.romanStyle.medium, maxLines: 1, overflow: .ellipsis),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: _wrappedText(c1, hasChangeC1, _hasAnyChangesColumnOne, context),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: _wrappedText(c2, hasChangeC2, _hasAnyChangesColumnTwo, context),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: _wrappedText(c3, hasChangeC3, _hasAnyChangesColumnThree, context),
          ),
        ),
      ],
    );
  }

  Widget _wrappedText(String? text, bool hasChange, bool padRight, BuildContext context) {
    final finalStyle = hasChange ? context.textStyles.boldStyle.medium : context.textStyles.romanStyle.medium;
    const rightPadding = EdgeInsets.only(right: SBBSpacing.small);
    Widget child = Text(text ?? '', style: finalStyle, maxLines: 1, overflow: .ellipsis);

    if (hasChange) {
      child = DASBadgeOverlay(
        badgeOffset: Offset(0, -SBBSpacing.small),
        badge: DASCircleBadge(color: ThemeUtil.getDASOperationalChangeColor(context)),
        child: child,
      );
    }
    if (padRight) child = Padding(padding: rightPadding, child: child);

    return child;
  }

  bool get _hasAnyChangesColumnOne {
    return formationRunChange.hasChanged(.tractionMaxSpeedInKmh) ||
        formationRunChange.hasChanged(.tractionLengthInCm) ||
        formationRunChange.hasChanged(.tractionWeightInT) ||
        formationRunChange.hasChanged(.tractionBrakedWeightInT) ||
        formationRunChange.hasChanged(.tractionHoldingForceInHectoNewton);
  }

  bool get _hasAnyChangesColumnTwo {
    return formationRunChange.hasChanged(.hauledLoadMaxSpeedInKmh) ||
        formationRunChange.hasChanged(.hauledLoadLengthInCm) ||
        formationRunChange.hasChanged(.hauledLoadWeightInT) ||
        formationRunChange.hasChanged(.hauledLoadBrakedWeightInT) ||
        formationRunChange.hasChanged(.hauledLoadHoldingForceInHectoNewton);
  }

  bool get _hasAnyChangesColumnThree {
    return formationRunChange.hasChanged(.formationMaxSpeedInKmh) ||
        formationRunChange.hasChanged(.formationLengthInCm) ||
        formationRunChange.hasChanged(.formationWeightInT) ||
        formationRunChange.hasChanged(.formationBrakedWeightInT) ||
        formationRunChange.hasChanged(.formationHoldingForceInHectoNewton);
  }
}
