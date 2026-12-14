import 'package:app/theme/das_text_styles.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

void main() {
  group('normal font size', () {
    const styles = DASTextStyles(fontSize: .normal);

    test('fontSize_whenNormal_thenUsesSameSBBSize', () {
      // GIVEN / WHEN / THEN
      expect(styles.lightStyle.xxSmall.fontSize, 10.0);
      expect(styles.lightStyle.xSmall.fontSize, 12.0);
      expect(styles.lightStyle.small.fontSize, 14.0);
      expect(styles.lightStyle.medium.fontSize, 16.0);
      expect(styles.lightStyle.large.fontSize, 18.0);
      expect(styles.lightStyle.xLarge.fontSize, 24.0);
      expect(styles.lightStyle.xxLarge.fontSize, 30.0);
    });

    test('textStyle_whenNormal_thenEqualsSBBTextStyle', () {
      // GIVEN / WHEN / THEN
      expect(styles.romanStyle.large, sbbTextStyle.romanStyle.large);
      expect(styles.boldStyle.small, SBBTextStyles.smallBold);
      expect(styles.lightStyle.medium, SBBTextStyles.mediumLight);
    });
  });

  group('big font size', () {
    const styles = DASTextStyles(fontSize: .big);

    test('fontSize_whenBig_thenUsesNextBiggerSBBSize', () {
      // GIVEN / WHEN / THEN
      expect(styles.lightStyle.xxSmall.fontSize, 12.0);
      expect(styles.lightStyle.xSmall.fontSize, 14.0);
      expect(styles.lightStyle.small.fontSize, 16.0);
      expect(styles.lightStyle.medium.fontSize, 18.0);
      expect(styles.lightStyle.large.fontSize, 24.0);
      expect(styles.lightStyle.xLarge.fontSize, 30.0);
    });

    test('xxLarge_whenBig_thenStaysAtLargestSBBSize', () {
      // GIVEN / WHEN / THEN
      expect(styles.boldStyle.xxLarge, SBBTextStyles.xxLargeBold);
    });

    test('height_whenBig_thenUsesLineHeightOfNextBiggerSBBSize', () {
      // GIVEN / WHEN
      final medium = styles.boldStyle.medium;
      final large = styles.boldStyle.large;

      // THEN
      expect(medium.fontSize! * medium.height!, closeTo(24.0, 0.001));
      expect(large.fontSize! * large.height!, closeTo(32.0, 0.001));
    });

    test('textStyle_whenBig_thenEqualsNextBiggerSBBTextStyle', () {
      // GIVEN / WHEN / THEN
      expect(styles.lightStyle.small, SBBTextStyles.mediumLight);
      expect(styles.boldStyle.large, SBBTextStyles.xLargeBold);
      expect(styles.romanStyle.medium, sbbTextStyle.romanStyle.large);
    });
  });
}
