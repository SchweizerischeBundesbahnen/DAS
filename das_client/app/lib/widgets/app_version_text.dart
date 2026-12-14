import 'package:app/di/di.dart';
import 'package:app/model/app_info.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppVersionText extends StatelessWidget {
  const AppVersionText({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final appInfo = DI.get<AppInfo>();
    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        Text('App Version', style: context.textStyles.lightStyle.xSmall.copyWith(color: color)),
        Text(
          '${appInfo.version}+${appInfo.buildNumber}',
          style: context.textStyles.boldStyle.small.copyWith(color: color),
        ),
      ],
    );
  }
}
