import 'package:app/i18n/i18n.dart';
import 'package:app/sound/sound.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/widgets/assets.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

Future<void> showWarnFunctionModalSheet(
  BuildContext context, {
  required VoidCallback onManeuverButtonPressed,
}) async {
  await showSBBBottomSheet(
    context: context,
    style: const SBBBottomSheetStyle(
      backgroundColor: SBBColors.charcoal,
      constraints: BoxConstraints(maxWidth: double.infinity),
    ),
    showCloseButton: false,
    body: WarnFunctionModalSheet(onManeuverButtonPressed: onManeuverButtonPressed),
  );

  Sound.stop();
}

class WarnFunctionModalSheet extends StatelessWidget {
  static const warnappModalSheetKey = Key('warnappModalSheet');

  const WarnFunctionModalSheet({
    required this.onManeuverButtonPressed,
    super.key,
  });

  final VoidCallback onManeuverButtonPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      key: warnappModalSheetKey,
      padding: const .fromLTRB(SBBSpacing.medium, 64.0, SBBSpacing.medium, SBBSpacing.xLarge),
      child: Column(
        mainAxisSize: .min,
        spacing: SBBSpacing.xLarge,
        children: [
          SvgPicture.asset(AppAssets.imageTypeNSignalStop),
          Container(
            padding: .all(SBBSpacing.xSmall),
            color: SBBColors.red125,
            width: double.infinity,
            child: Text(
              context.l10n.w_modal_sheet_warn_function_stop_message,
              textAlign: TextAlign.center,
              style: context.textStyles.boldStyle.xxLarge.copyWith(color: SBBColors.white),
            ),
          ),
          Row(
            spacing: SBBSpacing.xSmall,
            children: [
              Expanded(
                child: SBBSecondaryButton(
                  labelText: context.l10n.w_modal_sheet_warn_function_manoeuvre_button,
                  onPressed: () {
                    onManeuverButtonPressed();
                    Navigator.of(context).pop();
                  },
                ),
              ),
              Expanded(
                child: SBBSecondaryButton(
                  labelText: context.l10n.w_modal_sheet_warn_function_confirm_button,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
