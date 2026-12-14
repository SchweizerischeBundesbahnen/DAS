import 'dart:async';

import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/launcher/launcher.dart';
import 'package:app/pages/journey/journey_screen/journey_overview.dart';
import 'package:app/pages/journey/journey_screen/view_model/collapsible_rows_view_model.dart';
import 'package:app/pages/journey/journey_screen/view_model/personal_note_annotation.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/util/text_util.dart';
import 'package:app/widgets/accordion/accordion.dart';
import 'package:core_data/component.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:ru_indications/component.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class BasicTextAccordion extends StatelessWidget {
  static const Key showMoreTextKey = Key('basicTextAccordionShowMoreText');
  static const Key expandedContentKey = Key('basicTextAccordionExpandedContent');
  static const Key collapsedContentKey = Key('basicTextAccordionCollapsedContent');

  static const double _verticalMargin = SBBSpacing.xSmall;

  static TextStyle _textStyle(DASTextStyles textStyles) => textStyles.romanStyle.large;

  const BasicTextAccordion({
    required this.collapsedState,
    required this.data,
    this.leftPadding = 0,
    this.isLastElement = true,
    super.key,
  });

  final JourneyAnnotation data;
  final CollapsedState collapsedState;

  /// used to align content with information cell
  final double leftPadding;
  final bool isLastElement;

  @override
  Widget build(BuildContext context) {
    final isExpanded = collapsedState != .collapsed;
    final borderRadius = Radius.circular(isExpanded ? SBBSpacing.medium : SBBSpacing.xSmall);
    return Accordion(
      key: ObjectKey(data.hashCode),
      title: data.title(context),
      body: _body(context),
      isExpanded: isExpanded,
      toggleCallback: () =>
          context.read<CollapsibleRowsViewModel>().toggleRow(data, isContentExpandable: _hasTextOverflow(context)),
      icon: data.icon,
      margin: isLastElement ? .only(bottom: _verticalMargin) : .zero,
      additionalPadding: .only(left: leftPadding),
      backgroundColor: ThemeUtil.getColor(context, SBBColors.cloud, SBBColors.midnight),
      border: !isLastElement
          ? Border(bottom: BorderSide(color: ThemeUtil.getColor(context, SBBColors.platinum, SBBColors.iron)))
          : null,
      borderRadius: isLastElement ? .only(bottomLeft: borderRadius, bottomRight: borderRadius) : .all(Radius.zero),
    );
  }

  Widget _body(BuildContext context) {
    if (collapsedState == .expandedWithCollapsedContent && _hasTextOverflow(context)) {
      final textWithoutLineBreaks = TextUtil.replaceLineBreaks(data.text);
      return Row(
        children: [
          Expanded(child: _contentText(context, textWithoutLineBreaks, maxLines: 1)),
          _showMoreText(context),
        ],
      );
    }
    return _contentText(context, data.text);
  }

  Widget _showMoreText(BuildContext context) {
    return Text(
      key: showMoreTextKey,
      context.l10n.c_show_more,
      style: _textStyle(context.textStyles).copyWith(
        color: ThemeUtil.getColor(context, SBBColors.granite, SBBColors.graphite),
        decoration: .underline,
      ),
    );
  }

  bool _hasTextOverflow(BuildContext context) {
    final parsedText = TextUtil.replaceHtmlLineBreaks(data.text);
    return TextUtil.hasTextOverflow(
      parsedText,
      _accordionContentWidth(leftPadding: leftPadding),
      _textStyle(context.textStyles),
    );
  }

  Text _contentText(BuildContext context, String text, {int? maxLines}) {
    return Text.rich(
      key: maxLines == null ? expandedContentKey : collapsedContentKey,
      TextUtil.parseHtmlTextWithMarkdownLinks(
        text,
        _textStyle(context.textStyles),
        onLinkTap: (url) => _openLink(context, url),
      ),
      maxLines: maxLines,
      overflow: maxLines != null ? .ellipsis : null,
    );
  }

  Future<void> _openLink(BuildContext context, String url) async {
    final isOpened = await DI.get<Launcher>().launch(url);
    if (!isOpened && context.mounted) {
      SBBToast.of(context).show(titleText: context.l10n.c_something_went_wrong);
    }
  }

  static double calculateHeight(
    JourneyAnnotation data, {
    required CollapsedState collapsedState,
    required double leftPadding,
    required DASTextStyles textStyles,
    bool isLastElement = true,
  }) {
    final margin = isLastElement ? _verticalMargin : 0.0;
    if (collapsedState == .collapsed) {
      return Accordion.collapsedHeight(textStyles) + margin;
    }

    final content = Text.rich(TextUtil.parseHtmlTextWithMarkdownLinks(data.text, _textStyle(textStyles)));
    final maxLines = collapsedState == .expandedWithCollapsedContent ? 1 : null;
    final tp = TextPainter(text: content.textSpan, textDirection: .ltr, maxLines: maxLines)
      ..layout(maxWidth: _accordionContentWidth(leftPadding: leftPadding));
    return Accordion.expandedHeight(textStyles) + tp.height + margin;
  }

  static double _accordionContentWidth({required double leftPadding}) =>
      Accordion.contentWidth(margin: JourneyOverview.horizontalPadding, additionalPadding: leftPadding);
}

extension JourneyAnnotationIndicationX on JourneyAnnotation {
  String title(BuildContext context) => switch (this) {
    final RuIndication indication => indication.title,
    PersonalNoteAnnotation() => context.l10n.w_personal_note_annotation_title,
    OperationalIndication() => context.l10n.c_indication,
    _ => context.l10n.c_unknown,
  };

  String get text => switch (this) {
    final RuIndication indication => indication.text,
    final OperationalIndication indication => indication.combinedText,
    final PersonalNoteAnnotation note => note.text,
    _ => '',
  };

  IconData get icon => switch (this) {
    PersonalNoteAnnotation() => SBBIcons.paper_clip_small,
    _ => SBBIcons.list_small,
  };
}
