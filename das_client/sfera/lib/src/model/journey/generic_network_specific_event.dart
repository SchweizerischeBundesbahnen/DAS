import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

/// A SFERA network specific event (NSE) that is not mapped to a dedicated domain event.
///
/// Acts as generic extension point so that consumers outside of this package can react on additional NSE groups
/// without the need of adding them to the production code.
///
/// [parameters] contains the network specific parameters by name. If a name occurs multiple times, the first wins.
@sealed
@immutable
class const GenericNetworkSpecificEvent({
  required final String? groupName,
  required final Map<String, String> parameters,
}) {
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GenericNetworkSpecificEvent &&
          runtimeType == other.runtimeType &&
          groupName == other.groupName &&
          const MapEquality<String, String>().equals(parameters, other.parameters);

  @override
  int get hashCode => Object.hash(groupName, const MapEquality<String, String>().hash(parameters));

  @override
  String toString() {
    return 'GenericNetworkSpecificEvent{groupName: $groupName, parameters: $parameters}';
  }
}
