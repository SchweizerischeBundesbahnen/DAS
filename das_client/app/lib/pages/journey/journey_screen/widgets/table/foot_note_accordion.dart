import 'package:app/pages/journey/journey_screen/journey_overview.dart';
import 'package:app/pages/journey/journey_screen/view_model/collapsible_rows_view_model.dart';
import 'package:app/theme/das_colors.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/util/text_util.dart';
import 'package:app/widgets/accordion/accordion.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class FootNoteAccordion extends StatelessWidget {
  static const double _verticalMargin = SBBSpacing.xSmall;

  const FootNoteAccordion({
    required this.data,
    required this.title,
    required this.addTopMargin,
    required this.isExpanded,
    this.highlightBorder = false,
    this.leftPadding = 0,
    super.key,
  });

  final BaseFootNote data;
  final String title;
  final bool addTopMargin;
  final bool isExpanded;
  final bool highlightBorder;

  /// used to align content with information cell
  final double leftPadding;

  @override
  Widget build(BuildContext context) {
    final borderRadius = Radius.circular(isExpanded ? SBBSpacing.medium : SBBSpacing.xSmall);

    return Accordion(
      key: ObjectKey(data.hashCode),
      title: title,
      body: contentText(data, context.textStyles),
      isExpanded: isExpanded,
      toggleCallback: () => context.read<CollapsibleRowsViewModel>().toggleRow(data),
      icon: SBBIcons.form_small,
      additionalPadding: .only(left: leftPadding),
      margin: .only(
        bottom: _verticalMargin,
        top: addTopMargin ? _verticalMargin : 0.0,
      ),
      backgroundColor: ThemeUtil.getColor(context, SBBColors.white, SBBColors.charcoal),
      border: highlightBorder ? Border.all(color: DASColors.simFootNoteBorder, width: 2.0) : null,
      borderRadius: !addTopMargin ? BorderRadius.only(bottomLeft: borderRadius, bottomRight: borderRadius) : null,
    );
  }

  Text contentText(BaseFootNote data, DASTextStyles textStyles) => _contentText(data, textStyles);

  static Text _contentText(BaseFootNote data, DASTextStyles textStyles) {
    return Text.rich(TextUtil.parseHtmlTextWithMarkdownLinks(data.footNote.text, textStyles.romanStyle.large));
  }

  static double calculateHeight({
    required BaseFootNote data,
    required bool isExpanded,
    required bool addTopMargin,
    required double leftPadding,
    required DASTextStyles textStyles,
  }) {
    final margin = _verticalMargin * (addTopMargin ? 2 : 1);
    if (!isExpanded) {
      return Accordion.collapsedHeight(textStyles) + margin;
    }

    final content = _contentText(data, textStyles);
    final tp = TextPainter(text: content.textSpan, textDirection: TextDirection.ltr)
      ..layout(maxWidth: _accordionContentWidth(leftPadding: leftPadding));
    return Accordion.expandedHeight(textStyles) + tp.height + margin;
  }

  static double _accordionContentWidth({required double leftPadding}) =>
      Accordion.contentWidth(margin: JourneyOverview.horizontalPadding, additionalPadding: leftPadding);
}
