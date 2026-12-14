import 'dart:math';

import 'package:app/i18n/i18n.dart';
import 'package:app/pages/support/view_model/preload_view_model.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/util/format.dart';
import 'package:material_ui/material_ui.dart';
import 'package:preload/component.dart';
import 'package:provider/provider.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';

class PreloadStatusDisplay extends StatelessWidget {
  static const downloadedSegmentKey = ValueKey('PreloadStatusDisplayDownloadSegmentKey');
  static const initialSegmentKey = ValueKey('PreloadStatusDisplayInitialSegmentKey');

  const PreloadStatusDisplay({super.key});

  static final _progressBarHeight = 20.0;
  static final downloadedColor = SBBColors.night;
  static final initialColor = SBBColors.sky;
  static final errorColor = SBBColors.violet;

  @override
  Widget build(BuildContext context) {
    final vm = context.read<PreloadViewModel>();

    return StreamBuilder(
      stream: vm.preloadDetails,
      builder: (context, snapshot) {
        return Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          spacing: SBBSpacing.xSmall,
          children: [
            SBBListHeader(
              context.l10n.w_preload_status_title,
              style: SBBListHeaderStyle(padding: .only(left: SBBSpacing.medium)),
            ),
            SBBContentBox(
              padding: EdgeInsets.all(SBBSpacing.medium),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisSize: .min,
                spacing: SBBSpacing.xSmall,
                children: [
                  _progressBarRow(context, snapshot.data),
                  _description(context, snapshot.data),
                ],
              ),
            ),
            SBBTertiaryButtonSmall(
              onPressed: () {
                showSBBPopup(
                  style: SBBPopupStyle(
                    constraints: BoxConstraints(maxWidth: 430.0),
                    padding: EdgeInsets.all(SBBSpacing.medium).copyWith(bottom: SBBSpacing.xLarge),
                  ),
                  context: context,
                  titleText: context.l10n.w_preload_status_further_information_title,
                  body: Text(context.l10n.w_preload_status_further_information_body),
                );
              },
              labelText: context.l10n.w_preload_status_further_information_title,
              iconData: SBBIcons.circle_information_small,
            ),
          ],
        );
      },
    );
  }

  Widget _progressBarRow(BuildContext context, PreloadDetails? preloadDetails) {
    Widget? child;
    if (preloadDetails != null) {
      final minWidth = (preloadDetails.totalFilesCount * 0.025).ceil();
      child = Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (preloadDetails.downloadedFilesCount > 0)
            _progressSegment(
              context,
              preloadDetails.downloadedFilesCount,
              downloadedColor,
              minWidth: minWidth,
              key: PreloadStatusDisplay.downloadedSegmentKey,
            ),
          if (preloadDetails.initialFilesCount > 0)
            _progressSegment(
              context,
              preloadDetails.initialFilesCount,
              initialColor,
              minWidth: minWidth,
              key: PreloadStatusDisplay.initialSegmentKey,
            ),
          if (preloadDetails.errorFilesCount > 0)
            _progressSegment(context, preloadDetails.errorFilesCount, errorColor, minWidth: minWidth),
        ],
      );
    }

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: ShapeDecoration(
        shape: StadiumBorder(),
        color: SBBColors.metal,
      ),
      height: _progressBarHeight,
      width: double.maxFinite,
      child: child,
    );
  }

  Widget _progressSegment(BuildContext context, int count, Color color, {required int minWidth, Key? key}) {
    return Expanded(
      key: key,
      flex: max(minWidth, count),
      child: Container(
        color: color,
        child: Align(
          alignment: .center,
          child: Text(count.toString(), style: context.textStyles.lightStyle.small.copyWith(color: SBBColors.white)),
        ),
      ),
    );
  }

  Widget _description(BuildContext context, PreloadDetails? preloadDetails) {
    return Row(
      spacing: SBBSpacing.large,
      crossAxisAlignment: .start,
      children: [
        Expanded(flex: 1, child: _legend(context)),
        Expanded(flex: 1, child: _metrics(context, preloadDetails)),
        Expanded(flex: 1, child: _status(context, preloadDetails)),
        Expanded(flex: 1, child: _startButton(context, preloadDetails)),
      ],
    );
  }

  Widget _legend(BuildContext context) {
    return Column(
      children: [
        _legendItem(context, downloadedColor, context.l10n.w_preload_status_downloaded),
        _legendItem(context, initialColor, context.l10n.w_preload_status_initial),
        _legendItem(context, errorColor, context.l10n.w_preload_status_error),
      ],
    );
  }

  Widget _legendItem(BuildContext context, Color color, String label) {
    return Row(
      children: [
        Container(width: 15, height: 15, color: color),
        SizedBox(width: SBBSpacing.xSmall),
        Text(label, style: context.textStyles.lightStyle.small),
      ],
    );
  }

  Widget _metrics(BuildContext context, PreloadDetails? preloadDetails) {
    return Column(
      children: [
        _labelValueItem(context, context.l10n.w_preload_status_metric_jp, preloadDetails?.metrics.jpCount.toString()),
        _labelValueItem(context, context.l10n.w_preload_status_metric_sp, preloadDetails?.metrics.spCount.toString()),
        _labelValueItem(context, context.l10n.w_preload_status_metric_tc, preloadDetails?.metrics.tcCount.toString()),
      ],
    );
  }

  Widget _labelValueItem(BuildContext context, String label, String? value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: context.textStyles.lightStyle.small),
        Text(value ?? '-', style: context.textStyles.lightStyle.small),
      ],
    );
  }

  Widget _status(BuildContext context, PreloadDetails? preloadDetails) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        _labelValueItem(
          context,
          context.l10n.w_preload_status_state_text,
          preloadDetails?.status.localizedText(context) ?? '-',
        ),
        _labelValueItem(
          context,
          context.l10n.w_preload_status_last_update,
          Format.datetime(preloadDetails?.lastUpdated, '-'),
        ),
      ],
    );
  }

  Widget _startButton(BuildContext context, PreloadDetails? preloadDetails) {
    return SBBTertiaryButtonSmall(
      labelText: context.l10n.w_preload_status_start_preload,
      onPressed: preloadDetails?.status == PreloadStatus.idle
          ? () => context.read<PreloadViewModel>().triggerPreload()
          : null,
    );
  }
}

extension PreloadStatusX on PreloadStatus {
  String localizedText(BuildContext context) => switch (this) {
    .idle => context.l10n.w_preload_status_idle,
    .running => context.l10n.w_preload_status_running,
    .missingConfiguration => context.l10n.w_preload_status_missing_configuration,
  };
}
