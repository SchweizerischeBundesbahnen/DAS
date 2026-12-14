import 'package:app/i18n/src/build_context_x.dart';
import 'package:material_ui/material_ui.dart';

/// User selectable font size of the app.
///
/// [big] uses the next bigger text size of the SBB design system for every text style.
enum FontSize { normal, big }

extension FontSizeX on FontSize {
  String localizedName(BuildContext context) => switch (this) {
    .normal => context.l10n.c_font_size_normal,
    .big => context.l10n.c_font_size_big,
  };
}
