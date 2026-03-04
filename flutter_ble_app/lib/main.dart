import 'package:flutter/material.dart';
import 'package:flutter_ble_app/core/di/ble_bindings.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/pages/scan_page.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialBinding: BleBindings(),
      home: const ScanPage(),
    );
  }
}

