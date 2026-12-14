import 'package:app/model/font_size.dart';
import 'package:app/model/tour_system.dart';
import 'package:collection/collection.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalKeyValueStore() {
  this {
    _init();
  }

  SharedPreferences? _prefs;
  final _rxModel = BehaviorSubject<LocalKeyValueStoreKeys?>.seeded(null);

  Stream<LocalKeyValueStoreKeys?> get model => _rxModel.stream;

  void _init() async {
    _prefs = await SharedPreferences.getInstance();
    // notify listeners that read before the preferences were loaded
    if (!_rxModel.isClosed) _rxModel.add(null);
  }

  /// Returns [defaultValue] if no value is stored or the preferences are not loaded yet.
  T get<T>(LocalKeyValueStoreKeys key, T defaultValue) {
    return _prefs?.get(key.name) as T? ?? defaultValue;
  }

  Future<void> set<T>(LocalKeyValueStoreKeys key, T value) async {
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(key.name);
    } else if (value is bool) {
      await prefs.setBool(key.name, value);
    } else if (value is int) {
      await prefs.setInt(key.name, value);
    } else if (value is double) {
      await prefs.setDouble(key.name, value);
    } else if (value is String) {
      await prefs.setString(key.name, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key.name, value);
    } else {
      throw ArgumentError('Unsupported type for user setting: ${value.runtimeType}');
    }
    _rxModel.add(key);
  }

  bool get showDecisiveGradient => get(.showDecisiveGradient, true);

  bool get showStationSignals => get(.showStationSignals, true);

  bool get showEctsConventionalSpeedSignals => get(.showEctsConventionalSpeedSignals, true);

  bool get showEctsExtendedSpeedSignals => get(.showEctsExtendedSpeedSignals, true);

  List<String> get companyCodes => List<String>.from(get(.companyCodes, []));

  TourSystem? get tourSystem {
    final tourSystemName = get<String?>(.tourSystem, null);
    return TourSystem.values.firstWhereOrNull((it) => it.name == tourSystemName);
  }

  String? get lastUsedCompanyCode => get<String?>(.lastUsedCompanyCode, null);

  bool get lastSettingsRequestSuccessful => get<bool>(.lastSettingsRequestSuccessful, false);

  DateTime? get lastSuccessfulSettingsTimestamp {
    final dateString = get<String?>(.lastSuccessfulSettingsTimestamp, null);
    return dateString != null ? DateTime.tryParse(dateString) : null;
  }

  FontSize get fontSize {
    final fontSizeName = get<String?>(.fontSize, null);
    return FontSize.values.firstWhereOrNull((it) => it.name == fontSizeName) ?? .normal;
  }

  void dispose() {
    _rxModel.close();
  }
}

enum LocalKeyValueStoreKeys {
  showDecisiveGradient,
  companyCodes,
  tourSystem,
  showStationSignals,
  showEctsConventionalSpeedSignals,
  showEctsExtendedSpeedSignals,
  lastUsedCompanyCode,
  lastSettingsRequestSuccessful,
  lastSuccessfulSettingsTimestamp,
  fontSize,
}
