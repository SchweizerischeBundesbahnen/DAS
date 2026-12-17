import 'package:app/theme/das_text_styles.dart';
import 'package:app/widgets/das_badge_overlay.dart';
import 'package:app/widgets/das_circle_badge.dart';
import 'package:app/widgets/table/das_table_cell.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class SpeedDisplay extends StatelessWidget {
  static const Key incomingSpeedsKey = Key('incomingSpeeds');
  static const Key outgoingSpeedsKey = Key('outgoingSpeeds');
  static const Key circledSpeedKey = Key('graduatedSpeedCircled');
  static const Key squaredSpeedKey = Key('graduatedSpeedSquared');

  const SpeedDisplay({
    this.hasAdditionalInformation = false,
    this.singleLine = false,
    this.textStyle,
    this.speed,
    this.isNextStop = false,
    super.key,
  });

  final bool hasAdditionalInformation;
  final bool singleLine;

  /// Defaults to roman large.
  final TextStyle? textStyle;
  final Speed? speed;
  final bool isNextStop;

  @override
  Widget build(BuildContext context) {
    if (speed == null) return DASTableCell.emptyBuilder;

    return DASBadgeOverlay(
      badgeVisible: hasAdditionalInformation,
      badgeOffset: _badgeOffset(speed!),
      badge: DASCircleBadge(color: isNextStop ? SBBColors.sky : null),
      child: switch (speed!) {
        final SummarizedCurvesSpeed _ => _scaleDown(_visualizedSpeeds(context, speeds: speed!)),
        final IncomingOutgoingSpeed s => singleLine ? _scaleDown(_rowSpeed(context, s)) : _columnSpeed(context, s),
        final GraduatedSpeed _ ||
        final SingleSpeed _ => _scaleDown(_visualizedSpeeds(context, key: incomingSpeedsKey, speeds: speed!)),
      },
    );
  }

  Widget _scaleDown(Widget child) => FittedBox(fit: .scaleDown, child: child);

  Widget _rowSpeed(BuildContext context, IncomingOutgoingSpeed ioSpeed) {
    return Row(
      mainAxisSize: .min,
      crossAxisAlignment: .center,
      children: [
        _visualizedSpeeds(context, key: incomingSpeedsKey, speeds: ioSpeed.incoming),
        Text(
          ' / ',
          style: _textStyle(context),
        ),
        _visualizedSpeeds(context, key: outgoingSpeedsKey, speeds: ioSpeed.outgoing),
      ],
    );
  }

  /// The [Divider] spans the available width. As [FittedBox] lays out its child unbounded, the available width is
  /// passed as minimum width and the [Divider] is stretched to the width of the widest speed or the available width.
  Widget _columnSpeed(BuildContext context, IncomingOutgoingSpeed ioSpeed) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final minWidth = constraints.hasBoundedWidth ? constraints.maxWidth : 0.0;
        return _scaleDown(
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: minWidth),
            child: IntrinsicWidth(
              child: Column(
                mainAxisSize: .min,
                crossAxisAlignment: .stretch,
                children: [
                  Center(
                    child: _visualizedSpeeds(context, key: incomingSpeedsKey, speeds: ioSpeed.incoming),
                  ),
                  Padding(
                    padding: const .symmetric(vertical: 2.0),
                    child: Divider(
                      color: isNextStop ? SBBColors.white : Theme.of(context).colorScheme.onSurface,
                      height: 1.0,
                    ),
                  ),
                  Center(
                    child: _visualizedSpeeds(context, key: outgoingSpeedsKey, speeds: ioSpeed.outgoing),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _visualizedSpeeds(BuildContext context, {required Speed speeds, Key? key}) {
    final List<SingleSpeed> singleSpeeds = switch (speeds) {
      final SummarizedCurvesSpeed sc => sc.speeds,
      final GraduatedSpeed g => g.speeds,
      final SingleSpeed s => [s],
      final IncomingOutgoingSpeed _ => throw UnimplementedError(),
    };
    if (singleSpeeds.hasSquaredOrCircled) {
      return Row(
        key: key,
        mainAxisSize: .min,
        children: singleSpeeds
            .map((speed) => _speedText(speed))
            .withDivider(
              Text('-', style: _textStyle(context)),
            )
            .toList(),
      );
    }
    return Text(
      key: key,
      singleSpeeds.toJoinedString(),
      style: _textStyle(context),
    );
  }

  Widget _speedText(SingleSpeed speed) {
    return Builder(
      builder: (context) {
        final squaredOrCircled = speed.isCircled || speed.isSquared;
        return Container(
          key: squaredOrCircled ? (speed.isCircled ? circledSpeedKey : squaredSpeedKey) : null,
          padding: .all(1.0),
          decoration: squaredOrCircled
              ? BoxDecoration(
                  border: Border.all(color: isNextStop ? SBBColors.white : Theme.of(context).colorScheme.onSurface),
                  borderRadius: speed.isCircled ? BorderRadius.circular(SBBSpacing.medium) : BorderRadius.zero,
                )
              : null,
          child: Text(
            speed.value,
            style: _textStyle(context).copyWith(height: 0),
          ),
        );
      },
    );
  }

  Offset _badgeOffset(Speed resolvedSpeed) => switch (resolvedSpeed) {
    final SummarizedCurvesSpeed _ => const Offset(0, 0),
    final IncomingOutgoingSpeed _ => const Offset(0, 0),
    final GraduatedSpeed _ || final SingleSpeed _ => const Offset(0, -SBBSpacing.xSmall),
  };

  TextStyle _textStyle(BuildContext context) {
    final style = textStyle ?? context.textStyles.romanStyle.large;
    return isNextStop ? style.copyWith(color: SBBColors.white) : style;
  }
}

extension _SpeedIterableX on List<SingleSpeed> {
  String toJoinedString({String divider = '-'}) => map((it) => it.value).join(divider);

  bool get hasSquaredOrCircled => any((it) => it.isSquared || it.isCircled);
}

extension _WidgetListExtension on Iterable<Widget> {
  List<Widget> withDivider(Widget divider) {
    return expand((x) => [divider, x]).skip(1).toList();
  }
}
