import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_ble_app/core/utils/permissions.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_service_entity.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/disconnect_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/discover_services.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/establish_connection.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/scan_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/subscribe_characteristic.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/write_to_device.dart';
import 'package:get/get.dart';

class BleController extends GetxController {
  final ScanDevice _scanDevice;
  final EstablishConnection _establishConnection;
  final DiscoverServices _discoverServices;
  final SubscribeCharacteristic _subscribeCharacteristic;
  final DisconnectDevice _disconnectDevice;
  final WriteToDevice _writeToDevice;

  BleController(
    this._scanDevice,
    this._establishConnection,
    this._discoverServices,
    this._subscribeCharacteristic,
    this._disconnectDevice,
    this._writeToDevice,
  );

  final scannedDevices = <BleDevice>[].obs;
  final connectedDeviceId = RxnString();

  final servicesList = <BleServiceEntity>[].obs;
  final characteristicsData = <int>[].obs;

  final isScanning = false.obs; //TODO: check whether scanning or not
  final isConnecting = false.obs;
  final isDiscoveringServices = false.obs;

  StreamSubscription? scanSub;
  StreamSubscription<List<int>>? charSub;

  @override
  void onClose() {
    // cancel all stream subscriptions before closing controller
    scanSub?.cancel();
    charSub?.cancel();
    super.onClose();
  }

  void scanDevices() async {
    if (isScanning.value) return;

    final isGranted = await ensureBlePermissions();
    if (!isGranted) return;

    scannedDevices.clear();

    isScanning.value = true;
    scanSub = _scanDevice().listen(
      (devices) {
        debugPrint("Found devices: ${devices.length}");
        scannedDevices.assignAll(devices);
      },
      onDone: () {
        isScanning.value = false;
      },
      onError: (e) {
        isScanning.value = false;
      },
    );
  }

  void connectToDevice(String deviceId) async {
    scanSub?.cancel();
    isConnecting.value = true;
    try {
      await _establishConnection(deviceId);
      debugPrint("I want to store thisssss: $deviceId");
      connectedDeviceId.value = deviceId;
    } catch (e) {
      debugPrint("Error from state file while connecting: $e");
    } finally {
      isConnecting.value = false;
    }
  }

  void disconnect(String deviceId) async {
    await _disconnectDevice(deviceId);
  }

  void discoverServicesAndChar(String deviceId) async {
    //cannot request services if device mismatches
    if (connectedDeviceId.value != deviceId) return;

    try {
      isDiscoveringServices.value = true;

      servicesList.value = await _discoverServices(deviceId);
      debugPrint("Services: ${servicesList.length}");
    } catch (e) {
      debugPrint("Error from state while Discovering Services: $e");
    } finally {
      isDiscoveringServices.value = false;
    }
  }

  void getCharacteristics(String deviceId, serviceId, charId) async {
    //cancel if already listening
    charSub?.cancel();

    final dataStream = await _subscribeCharacteristic(
      deviceId,
      serviceId,
      charId,
    );

    charSub = dataStream.listen(
      (data) {
        debugPrint("Characteristic Data: $data");
        characteristicsData.value = data;
      },
      onError: (e) {
        debugPrint("Error from state while listening to characteristic: $e");
      },
    );
  }

  void sendCommand(String deviceId, serviceId, charId) async{
    final command = "measure\n";
    //converting the command into code units so that it becomes a List of integers
    await _writeToDevice(deviceId, serviceId, charId, command.codeUnits);

  }

}
