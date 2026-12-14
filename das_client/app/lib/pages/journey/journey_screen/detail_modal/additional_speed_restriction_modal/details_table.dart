import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class DetailsTable extends StatelessWidget {
  static const Key detailsTableKey = Key('detailsTable');

  const DetailsTable({required this.data, super.key});

  final Map<String, String?> data;

  @override
  Widget build(BuildContext context) {
    final maxTitleWidth = _calculateMaxTextWidth(data.keys, context.textStyles.boldStyle.medium);
    return Container(
      key: detailsTableKey,
      padding: .symmetric(horizontal: SBBSpacing.medium),
      decoration: BoxDecoration(
        color: ThemeUtil.getColor(context, SBBColors.milk, SBBColors.black),
        borderRadius: BorderRadius.circular(SBBSpacing.xSmall),
      ),
      child: Column(
        mainAxisSize: .min,
        children: data.entries
            .mapIndexed(
              (index, row) =>
                  _tableRow(context, row.key, row.value, maxTitleWidth, isLastItem: index == data.length - 1),
            )
            .toList(),
      ),
    );
  }

  Widget _tableRow(
    BuildContext context,
    String title,
    String? data,
    double maxTitleWidth, {
    bool isLastItem = false,
  }) {
    final borderColor = ThemeUtil.getColor(context, SBBColors.cloud, SBBColors.granite);
    final borderSide = BorderSide(color: borderColor);
    final bottomBorder = isLastItem ? BorderSide.none : borderSide;
    final cellPadding = SBBSpacing.xSmall;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: .stretch,
        children: [
          Container(
            width: maxTitleWidth + cellPadding * 2,
            padding: .all(cellPadding),
            decoration: BoxDecoration(
              border: Border(bottom: bottomBorder),
            ),
            child: Text(
              title,
              maxLines: 1,
              style: context.textStyles.boldStyle.medium,
            ),
          ),
          Expanded(
            child: Container(
              padding: .all(SBBSpacing.xSmall),
              decoration: BoxDecoration(
                border: Border(bottom: bottomBorder, left: borderSide),
              ),
              child: Text(data ?? '-', style: context.textStyles.romanStyle.medium),
            ),
          ),
        ],
      ),
    );
  }

  static double _calculateMaxTextWidth(Iterable<String> texts, TextStyle style) {
    double maxWidth = 0.0;
    for (final text in texts) {
      final textSpan = TextSpan(text: text, style: style);
      final textPainter = TextPainter(text: textSpan, maxLines: 1, textDirection: TextDirection.ltr);
      textPainter.layout();
      maxWidth = maxWidth < textPainter.width ? textPainter.width : maxWidth;
    }
    return maxWidth;
  }
}
