import '../models/maintenance_task.dart';

abstract final class MaintenanceDummyData {
  static final tasks = <MaintenanceTask>[
    MaintenanceTask(
      id: 'MT-4108',
      junctionName: 'Cedar Avenue & 8th Street',
      signalId: 'SIG-2412',
      faultType: 'Signal stuck on red',
      location: '120 Cedar Avenue, North District',
      reportedAt: DateTime(2026, 12, 31, 8, 15),
      dueAt: DateTime(2026, 12, 31, 16),
      status: MaintenanceTaskStatus.pending,
      priority: MaintenanceTaskPriority.urgent,
      description:
          'The northbound signal remains red after cross traffic clears.',
      authorityRemarks:
          'Prioritize this junction during peak traffic and inspect the controller sequence.',
      photoName: 'cedar-8th-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4107',
      junctionName: 'Harbor Road & 2nd Avenue',
      signalId: 'SIG-2410',
      faultType: 'Pedestrian signal outage',
      location: 'Harbor District',
      reportedAt: DateTime(2026, 12, 30, 18, 20),
      dueAt: DateTime(2027, 1, 1, 12),
      status: MaintenanceTaskStatus.pending,
      priority: MaintenanceTaskPriority.high,
      description:
          'The pedestrian walk indicator does not illuminate when requested.',
      authorityRemarks:
          'Verify the indicator and crossing-button circuit before replacing parts.',
      photoName: 'harbor-2nd-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4106',
      junctionName: 'Park Avenue & Willow Street',
      signalId: 'SIG-2407',
      faultType: 'Signal light not working',
      location: 'East District',
      reportedAt: DateTime(2026, 12, 29, 17, 20),
      dueAt: DateTime(2027, 1, 2, 17),
      status: MaintenanceTaskStatus.pending,
      priority: MaintenanceTaskPriority.standard,
      description: 'The southbound red signal lamp is not visible.',
      authorityRemarks:
          'Check lamp power and wiring, then replace the lamp if needed.',
      photoName: 'park-willow-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4105',
      junctionName: 'Westlake Drive & Birch Road',
      signalId: 'SIG-2409',
      faultType: 'Signal timing issue',
      location: 'West District',
      reportedAt: DateTime(2026, 12, 30, 15, 5),
      dueAt: DateTime(2026, 12, 31, 18),
      status: MaintenanceTaskStatus.inProgress,
      priority: MaintenanceTaskPriority.high,
      description:
          'The green interval appears shorter than the posted cycle.',
      authorityRemarks:
          'Confirm the timing plan with the authority before applying changes.',
      photoName: 'westlake-birch-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4104',
      junctionName: 'Riverside Road & Main Street',
      signalId: 'SIG-2406',
      faultType: 'Signal stuck on red',
      location: 'Riverside District',
      reportedAt: DateTime(2026, 12, 29, 13, 15),
      dueAt: DateTime(2026, 12, 31, 17),
      status: MaintenanceTaskStatus.inProgress,
      priority: MaintenanceTaskPriority.urgent,
      description:
          'The eastbound light has remained red through multiple cycles.',
      authorityRemarks:
          'Inspect the relay and record the signal cycle after the repair.',
      photoName: 'riverside-main-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4103',
      junctionName: 'Market Street & 9th Avenue',
      signalId: 'SIG-2408',
      faultType: 'Damaged signal controller',
      location: 'Central District',
      reportedAt: DateTime(2026, 12, 30, 12, 45),
      dueAt: DateTime(2026, 12, 31, 10),
      status: MaintenanceTaskStatus.completed,
      priority: MaintenanceTaskPriority.high,
      description:
          'Controller cabinet damage interrupted normal signal timing.',
      authorityRemarks:
          'Repair is complete; confirm the cabinet is secure during the final check.',
      photoName: 'market-9th-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4102',
      junctionName: 'Elm Street & 4th Avenue',
      signalId: 'SIG-2405',
      faultType: 'Signal timing issue',
      location: 'South District',
      reportedAt: DateTime(2026, 12, 28, 11, 10),
      dueAt: DateTime(2026, 12, 30, 17),
      status: MaintenanceTaskStatus.completed,
      priority: MaintenanceTaskPriority.standard,
      description: 'The signal cycle was adjusted and tested.',
      authorityRemarks:
          'Please retain the updated timing plan with the maintenance record.',
      photoName: 'elm-4th-signal.jpg',
    ),
    MaintenanceTask(
      id: 'MT-4101',
      junctionName: 'Union Boulevard & Pine Street',
      signalId: 'SIG-2411',
      faultType: 'Signal light not working',
      location: 'Central District',
      reportedAt: DateTime(2026, 12, 27, 9, 40),
      dueAt: DateTime(2026, 12, 29, 16),
      status: MaintenanceTaskStatus.completed,
      priority: MaintenanceTaskPriority.high,
      description:
          'The signal head was replaced and operation confirmed at the junction.',
      authorityRemarks:
          'The authority confirmed normal operation after the field test.',
      photoName: 'union-pine-signal.jpg',
    ),
  ];

  static int countFor(MaintenanceTaskStatus status) {
    return tasks.where((task) => task.status == status).length;
  }
}
