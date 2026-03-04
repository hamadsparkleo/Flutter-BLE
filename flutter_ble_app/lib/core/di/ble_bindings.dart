import 'package:flutter_ble_app/features/ble_connection/data/repositories_impl/ble_repository_impl.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/disconnect_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/discover_services.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/establish_connection.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/scan_device.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/subscribe_characteristic.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/usecases/write_to_device.dart';
import 'package:flutter_ble_app/features/ble_connection/presentation/controller/ble_controller.dart';
import 'package:flutter_ble_app/services/ble_service/ble_service.dart';
import 'package:get/get.dart';

class BleBindings extends Bindings{
  @override
  void dependencies() {

    Get.lazyPut(()=> BleService());

    Get.lazyPut<BleRepository>(()=> BleRepositoryImpl(Get.find()));

    Get.lazyPut(()=>EstablishConnection(Get.find()));

    Get.lazyPut(()=>ScanDevice(Get.find()));

    Get.lazyPut(()=>DiscoverServices(Get.find()));

    Get.lazyPut(()=>SubscribeCharacteristic(Get.find()));

    Get.lazyPut(()=>DisconnectDevice(Get.find()));

    Get.lazyPut(()=> WriteToDevice(Get.find()));

    Get.lazyPut(()=>BleController(Get.find(), Get.find(), Get.find(), Get.find(),Get.find() ,Get.find()));
  }

}