import 'package:app/i18n/i18n.dart';
import 'package:app/pages/journey/journey_screen/detail_modal/service_point_modal/service_point_modal_view_model.dart';
import 'package:app/theme/das_text_styles.dart';
import 'package:app/widgets/speed_display.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

class DetailTabGraduatedSpeeds extends StatelessWidget {
  static const graduatedSpeedsTabKey = Key('graduatedSpeedsTabKey');

  const DetailTabGraduatedSpeeds({super.key = graduatedSpeedsTabKey});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<ServicePointModalViewModel>();

    return StreamBuilder(
      stream: CombineLatestStream.list([viewModel.brakeSeries, viewModel.relevantSpeedInfo]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return _loading();

        final brakeSeries = snapshot.requireData[0] as BrakeSeries?;
        final relevantSpeeds = snapshot.requireData[1] as List<TrainSeriesSpeed>;

        if (brakeSeries == null || relevantSpeeds.isEmpty) return _emptyInformation(context);

        return Column(
          crossAxisAlignment: .start,
          mainAxisAlignment: .start,
          children: [
            Text(
              '${context.l10n.w_service_point_modal_graduated_speed_brake_series_title}: ${brakeSeries.trainSeries.name}',
              style: context.textStyles.boldStyle.small,
            ),
            Expanded(child: _buildSpeedInfoList(context, relevantSpeeds)),
          ],
        );
      },
    );
  }

  Widget _emptyInformation(BuildContext context) {
    return Center(
      child: Text(
        context.l10n.w_service_point_modal_graduated_speed_no_information,
        style: context.textStyles.romanStyle.medium,
      ),
    );
  }

  Widget _loading() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildSpeedInfoList(BuildContext context, List<TrainSeriesSpeed> speedInfo) {
    return ListView.separated(
      physics: const ClampingScrollPhysics(),
      itemCount: speedInfo.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final speed = speedInfo[index];

        return Padding(
          padding: const .symmetric(horizontal: SBBSpacing.medium, vertical: 10),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SpeedDisplay(
                speed: speed.speed,
                singleLine: true,
                textStyle: context.textStyles.boldStyle.medium,
              ),
              const SizedBox(height: 10),
              Text(speed.text!, style: context.textStyles.romanStyle.medium),
            ],
          ),
        );
      },
    );
  }
}
