import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class DataDisplayPage extends GetView<BleController> {
  const DataDisplayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Characteristic Data"),
        centerTitle: true,
      ),
      body: Obx((){
        if(controller.characteristicsData.isEmpty){
          return Center(
            child: Text("No data provided by this characteristic",
              style: TextStyle(
                fontSize: 16,
                color: Colors.red
              ),),
          );
        }
        return Center(
          child: Text("Raw Data: ${controller.characteristicsData.join(",")}",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),),
        );
      }),
    );
  }
}
