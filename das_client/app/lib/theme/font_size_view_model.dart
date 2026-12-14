import 'dart:async';

import 'package:app/model/font_size.dart';
import 'package:app/provider/local_key_value_store.dart';
import 'package:rxdart/rxdart.dart';

/// Provides the user selected [FontSize] to the whole app.
class FontSizeViewModel({required final LocalKeyValueStore _userSettings}) {
  this {
    _init();
  }

  final _rxFontSize = BehaviorSubject<FontSize>.seeded(_userSettings.fontSize);

  StreamSubscription<LocalKeyValueStoreKeys?>? _userSettingsSubscription;

  Stream<FontSize> get fontSize => _rxFontSize.stream.distinct();

  FontSize get fontSizeValue => _rxFontSize.value;

  void dispose() {
    _userSettingsSubscription?.cancel();
    _rxFontSize.close();
  }

  void _init() {
    _userSettingsSubscription = _userSettings.model.listen((_) => _rxFontSize.add(_userSettings.fontSize));
  }
}
