import 'dart:async';
import 'dart:convert';

import 'package:core_data/component.dart';
import 'package:logging/logging.dart';
import 'package:user_properties/component.dart';
import 'package:user_properties/src/api/user_properties_api_service.dart';
import 'package:user_properties/src/repository/local_key_value_store.dart';
import 'package:user_properties/src/repository/user_properties_syncer.dart';

final _log = Logger('UserPropertiesRepositoryImpl');

const _syncRetryDelay = Duration(minutes: 5);

class UserPropertiesRepositoryImpl({
  required UserPropertiesApiService apiService,
  required UserIdProviderProperties userIdProvider,
  LocalKeyValueStore? localStore,
  UserPropertiesSyncer? syncer,
}) implements UserPropertiesRepository {
  this {
    _localStore = localStore ?? LocalKeyValueStore(userIdProvider: userIdProvider);
    _syncer = syncer ?? UserPropertiesSyncer(apiService, _localStore);
    _triggerSync();
  }

  late final LocalKeyValueStore _localStore;
  late UserPropertiesSyncer _syncer;

  Future<void>? _runningSync;
  var _syncRequested = false;
  Timer? _retryTimer;
  var _disposed = false;
  final _pendingSaves = <Completer<void>>{};
  Future<void>? _stopping;
  Future<void>? _disposing;

  @override
  Future<void> saveUserProperty(UserPropertyKeys key, Object? value) async {
    if (_disposed) throw StateError('User properties repository is closed');
    if (value == null) return;

    final pending = Completer<void>();
    _pendingSaves.add(pending);
    try {
      await _localStore.set(key, value);
      if (_isSynced(key) && !_disposed) _triggerSync();
    } finally {
      _pendingSaves.remove(pending);
      pending.complete();
    }
  }

  bool _isSynced(UserPropertyKeys key) => LocalKeyValueStore.syncedKeyNames.contains(key.name);

  @override
  Future<void> clearLocalUserProperties() async {
    await _stop();
    await _localStore.clearUserProperties();
  }

  @override
  Future<void> syncUserProperties() {
    if (_disposed) return Future.error(StateError('User properties repository is closed'));

    _syncRequested = true;
    return _runningSync ??= _syncUntilSettled();
  }

  List<String> _convertToList(Object? value) => switch (value) {
    final List<dynamic> list => List<String>.from(list),
    final String json => List<String>.from(jsonDecode(json) as List),
    _ => throw StateError('Unexpected companyCodes value: $value'),
  };

  static DateTime? _parseDate(Object? value) => value is String ? DateTime.tryParse(value) : null;

  @override
  bool get showDecisiveGradient => _localStore.get(.showDecisiveGradient, true).value as bool;

  @override
  bool get showStationSignals => _localStore.get(.showStationSignals, true).value as bool;

  @override
  bool get showEctsConventionalSpeedSignals => _localStore.get(.showEctsConventionalSpeedSignals, true).value as bool;

  @override
  bool get showEctsExtendedSpeedSignals => _localStore.get(.showEctsExtendedSpeedSignals, true).value as bool;

  @override
  List<String> get companyCodes => _convertToList(_localStore.get(.companyCodes, <String>[]).value);

  @override
  TourSystem? get tourSystem => TourSystem.values.asNameMap()[_localStore.get(.tourSystem, null).value];

  @override
  String? get lastUsedCompanyCode => _localStore.get<String?>(.lastUsedCompanyCode, null).value as String?;

  @override
  bool get lastSettingsRequestSuccessful => _localStore.get<bool>(.lastSettingsRequestSuccessful, false).value as bool;

  @override
  DateTime? get lastSuccessfulSettingsTimestamp =>
      _parseDate(_localStore.get(.lastSuccessfulSettingsTimestamp, null).value);

  @override
  DateTime? get lastUserPropertiesSyncTimestamp =>
      _parseDate(_localStore.get(.lastUserPropertiesSyncTimestamp, null).value);

  @override
  Stream<UserPropertyKeys?> get propertyUpdate => _localStore.changedKey;

  Future<void> _syncUntilSettled() async {
    try {
      while (_syncRequested && !_disposed) {
        _syncRequested = false;
        await _syncer.sync();
      }
      _cancelRetry();
    } on Exception catch (e, s) {
      _log.warning('Syncing user properties failed.', e, s);
      _scheduleRetry();
      rethrow;
    } finally {
      _runningSync = null;
    }
  }

  void _triggerSync() {
    unawaited(syncUserProperties().catchError((_) {}, test: (e) => e is Exception));
  }

  void _scheduleRetry() {
    if (_disposed || _retryTimer != null) return;

    _retryTimer = Timer(_syncRetryDelay, () {
      _retryTimer = null;
      _triggerSync();
    });
  }

  void _cancelRetry() {
    _retryTimer?.cancel();
    _retryTimer = null;
  }

  Future<void> _stop() => _stopping ??= _stopWork();

  Future<void> _stopWork() async {
    _disposed = true;
    _cancelRetry();
    final runningSync = _runningSync;
    if (runningSync != null) {
      try {
        await runningSync;
      } catch (e, s) {
        _log.warning('Sync failed while stopping user properties repository.', e, s);
      }
    }
    await Future.wait(_pendingSaves.map((pending) => pending.future).toList());
  }

  @override
  Future<void> dispose() => _disposing ??= _dispose();

  Future<void> _dispose() async {
    await clearLocalUserProperties();
    await _stop();
    _localStore.dispose();
  }
}
