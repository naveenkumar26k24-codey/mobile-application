import '../models/citizen_report.dart';

abstract final class CitizenDummyData {
  static const reports = <CitizenReport>[
    CitizenReport(
      id: 'SS-2041',
      location: 'Oak Street & 5th Avenue',
      issue: 'Signal light not working',
      details: 'The northbound light is not turning green.',
      status: CitizenReportStatus.inProgress,
      lastUpdated: 'Updated 2 hours ago',
    ),
    CitizenReport(
      id: 'SS-2038',
      location: 'Riverside Road & Main Street',
      issue: 'Signal stuck on red',
      details: 'Reported by a nearby resident.',
      status: CitizenReportStatus.assigned,
      lastUpdated: 'Updated yesterday',
    ),
    CitizenReport(
      id: 'SS-2019',
      location: 'Pine Street & Market Road',
      issue: 'Signal timing issue',
      details: 'Signal cycle is shorter than usual.',
      status: CitizenReportStatus.resolved,
      lastUpdated: 'Resolved 3 days ago',
    ),
  ];
}
