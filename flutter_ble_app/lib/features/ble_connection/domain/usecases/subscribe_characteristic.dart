import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';

class SubscribeCharacteristic {
  final BleRepository bleRepository;

  SubscribeCharacteristic(this.bleRepository);

  Future<Stream<List<int>>> call(String deviceId, serviceId, charId) => bleRepository.subscribeCharacteristic(deviceId, serviceId, charId);

  // Stream<List<int>> call(
  //   String deviceId,
  //   String serviceUuid,
  //   String charUuid,
  // ) => bleRepository.subscribeToCharacteristic(deviceId, serviceUuid, charUuid);
}
