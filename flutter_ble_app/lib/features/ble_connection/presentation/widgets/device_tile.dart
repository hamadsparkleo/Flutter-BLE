import 'package:flutter/material.dart';

class DeviceTile extends StatelessWidget {
  final String deviceName;
  final String rssi;
  final VoidCallback onButtonClick;

  const DeviceTile({
    super.key,
    required this.deviceName,
    required this.rssi,
    required this.onButtonClick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: ListTile(
        title: Text(
          deviceName,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        subtitle: Text(
          "RSSI: $rssi",
          style: TextStyle(
            fontSize: 14,
            fontStyle: FontStyle.italic,
            color: Colors.black,
          ),
        ),
        trailing: ElevatedButton(
          onPressed: onButtonClick,
          child: Text("Connect",
            style: TextStyle(
              color: Colors.white
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            elevation: 2,
          ),
        ),
      ),
    );
  }
}
