import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';

class WriteToDevice{
  final BleRepository bleRepository;

  WriteToDevice(this.bleRepository);

  Future<void> call(String deviceId, serviceId, charId, List<int> value) => bleRepository.writeToCharacteristic(deviceId, serviceId, charId, value);
}