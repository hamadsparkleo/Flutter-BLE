import 'package:flutter/cupertino.dart';
import 'package:flutter_ble_app/features/ble_connection/data/models/ble_char_model.dart';
import 'package:flutter_ble_app/features/ble_connection/data/models/ble_service_model.dart';
import 'package:flutter_ble_app/services/ble_service/ble_service.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../../domain/entities/ble_device.dart';
import '../../domain/repositories/ble_repository.dart';
import '../models/ble_device_model.dart';

class BleRepositoryImpl implements BleRepository {
  final BleService bleService;

  //cache used to store devices, so that later can be accessed via device id
  final Map<String, BluetoothDevice> _cache = {};

  BleRepositoryImpl(this.bleService);

  @override
  Stream<List<BleDeviceModel>> scanDevices() {
    return bleService
        .scan()
        .handleError((e, stack) {
          debugPrint("Scan Error: $e");
        })
        .map((results) {
          return results
              .where((r) {
                final deviceName = r.device.platformName.trim();
                return deviceName.isNotEmpty;
              })
              .map((r) {
                final device = r.device;

                _cache[device.remoteId.str] =
                    device; //cache all scanned devices
                return BleDeviceModel(
                  device.platformName,
                  device.remoteId.str,
                  r.rssi,
                );
              })
              .toList();
        });
  }

  @override
  Future<void> connectToDevice(String deviceId) async {
    final device = _cache[deviceId]; //access scanned device from cache
    if (device == null) {
      throw Exception("Device with id: $deviceId not found in cache !!!");
    }
    await bleService.connectAndRequestMtu(device);
  }

  @override
  Future<List<BleServiceModel>> discoverServices(String deviceId) async {
    final device = _cache[deviceId];
    if (device == null) {
      throw Exception("Device with id: $deviceId not found in cache !!!");
    }
    final services = await bleService.discoverServices(device);

    return services.map((s) {
      return BleServiceModel(
        s.uuid.str,
        s.characteristics.map((c) {
          return BleCharacteristicModel(
            uuid: c.uuid.str,
            canRead: c.properties.read,
            canWrite: c.properties.write || c.properties.writeWithoutResponse,
            canNotify: c.properties.notify || c.properties.indicate,
          );
        }).toList(),
      );
    }).toList();
  }

  @override
  Future<Stream<List<int>>> subscribeCharacteristic(
    String deviceId,
    serviceId,
    charId,
  ) async {
    final data = await bleService.subscribe(deviceId, serviceId, charId);
    return data; //stream of int values
  }

  @override
  Future<void> disconnectDevice(String deviceId) async {
    final device = _cache[deviceId];
    if (device == null) {
      throw Exception("Device with id: $deviceId not found in cache !!!");
    }
    await bleService.disconnect(device);
  }

  @override
  Future<void> writeToCharacteristic(String deviceId, serviceId, charId, List<int> value) async{
    await bleService.write(deviceId, serviceId, charId, value);
  }
}
