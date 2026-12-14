import 'package:app/i18n/i18n.dart';
import 'package:app/model/font_size.dart';
import 'package:app/pages/settings/settings_page.dart';
import 'package:app/pages/settings/view_model/model/user_settings_model.dart';
import 'package:app/pages/settings/view_model/user_settings_view_model.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class FontSizeSetting extends StatelessWidget {
  const FontSizeSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<UserSettingsViewModel>();
    return StreamBuilder<UserSettingsModel>(
      stream: viewModel.model,
      initialData: viewModel.modelValue,
      builder: (context, snapshot) {
        final settings = snapshot.data ?? const UserSettingsModel();
        return Column(
          mainAxisSize: .min,
          spacing: SBBSpacing.xxSmall,
          crossAxisAlignment: .start,
          children: [
            SBBListHeader(
              context.l10n.p_settings_page_font_size_title,
              style: SBBListHeaderStyle(padding: .only(left: SBBSpacing.medium)),
            ),
            SBBContentBox(
              child: Padding(
                padding: const .all(SBBSpacing.xSmall),
                child: SBBSegmentedButton<FontSize>(
                  key: SettingsPage.fontSizeSegmentedButtonKey,
                  semanticIsTabBar: false,
                  segments: FontSize.values
                      .map(
                        (it) => SBBButtonSegment<FontSize>(
                          key: SettingsPage.fontSizeSegmentKey(it),
                          value: it,
                          labelText: it.localizedName(context),
                        ),
                      )
                      .toList(),
                  selected: settings.fontSize,
                  onSelectionChanged: viewModel.updateFontSize,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
