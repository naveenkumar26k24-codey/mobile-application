import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../data/citizen_dummy_data.dart';
import '../models/citizen_report.dart';
import '../models/report_location_selection.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/traffic_signal_illustration.dart';
import 'camera_capture_screen.dart';
import 'location_selection_screen.dart';

class CitizenDashboardScreen extends StatefulWidget {
  const CitizenDashboardScreen({super.key});

  @override
  State<CitizenDashboardScreen> createState() => _CitizenDashboardScreenState();
}

class _CitizenDashboardScreenState extends State<CitizenDashboardScreen> {
  int _selectedIndex = 0;
  late final List<CitizenReport> _reports = List.of(CitizenDummyData.reports);
  final List<_CitizenNotification> _notifications = [
    const _CitizenNotification(
      title: 'Repair work is underway',
      message: 'A team is working on your Oak Street report.',
      time: '2 hours ago',
    ),
    const _CitizenNotification(
      title: 'Your report was reviewed',
      message: 'A maintenance team has been assigned to your report.',
      time: 'Yesterday',
    ),
    const _CitizenNotification(
      title: 'Signal issue resolved',
      message: 'The issue at Pine Street & Market Road is fixed.',
      time: '3 days ago',
      isRead: true,
    ),
  ];

  int get _unreadCount =>
      _notifications.where((notification) => !notification.isRead).length;

  Future<void> _startReport() async {
    final report = await showDialog<CitizenReport>(
      context: context,
      builder: (_) => _NewReportDialog(
        nextId: 'SS-DEMO-${_reports.length + 1}',
      ),
    );
    if (report == null || !mounted) return;

    setState(() => _reports.insert(0, report));
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle_outline),
        title: const Text('Report submitted (demo)'),
        content: Text(
          '${report.id} was added to your local demo list. No report or photo was uploaded or sent to a service.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _openNotifications() => setState(() => _selectedIndex = 3);

  void _markNotificationRead(int index) {
    setState(() {
      _notifications[index] =
          _notifications[index].copyWith(isRead: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      _CitizenHomeTab(
        reports: _reports,
        unreadCount: _unreadCount,
        onReport: _startReport,
        onNotifications: _openNotifications,
        onOpenReports: () => setState(() => _selectedIndex = 1),
        onTrackReports: () => setState(() => _selectedIndex = 2),
      ),
      _MyReportsTab(
        reports: _reports,
        onReport: _startReport,
        onTrack: () => setState(() => _selectedIndex = 2),
      ),
      _TrackReportsTab(reports: _reports),
      _NotificationsTab(
        notifications: _notifications,
        onNotificationOpened: _markNotificationRead,
      ),
      const _CitizenProfileTab(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: IndexedStack(index: _selectedIndex, children: pages),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment_rounded),
            label: 'Reports',
          ),
          NavigationDestination(
            icon: Icon(Icons.location_searching_rounded),
            selectedIcon: Icon(Icons.my_location_rounded),
            label: 'Track',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_none_rounded),
            selectedIcon: Icon(Icons.notifications_rounded),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _CitizenHomeTab extends StatelessWidget {
  const _CitizenHomeTab({
    required this.reports,
    required this.unreadCount,
    required this.onReport,
    required this.onNotifications,
    required this.onOpenReports,
    required this.onTrackReports,
  });

  final List<CitizenReport> reports;
  final int unreadCount;
  final VoidCallback onReport;
  final VoidCallback onNotifications;
  final VoidCallback onOpenReports;
  final VoidCallback onTrackReports;

  @override
  Widget build(BuildContext context) {
    final openReports = reports
        .where((report) => report.status != CitizenReportStatus.resolved)
        .length;

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              foregroundColor:
                  Theme.of(context).colorScheme.onPrimaryContainer,
              child: const Icon(Icons.person_outline_rounded),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back,',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                  Text(
                    'Alex Morgan',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            _NotificationButton(
              count: unreadCount,
              onPressed: onNotifications,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xLarge),
        Text(
          'Let’s make our streets safer together.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.large),
        _ReportSignalCard(onPressed: onReport),
        const SizedBox(height: AppSpacing.xLarge),
        Row(
          children: [
            Expanded(
              child: _StatisticCard(
                label: 'My reports',
                value: '${reports.length}',
                icon: Icons.assignment_outlined,
                onTap: onOpenReports,
              ),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: _StatisticCard(
                label: 'Open reports',
                value: '$openReports',
                icon: Icons.route_outlined,
                onTap: onTrackReports,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xLarge),
        _SectionHeading(
          title: 'Recent reports',
          actionLabel: 'See all',
          onAction: onOpenReports,
        ),
        const SizedBox(height: AppSpacing.medium),
        if (reports.isEmpty)
          const _EmptyState(
            icon: Icons.assignment_outlined,
            title: 'No reports yet',
            message: 'Your submitted traffic signal reports will appear here.',
          )
        else
          ...reports.take(2).map(
                (report) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.small),
                  child: _ReportCard(
                    report: report,
                    onTap: onTrackReports,
                  ),
                ),
              ),
      ],
    );
  }
}

class _ReportSignalCard extends StatelessWidget {
  const _ReportSignalCard({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xLarge),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppTheme.primary, AppTheme.secondary],
        ),
        borderRadius: BorderRadius.circular(AppTheme.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.medium),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
            ),
            child: const Icon(
              Icons.add_road_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.large),
          Text(
            'See a signal problem?',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                ),
          ),
          const SizedBox(height: AppSpacing.xSmall),
          Text(
            'Help your community by reporting a faulty traffic signal.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.84),
                ),
          ),
          const SizedBox(height: AppSpacing.large),
          FilledButton.icon(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primary,
            ),
            icon: const Icon(Icons.add_location_alt_outlined),
            label: const Text('Report a traffic signal'),
          ),
        ],
      ),
    );
  }
}

class _StatisticCard extends StatelessWidget {
  const _StatisticCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                foregroundColor: colors.onSecondaryContainer,
                child: Icon(icon),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Text(
                      label,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MyReportsTab extends StatefulWidget {
  const _MyReportsTab({
    required this.reports,
    required this.onReport,
    required this.onTrack,
  });

  final List<CitizenReport> reports;
  final VoidCallback onReport;
  final VoidCallback onTrack;

  @override
  State<_MyReportsTab> createState() => _MyReportsTabState();
}

class _MyReportsTabState extends State<_MyReportsTab> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedIssue;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final issues = widget.reports.map((report) => report.issue).toSet().toList()
      ..sort();
    final query = _searchQuery.trim().toLowerCase();
    final filteredReports = widget.reports.where((report) {
      final matchesIssue =
          _selectedIssue == null || report.issue == _selectedIssue;
      final searchableText =
          '${report.id} ${report.junctionName} ${report.issue} ${report.signalId}'
              .toLowerCase();
      return matchesIssue && searchableText.contains(query);
    }).toList();

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        Text('My reports', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.small),
        Text(
          'Search and review the traffic signal issues you have reported.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.large),
        TextField(
          key: const ValueKey('my-reports-search'),
          controller: _searchController,
          onChanged: (value) => setState(() => _searchQuery = value),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: 'Search ID, junction, or fault',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _searchQuery.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _searchQuery = '');
                    },
                    icon: const Icon(Icons.close_rounded),
                  ),
          ),
        ),
        const SizedBox(height: AppSpacing.medium),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                key: const ValueKey('report-filter-all'),
                label: const Text('All faults'),
                selected: _selectedIssue == null,
                onSelected: (_) => setState(() => _selectedIssue = null),
              ),
              for (final issue in issues) ...[
                const SizedBox(width: AppSpacing.small),
                ChoiceChip(
                  key: ValueKey('report-filter-$issue'),
                  label: Text(issue),
                  selected: _selectedIssue == issue,
                  onSelected: (_) => setState(() => _selectedIssue = issue),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        FilledButton.icon(
          onPressed: widget.onReport,
          icon: const Icon(Icons.add_location_alt_outlined),
          label: const Text('Report a traffic signal'),
        ),
        const SizedBox(height: AppSpacing.large),
        if (widget.reports.isEmpty)
          const _EmptyState(
            icon: Icons.assignment_outlined,
            title: 'No reports yet',
            message: 'Start by reporting a traffic signal issue in your area.',
          )
        else if (filteredReports.isEmpty)
          const _EmptyState(
            icon: Icons.search_off_rounded,
            title: 'No matching reports',
            message: 'Try another search or choose a different fault type.',
          )
        else
          ...filteredReports.map(
            (report) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.medium),
              child: _MyReportCard(report: report, onTap: widget.onTrack),
            ),
          ),
      ],
    );
  }
}

class _MyReportCard extends StatelessWidget {
  const _MyReportCard({
    required this.report,
    required this.onTap,
  });

  final CitizenReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ReportPhotoThumbnail(report: report),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            report.id,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xSmall),
                        _ReportStatusChip(status: report.status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.junctionName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    Text(
                      report.issue,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.xSmall),
                        Text(
                          MaterialLocalizations.of(context)
                              .formatMediumDate(report.reportedAt),
                          style:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportPhotoThumbnail extends StatelessWidget {
  const _ReportPhotoThumbnail({required this.report});

  final CitizenReport report;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Semantics(
      key: ValueKey('report-photo-${report.id}'),
      image: true,
      label: report.photoName == null
          ? 'No photo attached'
          : 'Demo traffic-signal photo thumbnail for ${report.junctionName}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
        child: SizedBox(
          width: 72,
          height: 72,
          child: report.photoName == null
              ? ColoredBox(
                  color: colors.surfaceContainerHighest,
                  child: Icon(
                    Icons.add_a_photo_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                )
              : Stack(
                  fit: StackFit.expand,
                  children: [
                    CustomPaint(
                      painter: _ReportThumbnailPainter(colors: colors),
                    ),
                    Icon(
                      Icons.traffic_rounded,
                      size: 32,
                      color: colors.onPrimaryContainer,
                    ),
                    Positioned(
                      right: 4,
                      bottom: 4,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colors.surface.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 2,
                          ),
                          child: Text(
                            'DEMO',
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      fontSize: 8,
                                      fontWeight: FontWeight.w800,
                                    ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ReportThumbnailPainter extends CustomPainter {
  const _ReportThumbnailPainter({required this.colors});

  final ColorScheme colors;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = colors.primaryContainer,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.62, size.width, size.height * 0.38),
      Paint()..color = colors.secondary,
    );
    final roadPaint = Paint()
      ..color = colors.onSurface.withValues(alpha: 0.72)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(
        Offset(size.width * 0.12, size.height * 0.8),
        Offset(size.width * 0.38, size.height * 0.8),
        roadPaint,
      )
      ..drawLine(
        Offset(size.width * 0.64, size.height * 0.8),
        Offset(size.width * 0.88, size.height * 0.8),
        roadPaint,
      );
  }

  @override
  bool shouldRepaint(covariant _ReportThumbnailPainter oldDelegate) {
    return oldDelegate.colors != colors;
  }
}

class _TrackReportsTab extends StatelessWidget {
  const _TrackReportsTab({required this.reports});

  final List<CitizenReport> reports;

  @override
  Widget build(BuildContext context) {
    final activeReports = reports
        .where((report) => report.status != CitizenReportStatus.resolved)
        .toList();

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        Text('Track reports', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.small),
        Text(
          'Follow each report as it moves toward resolution.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.xLarge),
        if (activeReports.isEmpty)
          const _EmptyState(
            icon: Icons.location_searching_rounded,
            title: 'Nothing to track',
            message: 'New reports will show progress updates here.',
          )
        else
          ...activeReports.map(
            (report) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.large),
              child: _TrackingCard(report: report),
            ),
          ),
        if (reports.any(
          (report) => report.status == CitizenReportStatus.resolved,
        )) ...[
          const SizedBox(height: AppSpacing.small),
          Text(
            'Recently resolved',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.medium),
          ...reports
              .where((report) => report.status == CitizenReportStatus.resolved)
              .map(
                (report) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.medium),
                  child: _TrackingCard(report: report),
                ),
              ),
        ],
      ],
    );
  }
}

class _TrackingCard extends StatelessWidget {
  const _TrackingCard({required this.report});

  final CitizenReport report;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final currentStep = report.status.progressIndex;
    final timeline = CitizenDummyData.timelineFor(report);

    return Card(
      key: ValueKey('tracking-card-${report.id}'),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    report.id,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                _ReportStatusChip(status: report.status),
              ],
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(report.issue, style: Theme.of(context).textTheme.bodyLarge),
            Text(
              '${report.junctionName}  •  Signal ${report.signalId}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            Text(
              report.location,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('Report details', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xSmall),
            Text(report.details),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Reported ${MaterialLocalizations.of(context).formatMediumDate(report.reportedAt)}  •  ${report.lastUpdated}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: AppSpacing.large),
            Text(
              'Progress timeline',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: AppSpacing.medium),
            for (var index = 0; index < timeline.length; index++)
              _ProgressStep(
                entry: timeline[index],
                isComplete: index < currentStep,
                isCurrent: index == currentStep,
                isLast: index == timeline.length - 1,
              ),
          ],
        ),
      ),
    );
  }
}

class _ProgressStep extends StatelessWidget {
  const _ProgressStep({
    required this.entry,
    required this.isComplete,
    required this.isCurrent,
    required this.isLast,
  });

  final ReportTimelineEntry entry;
  final bool isComplete;
  final bool isCurrent;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color =
        isComplete || isCurrent ? colors.primary : colors.outlineVariant;
    final stateLabel =
        isComplete ? 'Completed' : isCurrent ? 'Current' : 'Upcoming';

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Icon(
                  isComplete
                      ? Icons.check_circle_rounded
                      : isCurrent
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                  size: 18,
                  color: color,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isComplete ? colors.primary : colors.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          entry.stage,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: isComplete || isCurrent
                                        ? FontWeight.w700
                                        : FontWeight.normal,
                                  ),
                        ),
                      ),
                      Text(
                        stateLabel,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: color,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    'Status date: ${entry.date == null ? 'Pending' : MaterialLocalizations.of(context).formatMediumDate(entry.date!)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    entry.remarks,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationsTab extends StatelessWidget {
  const _NotificationsTab({
    required this.notifications,
    required this.onNotificationOpened,
  });

  final List<_CitizenNotification> notifications;
  final ValueChanged<int> onNotificationOpened;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        Text('Notifications', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.small),
        Text(
          'Updates about the traffic signal reports you follow.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.large),
        ...List.generate(
          notifications.length,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
            child: _NotificationCard(
              notification: notifications[index],
              onTap: () => onNotificationOpened(index),
            ),
          ),
        ),
      ],
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({
    required this.count,
    required this.onPressed,
  });

  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Notifications',
      onPressed: onPressed,
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.notifications_none_rounded),
          if (count > 0)
            Positioned(
              top: -3,
              right: -3,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.error,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 1.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  final _CitizenNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      color: notification.isRead ? colors.surface : colors.primaryContainer,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: notification.isRead
              ? colors.surfaceContainerHighest
              : colors.primary,
          foregroundColor: notification.isRead
              ? colors.onSurfaceVariant
              : colors.onPrimary,
          child: const Icon(Icons.notifications_active_outlined),
        ),
        title: Text(notification.title),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xSmall),
          child: Text('${notification.message}\n${notification.time}'),
        ),
        isThreeLine: true,
        trailing: notification.isRead
            ? null
            : Icon(Icons.circle, size: 10, color: colors.primary),
      ),
    );
  }
}

class _CitizenProfileTab extends StatelessWidget {
  const _CitizenProfileTab();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        Text('My profile', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: AppSpacing.large),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xLarge),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                  child: const Icon(Icons.person_rounded, size: 32),
                ),
                const SizedBox(width: AppSpacing.large),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Alex Morgan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xSmall),
                      Text('alex.morgan@example.com'),
                    ],
                  ),
                ),
                Icon(Icons.verified_user_outlined, color: colors.primary),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        Card(
          child: Column(
            children: const [
              ListTile(
                leading: Icon(Icons.badge_outlined),
                title: Text('Account type'),
                subtitle: Text('Citizen'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.assignment_outlined),
                title: Text('Reports submitted'),
                subtitle: Text('Available in My reports'),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.privacy_tip_outlined),
                title: Text('Privacy'),
                subtitle: Text('Profile details are sample data only'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    required this.report,
    this.onTap,
  });

  final CitizenReport report;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                foregroundColor: colors.onSecondaryContainer,
                child: const Icon(Icons.traffic_rounded),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      report.issue,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.junctionName,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                    Text(
                      report.location,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                    if (report.details.isNotEmpty)
                      Text(
                        report.details,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                    const SizedBox(height: AppSpacing.small),
                    Text(
                      '${report.id}  •  Signal ${report.signalId}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                    Text(
                      'Reported ${MaterialLocalizations.of(context).formatMediumDate(report.reportedAt)}'
                      '${report.photoName == null ? '' : '  •  Photo attached'}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              _ReportStatusChip(status: report.status),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportStatusChip extends StatelessWidget {
  const _ReportStatusChip({required this.status});

  final CitizenReportStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      CitizenReportStatus.received => Theme.of(context).colorScheme.primary,
      CitizenReportStatus.assigned => AppTheme.warningColor(context),
      CitizenReportStatus.inProgress => Theme.of(context).colorScheme.secondary,
      CitizenReportStatus.resolved => AppTheme.successColor(context),
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.actionLabel,
    required this.onAction,
  });

  final String title;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        TextButton(
          onPressed: onAction,
          child: Text(actionLabel),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xLarge),
        child: Column(
          children: [
            Icon(icon, size: 36, color: colors.primary),
            const SizedBox(height: AppSpacing.medium),
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CitizenNotification {
  const _CitizenNotification({
    required this.title,
    required this.message,
    required this.time,
    this.isRead = false,
  });

  final String title;
  final String message;
  final String time;
  final bool isRead;

  _CitizenNotification copyWith({bool? isRead}) {
    return _CitizenNotification(
      title: title,
      message: message,
      time: time,
      isRead: isRead ?? this.isRead,
    );
  }
}

enum _PhotoSource { gallery, camera }

class _PhotoPreviewMessage extends StatelessWidget {
  const _PhotoPreviewMessage({
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ColoredBox(
      color: colors.surfaceContainerHighest,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: colors.error, size: 32),
              const SizedBox(height: AppSpacing.small),
              Text(message, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}

class _NewReportDialog extends StatefulWidget {
  const _NewReportDialog({required this.nextId});

  final String nextId;

  @override
  State<_NewReportDialog> createState() => _NewReportDialogState();
}

class _NewReportDialogState extends State<_NewReportDialog> {
  final _formKey = GlobalKey<FormState>();
  final _junctionController = TextEditingController();
  final _signalIdController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _imagePicker = ImagePicker();
  String? _selectedIssue;
  DateTime _reportedAt = DateUtils.dateOnly(DateTime.now());
  XFile? _selectedPhoto;
  Future<Uint8List>? _selectedPhotoBytes;
  String? _capturedDemoPhotoName;
  bool _isPickingPhoto = false;
  double? _latitude;
  double? _longitude;

  static const _issueTypes = [
    'Signal light not working',
    'Signal stuck on red',
    'Signal timing issue',
    'Damaged signal equipment',
  ];

  @override
  void dispose() {
    _junctionController.dispose();
    _signalIdController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _selectPhoto() async {
    if (_isPickingPhoto) return;
    setState(() => _isPickingPhoto = true);
    try {
      final photo = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (!mounted) return;
      if (photo == null) return;
      setState(() {
        _selectedPhoto = photo;
        _selectedPhotoBytes = photo.readAsBytes();
        _capturedDemoPhotoName = null;
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      final message = error.message;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message == null || message.isEmpty
                ? 'Unable to open the photo library.'
                : 'Unable to open the photo library: $message',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isPickingPhoto = false);
    }
  }

  Future<void> _capturePhoto() async {
    final photoName = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => const CameraCaptureScreen(),
      ),
    );
    if (photoName == null || !mounted) return;
    setState(() {
      _selectedPhoto = null;
      _selectedPhotoBytes = null;
      _capturedDemoPhotoName = photoName;
    });
  }

  Future<void> _selectLocation() async {
    final selection = await Navigator.of(context).push<ReportLocationSelection>(
      MaterialPageRoute(
        builder: (_) => const LocationSelectionScreen(),
      ),
    );
    if (selection == null || !mounted) return;

    setState(() {
      _junctionController.text = selection.junctionName;
      _locationController.text = selection.address;
      _latitude = selection.latitude;
      _longitude = selection.longitude;
    });
  }

  void _clearSelectedCoordinates(String _) {
    if (_latitude == null && _longitude == null) return;
    setState(() {
      _latitude = null;
      _longitude = null;
    });
  }

  Future<void> _replacePhoto() async {
    final source = await showModalBottomSheet<_PhotoSource>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.of(sheetContext).pop(_PhotoSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Capture with camera'),
              onTap: () => Navigator.of(sheetContext).pop(_PhotoSource.camera),
            ),
            ListTile(
              title: const Text('Cancel'),
              onTap: () => Navigator.of(sheetContext).pop(),
            ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    if (source == _PhotoSource.gallery) {
      await _selectPhoto();
    } else if (source == _PhotoSource.camera) {
      await _capturePhoto();
    }
  }

  Widget _buildSelectedPhoto() {
    final photo = _selectedPhoto;
    final cameraDemoName = _capturedDemoPhotoName;
    final photoName = photo?.name ?? cameraDemoName!;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (photo != null)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: FutureBuilder<Uint8List>(
              future: _selectedPhotoBytes!,
              builder: (_, snapshot) {
                  if (snapshot.hasError) {
                    return _PhotoPreviewMessage(
                      icon: Icons.broken_image_outlined,
                      message: 'Image preview failed: ${snapshot.error}',
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return Image.memory(
                    snapshot.data!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, error, __) => _PhotoPreviewMessage(
                      icon: Icons.broken_image_outlined,
                      message: 'Image preview failed: $error',
                    ),
                  );
                },
              ),
            )
          else
            const ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
              child: TrafficSignalIllustration(),
            ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  photoName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xSmall),
                Text(
                  photo == null
                      ? 'Demo camera preview; no image was captured.'
                      : 'Selected locally; no image was uploaded.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: AppSpacing.small),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _replacePhoto,
                        icon: const Icon(Icons.swap_horiz_rounded),
                        label: const Text('Replace'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Expanded(
                      child: TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _selectedPhoto = null;
                            _selectedPhotoBytes = null;
                            _capturedDemoPhotoName = null;
                          });
                        },
                        icon: const Icon(Icons.delete_outline_rounded),
                        label: const Text('Remove'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final issue = _selectedIssue;
    if (issue == null) return;

    Navigator.of(context).pop(
      CitizenReport(
        id: widget.nextId,
        junctionName: _junctionController.text.trim(),
        signalId: _signalIdController.text.trim(),
        location: _locationController.text.trim(),
        issue: issue,
        details: _descriptionController.text.trim(),
        reportedAt: _reportedAt,
        photoName: _selectedPhoto?.name ?? _capturedDemoPhotoName,
        latitude: _latitude,
        longitude: _longitude,
        status: CitizenReportStatus.received,
        lastUpdated: 'Just now',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      icon: const Icon(Icons.add_location_alt_outlined),
      title: const Text('Report a traffic signal'),
      content: SizedBox(
        width: 460,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            const Text(
              'Share clear details to help identify the signal. This report stays on this device.',
            ),
            const SizedBox(height: AppSpacing.large),
            TextFormField(
              key: const ValueKey('report-junction'),
              controller: _junctionController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              onChanged: _clearSelectedCoordinates,
              decoration: const InputDecoration(
                labelText: 'Junction name',
                hintText: 'e.g. Oak Street & 5th Avenue',
                prefixIcon: Icon(Icons.alt_route_rounded),
                ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter the junction name.';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.medium),
            TextFormField(
              key: const ValueKey('report-signal-id'),
              controller: _signalIdController,
              textCapitalization: TextCapitalization.characters,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Signal ID',
                hintText: 'e.g. SIG-1042',
                prefixIcon: Icon(Icons.tag_rounded),
                ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter the signal ID.';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.medium),
            DropdownButtonFormField<String>(
              key: const ValueKey('report-issue-type'),
              value: _selectedIssue,
              decoration: const InputDecoration(
                labelText: 'Fault type',
                prefixIcon: Icon(Icons.warning_amber_outlined),
                ),
              items: _issueTypes
                  .map(
                    (issue) => DropdownMenuItem(
                      value: issue,
                      child: Text(issue),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() => _selectedIssue = value);
              },
              validator: (value) {
                if (value == null) return 'Choose a fault type.';
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.medium),
            TextFormField(
              key: const ValueKey('report-description'),
              controller: _descriptionController,
              minLines: 2,
              maxLines: 4,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Describe what is wrong with the signal.',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Describe the signal fault.';
                }
                if (value.trim().length < 10) {
                  return 'Add at least 10 characters of detail.';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.medium),
            FormField<DateTime>(
              initialValue: _reportedAt,
              validator: (value) {
                if (value == null) return 'Select the date of the fault.';
                return null;
              },
              builder: (fieldState) => InputDecorator(
                decoration: InputDecoration(
                  labelText: 'Date of fault',
                  errorText: fieldState.errorText,
                  prefixIcon: const Icon(Icons.calendar_today_outlined),
                  ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        MaterialLocalizations.of(context).formatMediumDate(
                          fieldState.value ?? _reportedAt,
                        ),
                        ),
                    ),
                    IconButton(
                      key: const ValueKey('report-date'),
                      tooltip: 'Choose date',
                      onPressed: () async {
                        final today = DateUtils.dateOnly(DateTime.now());
                        final selectedDate = await showDatePicker(
                          context: context,
                          initialDate: fieldState.value ?? today,
                          firstDate: DateTime(2000),
                          lastDate: today,
                        );
                        if (selectedDate == null) return;
                        fieldState.didChange(selectedDate);
                        setState(() => _reportedAt = selectedDate);
                      },
                      icon: const Icon(Icons.edit_calendar_outlined),
                    ),
                  ],
                  ),
                ),
            ),
            const SizedBox(height: AppSpacing.medium),
            OutlinedButton.icon(
              key: const ValueKey('select-report-location'),
              onPressed: _selectLocation,
              icon: const Icon(Icons.map_outlined),
              label: const Text('Select location on map'),
            ),
            if (_latitude != null && _longitude != null) ...[
              const SizedBox(height: AppSpacing.small),
              Text(
                'Selected coordinates: ${_latitude!.toStringAsFixed(4)}, ${_longitude!.toStringAsFixed(4)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
            const SizedBox(height: AppSpacing.medium),
            TextFormField(
              key: const ValueKey('report-location'),
              controller: _locationController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              onChanged: _clearSelectedCoordinates,
              decoration: const InputDecoration(
                labelText: 'Location',
                hintText: 'Street address or nearby landmark',
                prefixIcon: Icon(Icons.location_on_outlined),
                ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter the signal location.';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.medium),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Photo evidence (optional)',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            const SizedBox(height: AppSpacing.xSmall),
            if (_selectedPhoto == null && _capturedDemoPhotoName == null)
              Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.small,
                children: [
                  OutlinedButton.icon(
                    key: const ValueKey('report-photo'),
                    onPressed: _isPickingPhoto ? null : _selectPhoto,
                    icon: _isPickingPhoto
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.photo_library_outlined),
                    label: Text(
                      _isPickingPhoto ? 'Opening photos...' : 'Choose a photo',
                    ),
                  ),
                  OutlinedButton.icon(
                    key: const ValueKey('capture-with-camera'),
                    onPressed: _isPickingPhoto ? null : _capturePhoto,
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: const Text('Capture with camera'),
                  ),
                ],
              )
            else
              _buildSelectedPhoto(),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('Submit report'),
        ),
      ],
    );
  }
}
