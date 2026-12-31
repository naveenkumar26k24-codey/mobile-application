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
    AuthorityStatusCount(status: AuthorityReportStatus.rejected, count: 0),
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
      location: '120 Cedar Avenue, Riverton',
      faultType: 'Signal stuck on red',
      signalId: 'SIG-2412',
      details: 'The northbound signal remains red after the cross street clears.',
      reportedAt: DateTime(2026, 12, 31, 8, 15),
      status: AuthorityReportStatus.underReview,
      photoName: 'cedar-8th-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2411',
      junctionName: 'Union Boulevard & Pine Street',
      district: 'Central District',
      location: 'Union Boulevard near Pine Street, Riverton',
      faultType: 'Signal light not working',
      signalId: 'SIG-2411',
      details: 'The westbound signal head is dark during the active cycle.',
      reportedAt: DateTime(2026, 12, 31, 7, 40),
      status: AuthorityReportStatus.verified,
      photoName: 'union-pine-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2410',
      junctionName: 'Harbor Road & 2nd Avenue',
      district: 'Harbor District',
      location: 'Harbor Road at 2nd Avenue, Riverton',
      faultType: 'Pedestrian signal outage',
      signalId: 'SIG-2410',
      details: 'The pedestrian walk indicator does not illuminate.',
      reportedAt: DateTime(2026, 12, 30, 18, 20),
      status: AuthorityReportStatus.assigned,
      photoName: 'harbor-2nd-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2409',
      junctionName: 'Westlake Drive & Birch Road',
      district: 'West District',
      location: 'Westlake Drive by Birch Road, Riverton',
      faultType: 'Signal timing issue',
      signalId: 'SIG-2409',
      details: 'The green interval appears shorter than the posted cycle.',
      reportedAt: DateTime(2026, 12, 30, 15, 5),
      status: AuthorityReportStatus.inProgress,
      photoName: 'westlake-birch-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2408',
      junctionName: 'Market Street & 9th Avenue',
      district: 'Central District',
      location: 'Market Street at 9th Avenue, Riverton',
      faultType: 'Damaged signal controller',
      signalId: 'SIG-2408',
      details: 'Controller cabinet damage interrupted normal signal timing.',
      reportedAt: DateTime(2026, 12, 30, 12, 45),
      status: AuthorityReportStatus.resolved,
      photoName: 'market-9th-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2407',
      junctionName: 'Park Avenue & Willow Street',
      district: 'East District',
      location: 'Park Avenue near Willow Street, Riverton',
      faultType: 'Signal light not working',
      signalId: 'SIG-2407',
      details: 'The southbound red light is not visible at the junction.',
      reportedAt: DateTime(2026, 12, 29, 17, 20),
      status: AuthorityReportStatus.submitted,
      photoName: 'park-willow-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2406',
      junctionName: 'Riverside Road & Main Street',
      district: 'Riverside District',
      location: 'Riverside Road at Main Street, Riverton',
      faultType: 'Signal stuck on red',
      signalId: 'SIG-2406',
      details: 'The eastbound light has remained red through multiple cycles.',
      reportedAt: DateTime(2026, 12, 29, 13, 15),
      status: AuthorityReportStatus.assigned,
      photoName: 'riverside-main-signal.jpg',
    ),
    AuthorityReport(
      id: 'SS-2405',
      junctionName: 'Elm Street & 4th Avenue',
      district: 'South District',
      location: 'Elm Street at 4th Avenue, Riverton',
      faultType: 'Signal timing issue',
      signalId: 'SIG-2405',
      details: 'The signal cycle was adjusted and checked by the field team.',
      reportedAt: DateTime(2026, 12, 28, 11, 10),
      status: AuthorityReportStatus.resolved,
      photoName: 'elm-4th-signal.jpg',
    ),
  ];
}
