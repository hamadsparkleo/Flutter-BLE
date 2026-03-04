import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_char_entity.dart';

class BleServiceEntity {
  final String uuid;
  final List<BleCharacteristicEntity> characteristics;

  BleServiceEntity(this.uuid, this.characteristics);
}