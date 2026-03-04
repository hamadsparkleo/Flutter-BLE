import 'dart:io';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:geolocator/geolocator.dart';

Future<bool> ensureBlePermissions() async {
  if (!Platform.isAndroid) return true; //when iOS

  // 1️⃣ Check permissions
  final permissions = [
    Permission.bluetoothScan,
    Permission.bluetoothConnect,
    Permission.locationWhenInUse,
  ];

  final statuses = await permissions.request();

  for (final status in statuses.values) {
    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    if (!status.isGranted) {
      return false;
    }
  }

  // 2️⃣ Check Bluetooth ON
  final isBluetoothOn = await FlutterBluePlus.adapterState.first ==
      BluetoothAdapterState.on;

  if (!isBluetoothOn) {
    return false;
  }

  // 3️⃣ Check Location Service ON
  final isLocationOn = await Geolocator.isLocationServiceEnabled();
  if (!isLocationOn) {
    return false;
  }

  return true;
}