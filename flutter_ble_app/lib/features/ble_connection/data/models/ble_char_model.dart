import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_char_entity.dart';

class BleCharacteristicModel extends BleCharacteristicEntity{
  BleCharacteristicModel({required super.uuid, required super.canRead, required super.canWrite, required super.canNotify});
}