import 'package:app/di/di.dart';
import 'package:app/di/scope_handler.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:flutter/widgets.dart';

class MqttBrokerText extends StatelessWidget {
  static const mockText = 'Mock';
  static const tmsVadText = 'TMS VAD';

  const MqttBrokerText({required this.color, super.key});

  final Color color;

  @override
  Widget build(BuildContext context) {
    final connectedToMock = DI.getOrNull<ScopeHandler>().isConnectedToMock;

    return Column(
      mainAxisSize: .min,
      crossAxisAlignment: .start,
      children: [
        Text('MQTT Broker', style: context.textStyles.lightStyle.xSmall.copyWith(color: color)),
        Text(connectedToMock ? mockText : tmsVadText, style: context.textStyles.boldStyle.small.copyWith(color: color)),
      ],
    );
  }
}
