enum AuthorityReportStatus {
  submitted,
  underReview,
  verified,
  assigned,
  inProgress,
  resolved,
  rejected,
}

extension AuthorityReportStatusDetails on AuthorityReportStatus {
  String get label => switch (this) {
        AuthorityReportStatus.submitted => 'Submitted',
        AuthorityReportStatus.underReview => 'Under review',
        AuthorityReportStatus.verified => 'Verified',
        AuthorityReportStatus.assigned => 'Assigned',
        AuthorityReportStatus.inProgress => 'In progress',
        AuthorityReportStatus.resolved => 'Resolved',
        AuthorityReportStatus.rejected => 'Rejected',
      };

  bool get canBeReviewed =>
      this == AuthorityReportStatus.submitted ||
      this == AuthorityReportStatus.underReview;
}

class AuthorityReport {
  const AuthorityReport({
    required this.id,
    required this.junctionName,
    required this.district,
    required this.location,
    required this.faultType,
    required this.signalId,
    required this.details,
    required this.reportedAt,
    required this.status,
    this.photoName,
    this.reviewRemarks,
  });

  final String id;
  final String junctionName;
  final String district;
  final String location;
  final String faultType;
  final String signalId;
  final String details;
  final DateTime reportedAt;
  final AuthorityReportStatus status;
  final String? photoName;
  final String? reviewRemarks;

  AuthorityReport copyWith({
    AuthorityReportStatus? status,
    String? reviewRemarks,
  }) {
    return AuthorityReport(
      id: id,
      junctionName: junctionName,
      district: district,
      location: location,
      faultType: faultType,
      signalId: signalId,
      details: details,
      reportedAt: reportedAt,
      status: status ?? this.status,
      photoName: photoName,
      reviewRemarks: reviewRemarks ?? this.reviewRemarks,
    );
  }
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
