enum CitizenReportStatus {
  received,
  assigned,
  inProgress,
  resolved,
}

extension CitizenReportStatusDetails on CitizenReportStatus {
  String get label => switch (this) {
        CitizenReportStatus.received => 'Received',
        CitizenReportStatus.assigned => 'Assigned',
        CitizenReportStatus.inProgress => 'In progress',
        CitizenReportStatus.resolved => 'Resolved',
      };

  int get progressIndex => switch (this) {
        CitizenReportStatus.received => 0,
        CitizenReportStatus.assigned => 1,
        CitizenReportStatus.inProgress => 2,
        CitizenReportStatus.resolved => 3,
      };
}

class CitizenReport {
  const CitizenReport({
    required this.id,
    required this.junctionName,
    required this.signalId,
    required this.location,
    required this.issue,
    required this.details,
    required this.reportedAt,
    this.photoName,
    this.latitude,
    this.longitude,
    required this.status,
    required this.lastUpdated,
  });

  final String id;
  final String junctionName;
  final String signalId;
  final String location;
  final String issue;
  final String details;
  final DateTime reportedAt;
  final String? photoName;
  final double? latitude;
  final double? longitude;
  final CitizenReportStatus status;
  final String lastUpdated;
}
