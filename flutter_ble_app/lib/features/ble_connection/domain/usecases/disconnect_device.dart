import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';

class DisconnectDevice{
  final BleRepository bleRepository;

  DisconnectDevice(this.bleRepository);

  Future<void> call(String deviceId) => bleRepository.disconnectDevice(deviceId);
}