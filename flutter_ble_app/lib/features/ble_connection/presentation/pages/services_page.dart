import 'package:flutter/material.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/widgets/service_tile.dart';
import 'package:get/get.dart';

import 'characteristics_page.dart';

class ServicesPage extends GetView<BleController> {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final deviceId = controller.connectedDeviceId;

        final services = controller.servicesList;

        if (controller.isDiscoveringServices.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.black),
          );
        }

        return Padding(
          padding: const EdgeInsets.only(top: 50),
          child: ListView.builder(
            itemCount: services.length,
            itemBuilder: (context, index) {
              final currentService = services[index];
              return ServiceTile(
                serviceUuid: currentService.uuid,
                characteristics: currentService.characteristics,
                onExplore: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CharacteristicsPage(
                        characteristicsList: currentService.characteristics,
                        serviceId: currentService.uuid,
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      }),
    );
  }
}
