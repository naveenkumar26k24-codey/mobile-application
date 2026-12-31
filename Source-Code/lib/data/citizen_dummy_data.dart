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
      photoName: 'oak-street-signal.jpg',
      latitude: 37.7749,
      longitude: -122.4194,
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
      photoName: 'riverside-signal.jpg',
      latitude: 37.7752,
      longitude: -122.4188,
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
      photoName: 'market-road-signal.jpg',
      latitude: 37.7761,
      longitude: -122.4173,
      status: CitizenReportStatus.resolved,
      lastUpdated: 'Resolved 3 days ago',
    ),
  ];
}
