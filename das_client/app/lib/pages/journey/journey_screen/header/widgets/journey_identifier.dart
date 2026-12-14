import 'package:app/di/di.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/pages/journey/journey_screen/header/widgets/journey_search_overlay.dart';
import 'package:app/pages/journey/view_model/journey_view_model.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class JourneyIdentifier extends StatelessWidget {
  static const Key journeyIdentifierKey = Key('journeyIdentifier');

  const JourneyIdentifier({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = DI.get<JourneyViewModel>();
    return StreamBuilder(
      stream: viewModel.formattedTrainIdentifier,
      builder: (context, snapshot) {
        final formattedIdentifier = snapshot.data ?? context.l10n.c_unknown;
        return JourneySearchOverlay(
          child: Padding(
            key: journeyIdentifierKey,
            padding: const .symmetric(vertical: SBBSpacing.xSmall, horizontal: 0),
            child: Text(
              formattedIdentifier,
              style: _resolvedTextStyle(context),
              overflow: .ellipsis,
            ),
          ),
        );
      },
    );
  }

  TextStyle _resolvedTextStyle(BuildContext context) {
    final resolvedColor = ThemeUtil.getColor(context, SBBColors.black, SBBColors.white);
    return context.textStyles.romanStyle.xLarge.copyWith(color: resolvedColor);
  }
}
