import '../models/authority_report.dart';

abstract final class AuthorityDummyData {
  static const monthlyReportCounts = <MonthlyReportCount>[
    MonthlyReportCount(month: 'Jul', count: 16),
    MonthlyReportCount(month: 'Aug', count: 20),
    MonthlyReportCount(month: 'Sep', count: 18),
    MonthlyReportCount(month: 'Oct', count: 24),
    MonthlyReportCount(month: 'Nov', count: 27),
    MonthlyReportCount(month: 'Dec', count: 32),
  ];

  static const statusCounts = <AuthorityStatusCount>[
    AuthorityStatusCount(status: AuthorityReportStatus.submitted, count: 12),
    AuthorityStatusCount(status: AuthorityReportStatus.underReview, count: 15),
    AuthorityStatusCount(status: AuthorityReportStatus.verified, count: 17),
    AuthorityStatusCount(status: AuthorityReportStatus.assigned, count: 21),
    AuthorityStatusCount(status: AuthorityReportStatus.inProgress, count: 29),
    AuthorityStatusCount(status: AuthorityReportStatus.resolved, count: 43),
  ];

  static int get totalReports =>
      statusCounts.fold(0, (total, item) => total + item.count);

  static int countFor(AuthorityReportStatus status) {
    return statusCounts
        .firstWhere((item) => item.status == status)
        .count;
  }

  static final recentReports = <AuthorityReport>[
    AuthorityReport(
      id: 'SS-2412',
      junctionName: 'Cedar Avenue & 8th Street',
      district: 'North District',
      faultType: 'Signal stuck on red',
      reportedAt: DateTime(2026, 12, 31, 8, 15),
      status: AuthorityReportStatus.underReview,
    ),
    AuthorityReport(
      id: 'SS-2411',
      junctionName: 'Union Boulevard & Pine Street',
      district: 'Central District',
      faultType: 'Signal light not working',
      reportedAt: DateTime(2026, 12, 31, 7, 40),
      status: AuthorityReportStatus.verified,
    ),
    AuthorityReport(
      id: 'SS-2410',
      junctionName: 'Harbor Road & 2nd Avenue',
      district: 'Harbor District',
      faultType: 'Pedestrian signal outage',
      reportedAt: DateTime(2026, 12, 30, 18, 20),
      status: AuthorityReportStatus.assigned,
    ),
    AuthorityReport(
      id: 'SS-2409',
      junctionName: 'Westlake Drive & Birch Road',
      district: 'West District',
      faultType: 'Signal timing issue',
      reportedAt: DateTime(2026, 12, 30, 15, 5),
      status: AuthorityReportStatus.inProgress,
    ),
    AuthorityReport(
      id: 'SS-2408',
      junctionName: 'Market Street & 9th Avenue',
      district: 'Central District',
      faultType: 'Damaged signal controller',
      reportedAt: DateTime(2026, 12, 30, 12, 45),
      status: AuthorityReportStatus.resolved,
    ),
    AuthorityReport(
      id: 'SS-2407',
      junctionName: 'Park Avenue & Willow Street',
      district: 'East District',
      faultType: 'Signal light not working',
      reportedAt: DateTime(2026, 12, 29, 17, 20),
      status: AuthorityReportStatus.submitted,
    ),
    AuthorityReport(
      id: 'SS-2406',
      junctionName: 'Riverside Road & Main Street',
      district: 'Riverside District',
      faultType: 'Signal stuck on red',
      reportedAt: DateTime(2026, 12, 29, 13, 15),
      status: AuthorityReportStatus.assigned,
    ),
    AuthorityReport(
      id: 'SS-2405',
      junctionName: 'Elm Street & 4th Avenue',
      district: 'South District',
      faultType: 'Signal timing issue',
      reportedAt: DateTime(2026, 12, 28, 11, 10),
      status: AuthorityReportStatus.resolved,
    ),
  ];
}
