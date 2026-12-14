import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:app/widgets/assets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class BrakeSeriesSelectionButton extends StatelessWidget {
  const BrakeSeriesSelectionButton({
    required this.label,
    required this.currentlySelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool currentlySelected;
  final GestureTapCallback onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = currentlySelected
        ? ThemeUtil.getColor(context, SBBColors.granite, SBBColors.graphite)
        : ThemeUtil.getColor(context, SBBColors.cloud, SBBColors.iron);
    final labelColor = currentlySelected
        ? ThemeUtil.getColor(context, SBBColors.white, SBBColors.charcoal)
        : ThemeUtil.getColor(context, SBBColors.black, SBBColors.white);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Stack(
        clipBehavior: .none,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: backgroundColor,
            ),
            width: 72,
            height: 48,
            child: Center(
              child: Text(
                label,
                style: context.textStyles.boldStyle.medium.copyWith(color: labelColor),
              ),
            ),
          ),
          if (currentlySelected)
            Positioned(top: -6, right: -6, child: SvgPicture.asset(AppAssets.iconIndicatorChecked)),
        ],
      ),
    );
  }
}
