enum MaintenanceTaskStatus {
  pending,
  inProgress,
  completed,
}

extension MaintenanceTaskStatusDetails on MaintenanceTaskStatus {
  String get label => switch (this) {
        MaintenanceTaskStatus.pending => 'Pending',
        MaintenanceTaskStatus.inProgress => 'In progress',
        MaintenanceTaskStatus.completed => 'Completed',
      };
}

enum MaintenanceTaskPriority {
  urgent,
  high,
  standard,
}

extension MaintenanceTaskPriorityDetails on MaintenanceTaskPriority {
  String get label => switch (this) {
        MaintenanceTaskPriority.urgent => 'Urgent',
        MaintenanceTaskPriority.high => 'High priority',
        MaintenanceTaskPriority.standard => 'Standard',
      };
}

class MaintenanceTask {
  const MaintenanceTask({
    required this.id,
    required this.junctionName,
    required this.signalId,
    required this.faultType,
    required this.location,
    required this.reportedAt,
    required this.dueAt,
    required this.status,
    required this.priority,
    required this.description,
    required this.authorityRemarks,
    required this.photoName,
  });

  final String id;
  final String junctionName;
  final String signalId;
  final String faultType;
  final String location;
  final DateTime reportedAt;
  final DateTime dueAt;
  final MaintenanceTaskStatus status;
  final MaintenanceTaskPriority priority;
  final String description;
  final String authorityRemarks;
  final String photoName;
}
