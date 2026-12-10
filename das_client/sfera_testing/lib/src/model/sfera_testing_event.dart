import 'package:meta/meta.dart';

/// A single testing instruction received over SFERA.
@sealed
@immutable
class const SferaTestingEvent({required final String name, required final String value}) {
  bool get isWarn => name == 'warn';

  bool get isKoa => name == 'koa';

  bool get isConnectivity => name == 'connectivity';

  bool get isFormation => name == 'formation';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SferaTestingEvent && runtimeType == other.runtimeType && name == other.name && value == other.value;

  @override
  int get hashCode => name.hashCode ^ value.hashCode;

  @override
  String toString() {
    return 'SferaTestingEvent{name: $name, value: $value}';
  }
}
