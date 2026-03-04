import 'package:flutter/material.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/connected_device_page.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/services_page.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/widgets/device_tile.dart';
import 'package:get/get.dart';

class ScanPage extends GetView<BleController> {
  const ScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BLE Devices"), centerTitle: true),


      body: Obx(() {
      final devices = controller.scannedDevices;
      final isScanning = controller.isScanning.value;

      if (!isScanning) {
        return Center(
          child: SizedBox(
            height: 60,
            width: 300,
            child: ElevatedButton(
              onPressed: controller.scanDevices,
              child: const Text(
                "Scan Now",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black
              ),
            ),
          ),
        );
      }

      if (devices.isEmpty) {
        return const Center(
          child: CircularProgressIndicator(color: Colors.black),
        );
      }




      return ListView.builder(
        itemCount: devices.length,
        itemBuilder: (context, index) {
          final currentDevice = devices[index];
          return DeviceTile(
            deviceName: currentDevice.deviceName,
            rssi: currentDevice.rssi.toString(),
            onButtonClick: () {
              controller.connectToDevice(currentDevice.deviceId);
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ConnectedDevicePage()));
            },
          );
        },
      );
    }),
    );
  }
}
