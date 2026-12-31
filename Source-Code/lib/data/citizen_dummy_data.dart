import '../models/citizen_report.dart';

abstract final class CitizenDummyData {
  static const _timelineStages = [
    'Submitted',
    'Under review',
    'Verified',
    'Assigned',
    'In progress',
    'Resolved',
  ];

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

  static final _reportTimelines = <String, List<ReportTimelineEntry>>{
    'SS-2041': [
      ReportTimelineEntry(
        stage: 'Submitted',
        date: DateTime(2026, 12, 29, 8, 15),
        remarks: 'Citizen submitted the signal issue with a sample photo.',
      ),
      ReportTimelineEntry(
        stage: 'Under review',
        date: DateTime(2026, 12, 29, 9, 5),
        remarks: 'Traffic authority started reviewing the report.',
      ),
      ReportTimelineEntry(
        stage: 'Verified',
        date: DateTime(2026, 12, 29, 11, 40),
        remarks: 'Junction details and signal ID were confirmed.',
      ),
      ReportTimelineEntry(
        stage: 'Assigned',
        date: DateTime(2026, 12, 30, 10, 20),
        remarks: 'A maintenance crew was assigned for inspection.',
      ),
      ReportTimelineEntry(
        stage: 'In progress',
        date: DateTime(2026, 12, 31, 10, 15),
        remarks: 'Technician is inspecting the controller and signal lamps.',
      ),
      ReportTimelineEntry(
        stage: 'Resolved',
        remarks: 'The signal repair and final safety check are pending.',
      ),
    ],
    'SS-2038': [
      ReportTimelineEntry(
        stage: 'Submitted',
        date: DateTime(2026, 12, 27, 9, 30),
        remarks: 'Citizen reported a signal stuck on red.',
      ),
      ReportTimelineEntry(
        stage: 'Under review',
        date: DateTime(2026, 12, 27, 11, 0),
        remarks: 'Traffic authority reviewed the submitted details.',
      ),
      ReportTimelineEntry(
        stage: 'Verified',
        date: DateTime(2026, 12, 28, 8, 20),
        remarks: 'The reported junction and signal were verified.',
      ),
      ReportTimelineEntry(
        stage: 'Assigned',
        date: DateTime(2026, 12, 30, 13, 15),
        remarks: 'A maintenance crew was assigned to investigate.',
      ),
      ReportTimelineEntry(
        stage: 'In progress',
        remarks: 'Work will begin after the assigned crew inspects the signal.',
      ),
      ReportTimelineEntry(
        stage: 'Resolved',
        remarks: 'The repair and final safety check are pending.',
      ),
    ],
    'SS-2019': [
      ReportTimelineEntry(
        stage: 'Submitted',
        date: DateTime(2026, 12, 24, 10, 15),
        remarks: 'Citizen reported an unusual signal cycle.',
      ),
      ReportTimelineEntry(
        stage: 'Under review',
        date: DateTime(2026, 12, 24, 15, 10),
        remarks: 'Traffic authority reviewed the timing concern.',
      ),
      ReportTimelineEntry(
        stage: 'Verified',
        date: DateTime(2026, 12, 25, 9, 5),
        remarks: 'The signal timing issue was confirmed.',
      ),
      ReportTimelineEntry(
        stage: 'Assigned',
        date: DateTime(2026, 12, 26, 11, 20),
        remarks: 'A maintenance crew was assigned to the junction.',
      ),
      ReportTimelineEntry(
        stage: 'In progress',
        date: DateTime(2026, 12, 27, 8, 45),
        remarks: 'The team adjusted and tested the signal timing.',
      ),
      ReportTimelineEntry(
        stage: 'Resolved',
        date: DateTime(2026, 12, 28, 14, 30),
        remarks: 'Signal operation was restored and verified.',
      ),
    ],
  };

  static List<ReportTimelineEntry> timelineFor(CitizenReport report) {
    final sampleTimeline = _reportTimelines[report.id];
    if (sampleTimeline != null) return sampleTimeline;

    return List.generate(
      _timelineStages.length,
      (index) => ReportTimelineEntry(
        stage: _timelineStages[index],
        date: index == 0 ? report.reportedAt : null,
        remarks: index == 0
            ? report.details
            : 'Waiting for the previous stage to be completed.',
      ),
    );
  }
}
