class BleCharacteristicEntity {
  final String uuid;
  final bool canRead;
  final bool canWrite;
  final bool canNotify;

  BleCharacteristicEntity({
    required this.uuid,
    required this.canRead,
    required this.canWrite,
    required this.canNotify,
  });
}