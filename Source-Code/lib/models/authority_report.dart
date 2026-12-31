enum AuthorityReportStatus {
  submitted,
  underReview,
  verified,
  assigned,
  inProgress,
  resolved,
}

extension AuthorityReportStatusDetails on AuthorityReportStatus {
  String get label => switch (this) {
        AuthorityReportStatus.submitted => 'Submitted',
        AuthorityReportStatus.underReview => 'Under review',
        AuthorityReportStatus.verified => 'Verified',
        AuthorityReportStatus.assigned => 'Assigned',
        AuthorityReportStatus.inProgress => 'In progress',
        AuthorityReportStatus.resolved => 'Resolved',
      };
}

class AuthorityReport {
  const AuthorityReport({
    required this.id,
    required this.junctionName,
    required this.district,
    required this.faultType,
    required this.signalId,
    required this.details,
    required this.reportedAt,
    required this.status,
    this.photoName,
  });

  final String id;
  final String junctionName;
  final String district;
  final String faultType;
  final String signalId;
  final String details;
  final DateTime reportedAt;
  final AuthorityReportStatus status;
  final String? photoName;
}

class MonthlyReportCount {
  const MonthlyReportCount({
    required this.month,
    required this.count,
  });

  final String month;
  final int count;
}

class AuthorityStatusCount {
  const AuthorityStatusCount({
    required this.status,
    required this.count,
  });

  final AuthorityReportStatus status;
  final int count;
}
