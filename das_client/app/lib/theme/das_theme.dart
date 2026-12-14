import 'package:app/model/font_size.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

/// Creates the [ThemeData] of the app for the user selected [FontSize].
///
/// The SBB components receive a [SBBTextTheme] resolved for the [FontSize] and the app widgets
/// can access the matching [DASTextStyles] with `context.textStyles`.
class DASTheme {
  const DASTheme._();

  static const SBBThemeContext _themeContext = .safety;

  static ThemeData light({FontSize fontSize = .normal}) => _create(brightness: .light, fontSize: fontSize);

  static ThemeData dark({FontSize fontSize = .normal}) => _create(brightness: .dark, fontSize: fontSize);

  static ThemeData _create({required Brightness brightness, required FontSize fontSize}) {
    final styles = DASTextStyles(fontSize: fontSize);
    final defaultBaseStyle = SBBBaseStyle.$default(brightness: brightness, themeContext: _themeContext);
    final baseStyle = defaultBaseStyle.copyWith(
      textTheme: styles.sbbTextTheme(textColor: defaultBaseStyle.colorScheme.textPrimary),
    );

    final theme = SBBTheme.createTheme(
      brightness: brightness,
      themeContext: _themeContext,
      baseStyle: baseStyle as SBBBaseStyle,
    );
    return theme.copyWith(
      extensions: [
        ...theme.extensions.values,
        DASTextTheme(styles: styles),
      ],
    );
  }
}
