import 'package:flutter/material.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_char_entity.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/characteristics_page.dart';

class ServiceTile extends StatelessWidget {

  final String serviceUuid;
  final List<BleCharacteristicEntity> characteristics;
  final VoidCallback onExplore;

  const ServiceTile({super.key, required this.serviceUuid, required this.characteristics, required this.onExplore});

  @override
  Widget build(BuildContext context) {
     return Padding(
       padding: const EdgeInsets.symmetric(vertical: 10.0),
       child: ListTile(
        title: Text(
          serviceUuid,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),

        trailing: ElevatedButton(
          onPressed: onExplore,
          child: Text("Explore", style: TextStyle(color: Colors.white),),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            elevation: 2,
          ),
        ),
           ),
     );
  }
}
