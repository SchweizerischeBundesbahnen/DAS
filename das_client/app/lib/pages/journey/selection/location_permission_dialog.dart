import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/pages/journey/view_model/warnapp_location_permission_view_model.dart';
import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class LocationPermissionDialog extends StatelessWidget {
  static const double _maxWidth = 500;
  static const Key settingsButtonKey = Key('locationPermissionDialogSettingsButton');
  static const Key cancelButtonKey = Key('locationPermissionDialogCancelButton');

  const LocationPermissionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SBBPopup(
      style: const SBBPopupStyle(
        alignment: .topLeft,
        constraints: BoxConstraints(maxWidth: _maxWidth),
      ),
      titleText: context.l10n.w_location_permission_dialog_title,
      showCloseButton: true,
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SBBMessage(
            titleText: context.l10n.w_location_permission_dialog_body_title,
            subtitleText: context.l10n.w_location_permission_dialog_body_subTitle,
            illustration: SBBIllustration.display(),
          ),
          const SizedBox(height: SBBSpacing.large),
          SBBSecondaryButton(
            key: LocationPermissionDialog.cancelButtonKey,
            labelText: context.l10n.w_location_permission_dialog_button_cancel,
            onPressed: () => context.router.pop<bool>(false),
          ),
          const SizedBox(height: SBBSpacing.xSmall),
          SBBPrimaryButton(
            key: LocationPermissionDialog.settingsButtonKey,
            labelText: context.l10n.w_location_permission_dialog_button_settings,
            onPressed: () async {
              await DI.get<WarnappLocationPermissionViewModel>().openAppSettings();
            },
          ),
        ],
      ),
    );
  }
}

Future<bool> showLocationPermissionDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => const LocationPermissionDialog(),
  );
  return result ?? false;
}
