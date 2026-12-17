import 'package:app/pages/journey/journey_screen/widgets/communication_network_icon.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/cell_row_builder.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/table/das_table_cell.dart';
import 'package:app/widgets/table/das_table_cell_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class CommunicationNetworkChangeRow extends CellRowBuilder<CommunicationNetworkChange> {
  CommunicationNetworkChangeRow({
    required super.metadata,
    required super.data,
    required super.rowIndex,
    required super.journeyPosition,
    required super.chevronPosition,
    required BuildContext context,
    super.config,
  }) : super(style: DASTableCellStyle(backgroundColor: ThemeUtil.getColor(context, SBBColors.milk, SBBColors.black)));

  @override
  DASTableCell kilometreCell(BuildContext context) {
    if (data.kilometre.isEmpty) {
      return DASTableCell.empty();
    } else {
      return DASTableCell(
        padding: const .all(8.0),
        alignment: .centerLeft,
        clipBehavior: .none,
        // Scales down (e.g. for FontSize.big) if the kilometre would overflow the fixed cell width.
        child: FittedBox(
          fit: .scaleDown,
          alignment: .centerLeft,
          child: Text(
            data.kilometre[0].toStringAsFixed(1),
            maxLines: 1,
            softWrap: false,
          ),
        ),
      );
    }
  }

  @override
  DASTableCell informationCell(BuildContext context) {
    final networkType = data.communicationNetworkType;
    return DASTableCell(
      alignment: .centerLeft,
      child: Row(
        children: [
          Flexible(
            child: Text(
              'GSM',
              style: context.textStyles.romanStyle.large,
              maxLines: 1,
              softWrap: false,
              overflow: .ellipsis,
            ),
          ),
          const SizedBox(width: SBBSpacing.xSmall),
          CommunicationNetworkIcon(networkType: networkType),
        ],
      ),
    );
  }
}
