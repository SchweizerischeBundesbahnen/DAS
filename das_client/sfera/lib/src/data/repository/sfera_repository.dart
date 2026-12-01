import 'dart:core';

import 'package:core_data/component.dart';
import 'package:sfera/component.dart';
import 'package:sfera/src/data/dto/message_header_dto.dart';

/// Handles connection and message exchange with SFERA broker
/// Will fallback to local repo if connection fails
abstract class SferaRepository._() {
  Stream<SferaRemoteRepositoryState> get stateStream;

  Stream<Journey?> get journeyStream;

  /// Emits network specific events that are not mapped to a dedicated event stream.
  ///
  /// Generic extension point for consumers outside of sfera. Emits `null` on disconnect.
  Stream<GenericNetworkSpecificEvent?> get genericNetworkSpecificEventStream;

  Stream<WarnappEvent?> get warnappEventStream;

  Stream<DisturbanceEvent?> get disturbanceEventStream;

  Stream<DepartureDispatchNotificationEvent?> get departureDispatchNotificationEventStream;

  SferaError? get lastError;

  TrainIdentification? get connectedTrain;

  /// Connect to the SFERA broker with the given train identification
  Future<void> connect(TrainIdentification otnId);

  /// Disconnects from SFERA broker
  Future<void> disconnect();

  void dispose();

  MessageHeaderDto messageHeader({required String sender, String? messageId});
}
