import 'dart:math' show min;

import 'package:app/di/di.dart';
import 'package:app/flavor.dart';
import 'package:app/i18n/src/build_context_x.dart';
import 'package:app/model/app_info.dart';
import 'package:app/pages/journey/journey_validation/validation_mode_view_model.dart';
import 'package:app/pages/login/login_model.dart';
import 'package:app/pages/login/login_view_model.dart';
import 'package:app/pages/login/widgets/login_button.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/util/device_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class LoginDraggableBottomSheet extends StatefulWidget {
  @override
  State<LoginDraggableBottomSheet> createState() => _LoginDraggableBottomSheetState();

  static const _minHeight = 116.0;

  const LoginDraggableBottomSheet({super.key});
}

class _LoginDraggableBottomSheetState extends State<LoginDraggableBottomSheet> {
  final _controller = DraggableScrollableController();
  final minHeight = min(LoginDraggableBottomSheet._minHeight / DeviceScreen.height, 0.5);

  final flavor = DI.get<Flavor>();
  final _appInfo = DI.get<AppInfo>();
  final _validationModeViewModel = DI.get<ValidationModeViewModel>();

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      controller: _controller,
      initialChildSize: minHeight,
      maxChildSize: 0.5,
      minChildSize: minHeight,
      builder: (context, controller) => _roundedShadowedSheet(
        child: CustomScrollView(
          controller: controller,
          slivers: [
            PinnedHeaderSliver(child: _header(context)),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                vertical: SBBSpacing.xLarge,
                horizontal: SBBSpacing.xSmall,
              ),
              sliver: SliverToBoxAdapter(child: _body(context)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundedShadowedSheet({required Widget child}) {
    return Container(
      clipBehavior: .hardEdge,
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: .only(
            topLeft: .circular(SBBSpacing.medium),
            topRight: .circular(SBBSpacing.medium),
          ),
        ),
        shadows: [
          BoxShadow(
            color: SBBColors.black.withValues(alpha: 0.2),
            blurRadius: SBBSpacing.xSmall,
          ),
        ],
        color: ThemeUtil.getColor(context, SBBColors.milk, SBBColors.black),
      ),
      child: child,
    );
  }

  Widget _body(BuildContext context) {
    final vm = context.read<LoginViewModel>();

    return Column(
      crossAxisAlignment: .start,
      children: [
        SBBContentBox(
          child: Column(
            crossAxisAlignment: .start,
            children: SBBDivider.divideItems(
              context: context,
              items: [
                if (vm.isSferaMockAvailable)
                  StreamBuilder(
                    stream: vm.model,
                    initialData: vm.modelValue,
                    builder: (context, asyncSnapshot) {
                      final model = asyncSnapshot.requireData;
                      return SBBSwitchListItem(
                        titleText: context.l10n.p_login_connect_to_tms,
                        value: model.connectToTmsVad,
                        onChanged: vm.setConnectToTmsVad,
                      );
                    },
                  ),
                StreamBuilder(
                  stream: _validationModeViewModel.validationMode,
                  initialData: _validationModeViewModel.validationModeValue,
                  builder: (context, snapshot) {
                    return SBBSwitchListItem(
                      titleText: context.l10n.p_login_validation_mode,
                      value: snapshot.requireData,
                      onChanged: (_) => _validationModeViewModel.toggleValidationMode(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: SBBSpacing.xLarge),
        RichText(
          text: TextSpan(
            text: 'App Flavor: ',
            style: context.textStyles.lightStyle.small.copyWith(color: SBBColors.granite),
            children: [
              TextSpan(
                text: flavor.displayName,
                style: context.textStyles.boldStyle.small.copyWith(color: SBBColors.granite),
              ),
            ],
          ),
        ),
        SizedBox(height: SBBSpacing.xSmall),
        RichText(
          text: TextSpan(
            text: 'App Version: ',
            style: context.textStyles.lightStyle.small.copyWith(color: SBBColors.granite),
            children: [
              TextSpan(
                text: '${_appInfo.version}+${_appInfo.buildNumber}',
                style: context.textStyles.boldStyle.small.copyWith(color: SBBColors.granite),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(56, SBBSpacing.large, SBBSpacing.xLarge, SBBSpacing.xLarge),
      color: ThemeUtil.getColor(context, SBBColors.white, SBBColors.charcoal),
      constraints: BoxConstraints(minHeight: LoginDraggableBottomSheet._minHeight),
      child: Row(
        children: [
          Expanded(child: _titleAndSubtitle(context)),
          LoginButton(),
        ],
      ),
    );
  }

  Widget _titleAndSubtitle(BuildContext context) {
    final vm = context.read<LoginViewModel>();
    return StreamBuilder(
      stream: vm.model,
      initialData: vm.modelValue,
      builder: (context, asyncSnapshot) {
        final model = asyncSnapshot.requireData;

        return switch (model) {
          LoggedOut() || Loading() || LoggedIn() => Column(
            mainAxisSize: .min,
            spacing: SBBSpacing.xSmall,
            children: [
              Text(context.l10n.p_login_bottom_sheet_title, style: context.textStyles.boldStyle.xLarge),
              Text(context.l10n.p_login_bottom_sheet_subtitle),
            ],
          ),
          Error() => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                SBBIcons.circle_cross_small,
                color: ThemeUtil.getColor(context, SBBColors.error, SBBColors.errorDark),
              ),
              SizedBox(width: SBBSpacing.xSmall),
              Text(context.l10n.p_login_bottom_sheet_title_failed, style: context.textStyles.boldStyle.xLarge),
            ],
          ),
        };
      },
    );
  }
}
