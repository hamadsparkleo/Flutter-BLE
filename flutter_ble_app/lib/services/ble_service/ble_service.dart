import 'dart:io';

import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BleService {
  //Calling BLE functions and returning responses.

  Stream<List<ScanResult>> scan() {
    //first stop all scans to avoid duplicate scan
    FlutterBluePlus.stopScan();

    FlutterBluePlus.startScan(continuousUpdates: true); //no timeout, continuous scan
    return FlutterBluePlus.scanResults;
  }

  Future<BluetoothDevice> connectAndRequestMtu(BluetoothDevice device) async {
    //check id already connected
    if (device.isConnected) {
      return device;
    }

    //timeout specifies the time it will wait for device to connect, if not then cancel
    await device.connect(
      license: License.free,
      timeout: const Duration(seconds: 10),
      autoConnect: false,
    );

    if (Platform.isAndroid) {
      await Future.delayed(const Duration(milliseconds: 500), () async {
        await device.requestMtu(512);
      });
    }
    return device;
  }

  Future<void> disconnect(BluetoothDevice device) async {
    if(device.isConnected){
      await device.disconnect();
    }
  }


  Future<List<BluetoothService>> discoverServices(BluetoothDevice device) {
    return device.discoverServices();
  }

  Future<Stream<List<int>>> subscribe(
    String deviceId,
    serviceId,
    charId,
  ) async {
    final char = BluetoothCharacteristic(
      remoteId: DeviceIdentifier(deviceId),
      serviceUuid: Guid(serviceId),
      characteristicUuid: Guid(charId),
    );
    await char.setNotifyValue(true);
    return char.lastValueStream;
  }

  Future<void> write(String deviceId, String serviceId, String charId, List<int> value) async{
    final characteristic = BluetoothCharacteristic(remoteId: DeviceIdentifier(deviceId), serviceUuid: Guid(serviceId), characteristicUuid: Guid(charId));
    
     if(characteristic.properties.write || characteristic.properties.writeWithoutResponse){
      await characteristic.write(
          value,
          withoutResponse: true,
      );

    }else{
      throw Exception("Error: Characteristic does not support write operation !!!");
    }}
}
