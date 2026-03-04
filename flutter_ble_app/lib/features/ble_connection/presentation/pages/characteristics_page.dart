import 'package:flutter/material.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_char_entity.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/data_display_page.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/widgets/char_tile.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:get/get.dart';


class CharacteristicsPage extends GetView<BleController> {
  final List<BleCharacteristicEntity> characteristicsList;
  final String serviceId;
  const CharacteristicsPage({super.key, required this.characteristicsList, required this.serviceId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Characteristics"),
        centerTitle: true,
      ),
      body:
        characteristicsList.isEmpty?
           Center(child: Text("No characteristics found for this device"))

        :Padding(
          padding: const EdgeInsets.only(top: 50),
          child: ListView.builder(
            itemCount: characteristicsList.length,
            itemBuilder: (context, index) {
              final currentChar = characteristicsList[index];
              return CharTile(
                charUuid: currentChar.uuid,
                notifyStatus: currentChar.canNotify,
                readStatus: currentChar.canRead,
                writeStatus: currentChar.canWrite,
                onSubscribe: (){
                debugPrint("DEVICE ID::: ${controller.connectedDeviceId}");

                controller.sendCommand(controller.connectedDeviceId.toString(), serviceId, currentChar.uuid);

                controller.getCharacteristics(
                    controller.connectedDeviceId.toString(),
                    serviceId,
                    currentChar.uuid,
                );
                Navigator.push(context, MaterialPageRoute(builder: (context) => DataDisplayPage()));
              },);
            },
          ),
        ),

    );
  }
}
