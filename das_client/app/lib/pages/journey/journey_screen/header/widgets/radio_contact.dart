import 'package:app/theme/das_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class RadioContactChannels extends StatelessWidget {
  static const Key radioContactChannelsKey = Key('radioContactChannels');

  const RadioContactChannels({
    required this.mainContactIdentifiers,
    super.key,
  });

  final String? mainContactIdentifiers;

  @override
  Widget build(BuildContext context) => mainContactIdentifiers != null
      ? Text(
          key: radioContactChannelsKey,
          mainContactIdentifiers!,
          style: context.textStyles.romanStyle.xLarge,
          overflow: .ellipsis,
        )
      : SizedBox.shrink();
}
