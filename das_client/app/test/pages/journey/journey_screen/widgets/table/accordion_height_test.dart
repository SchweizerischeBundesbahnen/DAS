import 'package:app/pages/journey/journey_screen/view_model/collapsible_rows_view_model.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/basic_text_accordion.dart';
import 'package:app/pages/journey/journey_screen/widgets/table/foot_note_accordion.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sfera/component.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const normal = DASTextStyles(fontSize: .normal);
  const big = DASTextStyles(fontSize: .big);

  // header line height + 2 * collapsed vertical padding (4) + bottom margin (8)
  const normalCollapsedHeight = 24.0 + 8.0 + 8.0;
  const bigCollapsedHeight = 32.0 + 8.0 + 8.0;

  // header line height + 2 * expanded vertical padding (16) + header content spacing (8) + bottom margin (8)
  const normalExpandedHeightWithoutContent = 24.0 + 32.0 + 8.0 + 8.0;
  const bigExpandedHeightWithoutContent = 32.0 + 32.0 + 8.0 + 8.0;

  final indication = OperationalIndication(order: 0, texts: ['Short text']);
  final footNote = OpFootNote(order: 0, footNote: FootNote(text: 'Short text'));

  group('BasicTextAccordion', () {
    test('calculateHeight_whenCollapsedAndNormal_thenUsesNormalHeaderLineHeight', () {
      // WHEN
      final height = BasicTextAccordion.calculateHeight(
        indication,
        collapsedState: .collapsed,
        leftPadding: 0,
        textStyles: normal,
      );

      // THEN
      expect(height, normalCollapsedHeight);
    });

    test('calculateHeight_whenCollapsedAndBig_thenUsesBigHeaderLineHeight', () {
      // WHEN
      final height = BasicTextAccordion.calculateHeight(
        indication,
        collapsedState: .collapsed,
        leftPadding: 0,
        textStyles: big,
      );

      // THEN
      expect(height, bigCollapsedHeight);
    });

    test('calculateHeight_whenExpandedSingleLineAndNormal_thenAddsNormalContentLineHeight', () {
      // WHEN
      final height = BasicTextAccordion.calculateHeight(
        indication,
        collapsedState: CollapsedState.expanded,
        leftPadding: 0,
        textStyles: normal,
      );

      // THEN
      expect(height, closeTo(normalExpandedHeightWithoutContent + 24.0, 0.01));
    });

    test('calculateHeight_whenExpandedSingleLineAndBig_thenAddsBigContentLineHeight', () {
      // WHEN
      final height = BasicTextAccordion.calculateHeight(
        indication,
        collapsedState: CollapsedState.expanded,
        leftPadding: 0,
        textStyles: big,
      );

      // THEN
      expect(height, closeTo(bigExpandedHeightWithoutContent + 32.0, 0.01));
    });
  });

  group('FootNoteAccordion', () {
    test('calculateHeight_whenCollapsedAndNormal_thenUsesNormalHeaderLineHeight', () {
      // WHEN
      final height = FootNoteAccordion.calculateHeight(
        data: footNote,
        isExpanded: false,
        addTopMargin: false,
        leftPadding: 0,
        textStyles: normal,
      );

      // THEN
      expect(height, normalCollapsedHeight);
    });

    test('calculateHeight_whenCollapsedAndBig_thenUsesBigHeaderLineHeight', () {
      // WHEN
      final height = FootNoteAccordion.calculateHeight(
        data: footNote,
        isExpanded: false,
        addTopMargin: false,
        leftPadding: 0,
        textStyles: big,
      );

      // THEN
      expect(height, bigCollapsedHeight);
    });

    test('calculateHeight_whenExpandedSingleLineAndNormal_thenAddsNormalContentLineHeight', () {
      // WHEN
      final height = FootNoteAccordion.calculateHeight(
        data: footNote,
        isExpanded: true,
        addTopMargin: false,
        leftPadding: 0,
        textStyles: normal,
      );

      // THEN
      expect(height, closeTo(normalExpandedHeightWithoutContent + 24.0, 0.01));
    });

    test('calculateHeight_whenExpandedSingleLineAndBig_thenAddsBigContentLineHeight', () {
      // WHEN
      final height = FootNoteAccordion.calculateHeight(
        data: footNote,
        isExpanded: true,
        addTopMargin: false,
        leftPadding: 0,
        textStyles: big,
      );

      // THEN
      expect(height, closeTo(bigExpandedHeightWithoutContent + 32.0, 0.01));
    });
  });
}
