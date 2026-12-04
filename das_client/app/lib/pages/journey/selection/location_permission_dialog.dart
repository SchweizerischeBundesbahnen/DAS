import 'dart:async';

import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/util/app_lifecycle_view_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class LocationPermissionDialog extends StatefulWidget {
  static const double _maxWidth = 500;
  static const Key settingsButtonKey = Key('locationPermissionDialogSettingsButton');
  static const Key cancelButtonKey = Key('locationPermissionDialogCancelButton');

  const LocationPermissionDialog({super.key});

  @override
  State<LocationPermissionDialog> createState() => _LocationPermissionDialogState();
}

class _LocationPermissionDialogState extends State<LocationPermissionDialog> {
  StreamSubscription<void>? _onResumedSubscription;

  GeolocatorPlatform get _platform => DI.get<GeolocatorPlatform>();
  AppLifecycleViewModel get _lifecycleVM => DI.get<AppLifecycleViewModel>();

  @override
  void initState() {
    super.initState();
    _onResumedSubscription = _lifecycleVM.onResumed.listen((_) => _checkPermissionAndCloseIfGranted());
  }

  @override
  void dispose() {
    _onResumedSubscription?.cancel();
    super.dispose();
  }

  Future<void> _checkPermissionAndCloseIfGranted() async {
    final permission = await _platform.checkPermission();
    if ((permission == LocationPermission.whileInUse || permission == LocationPermission.always) && mounted) {
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SBBPopup(
      style: SBBPopupStyle(
        alignment: .topLeft,
        constraints: const BoxConstraints(maxWidth: LocationPermissionDialog._maxWidth),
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
            onPressed: () => Navigator.of(context).pop(false),
          ),
          const SizedBox(height: SBBSpacing.xSmall),
          SBBPrimaryButton(
            key: LocationPermissionDialog.settingsButtonKey,
            labelText: context.l10n.w_location_permission_dialog_button_settings,
            onPressed: () async {
              await _platform.openAppSettings();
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
