import 'package:flutter/material.dart';

class CharTile extends StatelessWidget {
  final String charUuid;
  final bool readStatus;
  final bool writeStatus;
  final bool notifyStatus;
  final VoidCallback onSubscribe;
  const CharTile({super.key, required this.charUuid, required this.onSubscribe, required this.readStatus, required this.writeStatus, required this.notifyStatus});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: ListTile(
        title: Text(charUuid, style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),),
        subtitle: Text(
          "Read: ${readStatus} | "
              "Write: ${writeStatus} | "
              "Notify: ${notifyStatus}",
        ),
        trailing: ElevatedButton(
          onPressed: onSubscribe,
          child: Text("Subscribe", style: TextStyle(color: Colors.white),),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            elevation: 2,
          ),
        ),
      ),
    );
  }
}
