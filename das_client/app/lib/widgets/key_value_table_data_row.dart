import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/das_badge_overlay.dart';
import 'package:app/widgets/das_circle_badge.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class KeyValueTableDataRow extends StatelessWidget {
  const KeyValueTableDataRow(
    this.label,
    this.value, {
    super.key,
    this.hasChange = false,
    this.labelStyle,
    this.valueStyle,
    this.showChangeIndicator = true,
  }) : _isTitle = false;

  const KeyValueTableDataRow.title(this.label, {super.key, this.hasChange = false})
    : value = null,
      labelStyle = null,
      valueStyle = null,
      showChangeIndicator = true,
      _isTitle = true;

  const KeyValueTableDataRow.empty({Key? key}) : this('', null, key: key);

  final String label;
  final String? value;
  final bool hasChange;
  final TextStyle? labelStyle;
  final TextStyle? valueStyle;
  final bool showChangeIndicator;
  final bool _isTitle;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Row(
        children: [
          _wrappedLabel(context),
          SizedBox(width: SBBSpacing.xSmall),
          Container(
            constraints: BoxConstraints(minWidth: 40),
            child: Padding(
              padding: showChangeIndicator ? const EdgeInsets.only(right: SBBSpacing.small) : EdgeInsets.zero,
              child: Align(
                alignment: Alignment.centerRight,
                child: _valueText(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _wrappedLabel(BuildContext context) {
    final labelText = Text(
      label,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: labelStyle ?? (_isTitle ? context.textStyles.boldStyle.medium : context.textStyles.romanStyle.medium),
    );

    return hasChange && showChangeIndicator && value == null
        ? DASBadgeOverlay(
            badgeOffset: Offset(0, -SBBSpacing.small),
            badge: DASCircleBadge(color: ThemeUtil.getDASOperationalChangeColor(context)),
            child: labelText,
          )
        : Expanded(child: labelText);
  }

  Widget _valueText(BuildContext context) {
    final text = Text(
      maxLines: 2,
      value ?? '',
      overflow: TextOverflow.ellipsis,
      style:
          valueStyle ??
          (hasChange && showChangeIndicator
              ? context.textStyles.boldStyle.medium
              : context.textStyles.romanStyle.medium),
    );

    return DASBadgeOverlay(
      badgeVisible: hasChange && showChangeIndicator && value != null,
      badgeOffset: Offset(0, -SBBSpacing.small),
      badge: DASCircleBadge(color: ThemeUtil.getDASOperationalChangeColor(context)),
      child: text,
    );
  }
}
