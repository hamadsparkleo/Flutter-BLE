import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class ScanDevice {
  final BleRepository bleRepository;

  ScanDevice(this.bleRepository);

  Stream<List<BleDevice>> call() => bleRepository.scanDevices();
}
