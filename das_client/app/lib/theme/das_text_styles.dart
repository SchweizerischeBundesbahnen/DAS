import 'package:app/model/font_size.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

/// Text styles of the app, resolved for the user selected [FontSize].
///
/// Mirrors the SBB extension chain (`sbbTextStyle.romanStyle.large`) so it can be used the same way:
///
/// ```dart
/// Text('Hello', style: context.textStyles.romanStyle.large);
/// ```
///
/// With [FontSize.big] every size uses the next bigger SBB text size (font size and line height).
/// The biggest SBB size [DASTextStyleFamily.xxLarge] stays the same.
///
/// Always use these styles instead of [sbbTextStyle] or [SBBTextStyles] directly.
@immutable
class DASTextStyles {
  const DASTextStyles({this.fontSize = .normal});

  static const DASTextStyles normal = DASTextStyles();

  final FontSize fontSize;

  DASTextStyleFamily get lightStyle => DASTextStyleFamily._(SBBFontFamily.sbbFontLight, fontSize);

  DASTextStyleFamily get romanStyle => DASTextStyleFamily._(SBBFontFamily.sbbFontRoman, fontSize);

  DASTextStyleFamily get boldStyle => DASTextStyleFamily._(SBBFontFamily.sbbFontBold, fontSize);

  /// The SBB text theme with all styles resolved for [fontSize] and colored with [textColor].
  SBBTextTheme sbbTextTheme({required Color? textColor}) {
    TextStyle colored(TextStyle style) => style.copyWith(color: textColor);
    return SBBTextTheme(
      xxSmallLight: colored(lightStyle.xxSmall),
      xxSmallBold: colored(boldStyle.xxSmall),
      xSmallLight: colored(lightStyle.xSmall),
      xSmallBold: colored(boldStyle.xSmall),
      smallLight: colored(lightStyle.small),
      smallBold: colored(boldStyle.small),
      mediumLight: colored(lightStyle.medium),
      mediumBold: colored(boldStyle.medium),
      largeLight: colored(lightStyle.large),
      largeBold: colored(boldStyle.large),
      xLargeLight: colored(lightStyle.xLarge),
      xLargeBold: colored(boldStyle.xLarge),
      xxLargeLight: colored(lightStyle.xxLarge),
      xxLargeBold: colored(boldStyle.xxLarge),
    );
  }

  @override
  bool operator ==(Object other) => identical(this, other) || other is DASTextStyles && other.fontSize == fontSize;

  @override
  int get hashCode => fontSize.hashCode;
}

/// The text styles of one SBB font family in all SBB sizes. See [DASTextStyles].
class DASTextStyleFamily {
  const DASTextStyleFamily._(this._fontFamily, this._fontSize);

  final String _fontFamily;
  final FontSize _fontSize;

  TextStyle get xxSmall => _resolve(.xxSmall);

  TextStyle get xSmall => _resolve(.xSmall);

  TextStyle get small => _resolve(.small);

  TextStyle get medium => _resolve(.medium);

  TextStyle get large => _resolve(.large);

  TextStyle get xLarge => _resolve(.xLarge);

  TextStyle get xxLarge => _resolve(.xxLarge);

  TextStyle _resolve(_SBBTextSize size) {
    final resolvedSize = switch (_fontSize) {
      .normal => size,
      .big => size.next,
    };
    return sbbTextStyle.copyWith(
      fontFamily: _fontFamily,
      fontSize: resolvedSize.fontSize,
      height: resolvedSize.height,
    );
  }
}

enum _SBBTextSize {
  xxSmall(SBBTextStyles.xxSmallFontSize, SBBTextStyles.xxSmallFontHeight),
  xSmall(SBBTextStyles.xSmallFontSize, SBBTextStyles.xSmallFontHeight),
  small(SBBTextStyles.smallFontSize, SBBTextStyles.smallFontHeight),
  medium(SBBTextStyles.mediumFontSize, SBBTextStyles.mediumFontHeight),
  large(SBBTextStyles.largeFontSize, SBBTextStyles.largeFontHeight),
  xLarge(SBBTextStyles.xLargeFontSize, SBBTextStyles.xLargeFontHeight),
  xxLarge(SBBTextStyles.xxLargeFontSize, SBBTextStyles.xxLargeFontHeight);

  _SBBTextSize(this.fontSize, this.height);

  final double fontSize;
  final double height;

  _SBBTextSize get next => index < _SBBTextSize.values.length - 1 ? _SBBTextSize.values[index + 1] : this;
}

/// Provides the [DASTextStyles] of the current [FontSize] in the [ThemeData].
class DASTextTheme extends ThemeExtension<DASTextTheme> {
  const DASTextTheme({this.styles = DASTextStyles.normal});

  final DASTextStyles styles;

  @override
  DASTextTheme copyWith({DASTextStyles? styles}) => DASTextTheme(styles: styles ?? this.styles);

  @override
  DASTextTheme lerp(covariant DASTextTheme? other, double t) => t < 0.5 || other == null ? this : other;

  @override
  bool operator ==(Object other) => identical(this, other) || other is DASTextTheme && other.styles == styles;

  @override
  int get hashCode => styles.hashCode;
}

extension DASTextStylesBuildContextX on BuildContext {
  /// The [DASTextStyles] of the current theme. Falls back to [DASTextStyles.normal] if no [DASTextTheme] is set.
  DASTextStyles get textStyles => Theme.of(this).extension<DASTextTheme>()?.styles ?? DASTextStyles.normal;
}
