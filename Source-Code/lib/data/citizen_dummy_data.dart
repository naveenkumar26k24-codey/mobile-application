import '../models/citizen_report.dart';

abstract final class CitizenDummyData {
  static final reports = <CitizenReport>[
    CitizenReport(
      id: 'SS-2041',
      junctionName: 'Oak Street & 5th Avenue',
      signalId: 'SIG-1042',
      location: 'North District, Riverton',
      issue: 'Signal light not working',
      details: 'The northbound light is not turning green.',
      reportedAt: DateTime(2026, 12, 29),
      status: CitizenReportStatus.inProgress,
      lastUpdated: 'Updated 2 hours ago',
    ),
    CitizenReport(
      id: 'SS-2038',
      junctionName: 'Riverside Road & Main Street',
      signalId: 'SIG-0875',
      location: 'Riverside Quarter, Riverton',
      issue: 'Signal stuck on red',
      details: 'Reported by a nearby resident.',
      reportedAt: DateTime(2026, 12, 27),
      status: CitizenReportStatus.assigned,
      lastUpdated: 'Updated yesterday',
    ),
    CitizenReport(
      id: 'SS-2019',
      junctionName: 'Pine Street & Market Road',
      signalId: 'SIG-0916',
      location: 'Market Ward, Riverton',
      issue: 'Signal timing issue',
      details: 'Signal cycle is shorter than usual.',
      reportedAt: DateTime(2026, 12, 24),
      status: CitizenReportStatus.resolved,
      lastUpdated: 'Resolved 3 days ago',
    ),
  ];
}
