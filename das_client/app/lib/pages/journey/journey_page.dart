import 'dart:async';

import 'package:app/di/di.dart';
import 'package:app/di/scope_handler.dart';
import 'package:app/di/scopes/journey_scope.dart';
import 'package:app/i18n/i18n.dart';
import 'package:app/nav/app_router.dart';
import 'package:app/pages/journey/journey_screen/journey_overview.dart';
import 'package:app/pages/journey/selection/journey_selection_view_model.dart';
import 'package:app/pages/journey/selection/location_permission_dialog.dart';
import 'package:app/pages/journey/view_model/journey_navigation_view_model.dart';
import 'package:app/pages/journey/view_model/journey_settings_view_model.dart';
import 'package:app/pages/journey/view_model/journey_view_model.dart';
import 'package:app/pages/journey/view_model/warnapp_location_permission_view_model.dart';
import 'package:app/pages/journey/view_model/model/extended_train_identification.dart';
import 'package:app/pages/journey/view_model/sfera_journey_view_model.dart';
import 'package:app/pages/journey/view_model/view_mode_view_model.dart';
import 'package:app/pages/journey/view_model/warn_app_view_model.dart';
import 'package:app/pages/journey/widgets/close_journey_dialog.dart';
import 'package:app/pages/journey/widgets/das_journey_scaffold.dart';
import 'package:app/util/format.dart';
import 'package:app/widgets/table/row/das_table_row_builder.dart';
import 'package:auto_route/auto_route.dart';
import 'package:core_data/component.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:sbb_design_system_mobile/sbb_design_system_mobile.dart';
import 'package:sfera/component.dart';

@RoutePage()
class JourneyPage extends StatefulWidget implements AutoRouteWrapper {
  static const disconnectButtonKey = Key('disconnectButton');

  const JourneyPage({super.key, this.initialTrainIds});

  final Iterable<ExtendedTrainIdentification>? initialTrainIds;

  @override
  Widget wrappedRoute(BuildContext context) => MultiProvider(
    providers: [
      Provider<JourneyViewModel>.value(value: DI.get<JourneyViewModel>()),
      Provider<ViewModeViewModel>.value(value: DI.get<ViewModeViewModel>()),
      Provider<WarnAppViewModel>.value(value: DI.get<WarnAppViewModel>()),
      Provider<JourneySettingsViewModel>.value(value: DI.get<JourneySettingsViewModel>()),
      Provider<WarnappLocationPermissionViewModel>.value(value: DI.get<WarnappLocationPermissionViewModel>()),
    ],
    child: this,
  );

  @override
  State<JourneyPage> createState() => _JourneyPageState();
}

class _JourneyPageState extends State<JourneyPage> {
  StreamSubscription? _errorCodeSubscription;
  StreamSubscription? _permissionDeniedSubscription;
  Stream<(bool, Journey?)>? _streamCombo;
  bool _isPermissionDialogOpen = false;

  late final Future<void> _initFuture;

  @override
  void initState() {
    _initFuture = _initState();
    super.initState();
  }

  @override
  void dispose() {
    _errorCodeSubscription?.cancel();
    _permissionDeniedSubscription?.cancel();
    _streamCombo = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final journeyVM = DI.get<JourneyViewModel>();

    return FutureBuilder<void>(
      future: _initFuture,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done || _streamCombo == null) return SizedBox.shrink();

        return StreamBuilder<(bool, Journey?)>(
          stream: _streamCombo,
          // initial zen mode is false to animate transition
          initialData: (false, journeyVM.journeyValue),
          builder: (context, snapshot) {
            final isZenViewMode = snapshot.requireData.$1;
            final journey = snapshot.requireData.$2;

            return DASJourneyScaffold(
              body: JourneyOverview(key: ValueKey(journey?.metadata.trainIdentification)),
              appBarTitle: _appBarTitle(context, journey?.metadata.trainIdentification),
              hideAppBar: isZenViewMode,
              appBarTrailingAction: _DismissJourneyButton(),
            );
          },
        );
      },
    );
  }

  String _appBarTitle(BuildContext context, TrainIdentification? trainIdentification) {
    if (trainIdentification == null) {
      return context.l10n.c_app_name;
    }

    final locale = Localizations.localeOf(context);
    final date = Format.dateWithAbbreviatedDay(trainIdentification.date, locale);
    return '${context.l10n.p_journey_appbar_text} - $date';
  }

  Future<void> _initState() async {
    await _loadInitialTrains();

    final journeyVM = DI.get<SferaJourneyViewModel>();
    final viewModeVM = DI.get<ViewModeViewModel>();
    _errorCodeSubscription = journeyVM.errorCode.listen((error) async {
      if (error != null) {
        if (mounted) {
          context.router.replace(JourneySelectionRoute());
        }
        await DI.get<ScopeHandler>().pop<JourneyScope>();
      }
    });

    final locationPermissionVM = DI.get<WarnappLocationPermissionViewModel>();
    _permissionDeniedSubscription = locationPermissionVM.permissionDenied.listen((denied) {
      if (denied && mounted) {
        _handlePermissionDenied(locationPermissionVM);
      } else if (!denied && mounted && _isPermissionDialogOpen) {
        Navigator.of(context, rootNavigator: true).pop(true);
      }
    });

    _streamCombo = CombineLatestStream.combine2(
      viewModeVM.isZenViewMode,
      journeyVM.journey,
      (a, b) => (a, b),
    ).distinct((a, b) => a.$1 == b.$1 && a.$2 == b.$2);
  }

  Future<void> _handlePermissionDenied(WarnappLocationPermissionViewModel locationPermissionVM) async {
    if (!mounted || _isPermissionDialogOpen) return;
    _isPermissionDialogOpen = true;
    try {
      final granted = await showLocationPermissionDialog(context);
      if (granted) {
        locationPermissionVM.resetPermissionDenied();
      } else if (mounted) {
        _dismissJourney(context);
      }
    } finally {
      _isPermissionDialogOpen = false;
    }
  }

  Future<void> _loadInitialTrains() async {
    if (widget.initialTrainIds != null && widget.initialTrainIds!.isNotEmpty) {
      final journeyNavigationVM = DI.get<JourneyNavigationViewModel>();
      await journeyNavigationVM.replaceWith(widget.initialTrainIds!);
    }
  }
}

class _DismissJourneyButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) => IconButton(
    key: JourneyPage.disconnectButtonKey,
    icon: const Icon(SBBIcons.train_small),
    onPressed: () async {
      if (!await confirmCloseJourney(context) || !context.mounted) return;

      _dismissJourney(context);
    },
  );
}

void _dismissJourney(BuildContext context) {
  DASTableRowBuilder.clearRowKeys();
  DI.get<JourneySelectionViewModel>().dismissSelection();
  DI.get<JourneyNavigationViewModel>().disconnect();
  if (context.mounted) {
    context.router.replace(JourneySelectionRoute());
  }
  DI.get<ScopeHandler>().pop<JourneyScope>();
}
