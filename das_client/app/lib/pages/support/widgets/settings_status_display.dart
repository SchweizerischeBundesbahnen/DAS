import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/provider/local_key_value_store.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/util/format.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class SettingsStatusDisplay extends StatelessWidget {
  static const _iconSize = 20.0;

  const SettingsStatusDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final localStore = DI.get<LocalKeyValueStore>();

    return StreamBuilder(
      stream: localStore.model,
      builder: (context, snapshot) {
        final isRequestSuccessful = localStore.lastSettingsRequestSuccessful;
        final lastSuccessTimestamp = localStore.lastSuccessfulSettingsTimestamp;

        return Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          spacing: SBBSpacing.xSmall,
          children: [
            SBBListHeader(
              context.l10n.w_settings_status_title,
              style: SBBListHeaderStyle(padding: .only(left: SBBSpacing.medium)),
            ),
            SBBContentBox(
              padding: const .all(SBBSpacing.medium),
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .start,
                spacing: SBBSpacing.xSmall,
                children: [
                  _labelValueItem(
                    context,
                    context.l10n.w_settings_status_last_request_successful,
                    isRequestSuccessful
                        ? const Icon(Icons.check_circle, color: SBBColors.green, size: _iconSize)
                        : const Icon(Icons.cancel, color: SBBColors.red, size: _iconSize),
                  ),
                  _labelValueItem(
                    context,
                    context.l10n.w_settings_status_last_successful_timestamp,
                    Text(Format.datetime(lastSuccessTimestamp, '-'), style: context.textStyles.lightStyle.small),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _labelValueItem(BuildContext context, String label, Widget valueWidget) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(label, style: context.textStyles.lightStyle.small),
        valueWidget,
      ],
    );
  }
}
