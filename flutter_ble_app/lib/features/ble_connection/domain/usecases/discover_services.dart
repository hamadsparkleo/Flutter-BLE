import 'package:flutter_ble_app/features/ble_connection/domain/entities/ble_service_entity.dart';
import 'package:flutter_ble_app/features/ble_connection/domain/repositories/ble_repository.dart';

class DiscoverServices{
  final BleRepository bleRepository;

  DiscoverServices(this.bleRepository);

  Future<List<BleServiceEntity>> call(String deviceId) => bleRepository.discoverServices(deviceId);

}