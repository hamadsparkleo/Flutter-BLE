import 'package:flutter/material.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/scan_page.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/services_page.dart';
import 'package:get/get.dart';

class ConnectedDevicePage extends GetView<BleController> {
  const ConnectedDevicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(
              "Connected device id is: ${controller.connectedDeviceId}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              controller.discoverServicesAndChar(
                controller.connectedDeviceId.toString(),
              );
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ServicesPage()),
              );
            },
            child: const Text("See Services"),
          ),

          SizedBox(height: 100),
          ElevatedButton(
            onPressed: () {
              //disconnect device
              controller.disconnect(controller.connectedDeviceId.value.toString());

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => ScanPage()),
              );
            },
            child: const Text("Disconnect Device"),
          ),
        ],
      ),
    );
  }
}
