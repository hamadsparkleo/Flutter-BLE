import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';

class EstablishConnection {
  final BleRepository bleRepository;

  EstablishConnection(this.bleRepository);

  Future<void> call(String deviceId) => bleRepository.connectToDevice(deviceId);
}
