import 'package:app/theme/das_text_styles.dart';
import 'package:app/util/device_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

typedef AccordionToggleCallback = void Function();

/// The Accordion - heavily inspired be the material expansion panel list.
/// Use according to documentation.
///
/// See also:
///
/// * [ExpansionPanelList], which this widget is based on.
class Accordion extends StatelessWidget {
  static const Key collapsedKey = Key('accordionCollapsed');
  static const Key expandedKey = Key('accordionExpanded');

  /// Height of a collapsed accordion with the header text style of [textStyles].
  static double collapsedHeight(DASTextStyles textStyles) =>
      _headerLineHeight(textStyles) + 2 * _collapsedVerticalPadding;

  /// Height of an expanded accordion without its body with the header text style of [textStyles].
  static double expandedHeight(DASTextStyles textStyles) =>
      _headerLineHeight(textStyles) + 2 * _expandedVerticalPadding + _headerContentSpacing;

  /// padding added on right and left of content to align with header title
  static const double contentPadding = _contentRowSpacing + _contentIconSize;

  /// Returns width of accordion content in logical pixels (dp).
  static double contentWidth({double? margin, double? additionalPadding, bool hasContentIcon = true}) {
    final iconsPadding = contentPadding * (hasContentIcon ? 2 : 1);
    final otherSpacing = (margin ?? 0) + (additionalPadding ?? 0);
    return DeviceScreen.width - 2 * _horizontalPadding - iconsPadding - otherSpacing;
  }

  static TextStyle _headerTextStyle(DASTextStyles textStyles) => textStyles.boldStyle.large;

  static double _headerLineHeight(DASTextStyles textStyles) {
    final style = _headerTextStyle(textStyles);
    return style.fontSize! * style.height!;
  }

  static const double _contentRowSpacing = SBBSpacing.xSmall;
  static const double _contentIconSize = 20.0;
  static const double _chevronIconSize = 24.0;
  static const double _horizontalPadding = SBBSpacing.xSmall;
  static const double _expandedVerticalPadding = SBBSpacing.medium;
  static const double _collapsedVerticalPadding = SBBSpacing.xxSmall;
  static const double _headerContentSpacing = SBBSpacing.xSmall;

  const Accordion({
    required this.title,
    required this.body,
    required this.isExpanded,
    required this.toggleCallback,
    super.key,
    this.backgroundColor,
    this.icon,
    this.margin,
    this.borderRadius,
    this.additionalPadding,
    this.border,
  });

  final String title;
  final Widget body;
  final bool isExpanded;
  final AccordionToggleCallback toggleCallback;
  final Color? backgroundColor;
  final IconData? icon;
  final EdgeInsetsGeometry? additionalPadding;
  final EdgeInsetsGeometry? margin;
  final BorderRadiusGeometry? borderRadius;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: isExpanded ? expandedKey : collapsedKey,
      padding: margin ?? .zero,
      child: _accordion(context),
    );
  }

  Widget _accordion(BuildContext context) {
    final colorScheme = Theme.of(context).sbbBaseStyle.colorScheme;
    return InkWell(
      onTap: () => toggleCallback(),
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? colorScheme.backgroundContent,
          borderRadius:
              borderRadius ??
              BorderRadius.all(
                Radius.circular(isExpanded ? SBBSpacing.medium : SBBSpacing.xSmall),
              ),
          border: border,
        ),
        padding: .symmetric(
          vertical: isExpanded ? _expandedVerticalPadding : _collapsedVerticalPadding,
          horizontal: _horizontalPadding,
        ).add(additionalPadding ?? EdgeInsets.zero),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            _header(context),
            isExpanded
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: contentPadding,
                    ).copyWith(top: _headerContentSpacing),
                    child: body,
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      spacing: _contentRowSpacing,
      children: [
        if (icon != null) Icon(icon, size: _contentIconSize),
        Expanded(
          child: Text(
            title,
            style: _headerTextStyle(context.textStyles),
            maxLines: 1,
            overflow: .ellipsis,
          ),
        ),
        Icon(
          isExpanded ? SBBIcons.chevron_small_down_small : SBBIcons.chevron_small_right_small,
          size: _chevronIconSize,
        ),
      ],
    );
  }
}
