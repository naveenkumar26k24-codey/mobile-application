enum DeviceKind {
  sensor,
  gateway,
  tracker,
  beacon,
}

class DeviceModel {
  const DeviceModel({
    required this.id,
    required this.name,
    required this.kind,
    required this.status,
    required this.signalDbm,
    required this.isOnline,
  });

  final String id;
  final String name;
  final DeviceKind kind;
  final String status;
  final int signalDbm;
  final bool isOnline;

  String get signalLabel => '$signalDbm dBm';
}
