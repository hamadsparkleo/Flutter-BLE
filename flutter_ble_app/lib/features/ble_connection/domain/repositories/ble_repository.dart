import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_service_entity.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

abstract class BleRepository {
  Stream<List<BleDevice>> scanDevices();

  Future<void> connectToDevice(String deviceId);

  Future<List<BleServiceEntity>> discoverServices(String deviceId);

  Future<Stream<List<int>>> subscribeCharacteristic(String deviceId, serviceId, charId);

  Future<void> disconnectDevice(String deviceId);

  Future<void> writeToCharacteristic(String deviceId, serviceId, charId, List<int> value);

  }

