import '../models/device_model.dart';
import '../models/metric_model.dart';

abstract final class SignalSyncDummyData {
  static const devices = <DeviceModel>[
    DeviceModel(
      id: 'sensor-living-room',
      name: 'Living room sensor',
      kind: DeviceKind.sensor,
      status: 'Online',
      signalDbm: -42,
      isOnline: true,
    ),
    DeviceModel(
      id: 'gateway-office',
      name: 'Office gateway',
      kind: DeviceKind.gateway,
      status: 'Online',
      signalDbm: -58,
      isOnline: true,
    ),
    DeviceModel(
      id: 'tracker-bike',
      name: 'Bike tracker',
      kind: DeviceKind.tracker,
      status: 'Moving',
      signalDbm: -71,
      isOnline: true,
    ),
    DeviceModel(
      id: 'beacon-garage',
      name: 'Garage beacon',
      kind: DeviceKind.beacon,
      status: 'Last seen 18m ago',
      signalDbm: -86,
      isOnline: false,
    ),
  ];

  static const metrics = <MetricModel>[
    MetricModel(kind: MetricKind.uptime, label: 'Uptime', value: '99.8%'),
    MetricModel(kind: MetricKind.messages, label: 'Messages', value: '48.2k'),
    MetricModel(kind: MetricKind.latency, label: 'Latency', value: '24 ms'),
  ];

  static const signalHistory = <double>[
    0.72,
    0.68,
    0.76,
    0.61,
    0.70,
    0.55,
    0.64,
    0.48,
    0.52,
    0.38,
    0.45,
    0.32,
  ];
}
