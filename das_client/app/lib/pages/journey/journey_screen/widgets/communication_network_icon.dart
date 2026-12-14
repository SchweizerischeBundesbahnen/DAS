import 'package:app/theme/das_text_styles.dart';
import 'package:app/theme/theme_util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class CommunicationNetworkIcon extends StatelessWidget {
  static const Key gsmRKey = Key('gsmRCell');
  static const Key gsmPKey = Key('gsmPCell');

  const CommunicationNetworkIcon({
    required this.networkType,
    super.key,
  });

  final CommunicationNetworkType networkType;

  @override
  Widget build(BuildContext context) {
    final isGsmP = networkType == .gsmP;
    return Container(
      key: isGsmP ? gsmPKey : gsmRKey,
      decoration: BoxDecoration(
        border: Border.all(color: ThemeUtil.getIconColor(context), width: 1.0),
        borderRadius: BorderRadius.circular(SBBSpacing.medium),
      ),
      padding: .symmetric(horizontal: 15.0),
      child: Text(isGsmP ? 'P' : 'R', style: context.textStyles.romanStyle.large),
    );
  }
}
