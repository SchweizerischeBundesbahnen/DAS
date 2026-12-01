import 'dart:async';

import 'package:app/app.dart';
import 'package:app/di/di.dart';
import 'package:app/di/scope_handler.dart';
import 'package:app/flavor.dart';
import 'package:app/non_prod/non_prod_module.dart';
import 'package:app/util/device_id_info.dart';
import 'package:app/widgets/global_error_widget.dart';
import 'package:customer_oriented_departure/component.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/component.dart';
import 'package:logging/logging.dart';
import 'package:material_ui/material_ui.dart';

final logger = Logger('main');

/// Starts the app with the optional [modules] selected by the flavor entrypoint. Code of modules that are not passed
/// (e.g. `NonProdModule` in `main_prod.dart`) is not imported and therefore not compiled into the app.
Future<void> start(Flavor flavor, {List<AppModule> modules = const []}) async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      final dasLogger = await _initDASLogging(flavor);
      await _initMessaging(flavor);
      await _initDependencyInjection(flavor, modules, dasLogger);
      _setupFlutterErrorHandling();
      runDasApp();
    },
    (error, stackTrace) => _logUnexpectedError(error, stackTrace),
  );
}

void runDasApp() => runApp(App());

Future<DASLogger?> _initDASLogging(Flavor flavor) async {
  final deviceId = await DeviceIdInfo.getDeviceId();
  final logPrinter = LogPrinter(appName: 'DAS ${flavor.displayName}', isDebugMode: kDebugMode);
  Logger.root.level = flavor.logLevel;
  Logger.root.onRecord.listen(logPrinter.call);

  if (!kDebugMode) {
    final dasLogger = LoggerComponent.createDASLogger(deviceId: deviceId);
    Logger.root.onRecord.listen(dasLogger.call);
    return dasLogger;
  }
  return null;
}

Future<void> _initDependencyInjection(Flavor flavor, List<AppModule> modules, DASLogger? dasLogger) async {
  await DI.init(flavor, modules: modules); // registers flavor, app modules, scopes and scope handler

  final scopeHandler = DI.get<ScopeHandler>();
  await scopeHandler.push<DASBaseScope>();
  if (dasLogger != null) {
    GetIt.I.registerLogger(logger: dasLogger);
  }

  final nonProdModule = DI.module<NonProdModule>();
  if (flavor.connectToTmsVad || nonProdModule == null) {
    await scopeHandler.push<TmsScope>();
  } else {
    await nonProdModule.pushSferaMockScope(scopeHandler);
  }
}

Future<void> _initMessaging(Flavor flavor) async {
  final environment = flavor.customerOrientedDepartureEnvironment;
  await CustomerOrientedDepartureComponent.initializeMessaging(connectTo: environment);
}

void _setupFlutterErrorHandling() {
  if (!kDebugMode) {
    FlutterError.onError = (details) => _logUnexpectedError(details.exception, details.stack);
    ErrorWidget.builder = (details) => GlobalErrorWidget(details: details);
  }
}

void _logUnexpectedError([Object? error, StackTrace? stackTrace]) {
  logger.severe('Caught an unexpected app error', error, stackTrace);
}
