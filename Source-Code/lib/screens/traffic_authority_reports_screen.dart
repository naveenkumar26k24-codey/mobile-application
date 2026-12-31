import 'package:flutter/material.dart';

import '../data/authority_dummy_data.dart';
import '../models/authority_report.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_page_header.dart';
import '../widgets/authority_report_photo_preview.dart';
import '../widgets/authority_report_status_chip.dart';
import '../widgets/demo_data_badge.dart';
import 'report_verification_screen.dart';

class TrafficAuthorityReportsScreen extends StatefulWidget {
  const TrafficAuthorityReportsScreen({super.key});

  @override
  State<TrafficAuthorityReportsScreen> createState() =>
      _TrafficAuthorityReportsScreenState();
}

class _TrafficAuthorityReportsScreenState
    extends State<TrafficAuthorityReportsScreen> {
  static const _allFaultTypes = 'All fault types';

  late final List<AuthorityReport> _reports =
      List.of(AuthorityDummyData.recentReports);
  final _searchController = TextEditingController();
  String _searchQuery = '';
  AuthorityReportStatus? _selectedStatus;
  String? _selectedFaultType;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _selectedStatus = null;
      _selectedFaultType = null;
    });
  }

  Future<void> _showReportDetails(AuthorityReport report) async {
    final reviewRequested = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (sheetContext) {
        return FractionallySizedBox(
          heightFactor: 0.92,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                key: const ValueKey('authority-report-details-sheet'),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.large,
                      AppSpacing.small,
                      AppSpacing.small,
                      AppSpacing.small,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Report details',
                            style: Theme.of(sheetContext).textTheme.titleLarge,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Close report details',
                          onPressed: () => Navigator.of(sheetContext).pop(),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: AppSpacing.pageInsets,
                      children: [
                        AuthorityReportPhotoPreview(
                          reportId: report.id,
                          junctionName: report.junctionName,
                          photoName: report.photoName,
                          height: 210,
                        ),
                        const SizedBox(height: AppSpacing.large),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                report.id,
                                style:
                                    Theme.of(sheetContext).textTheme.titleLarge,
                              ),
                            ),
                            AuthorityReportStatusChip(status: report.status),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.small),
                        Text(
                          report.junctionName,
                          style: Theme.of(sheetContext).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.large),
                        _ReportDetailRow(
                          icon: Icons.warning_amber_rounded,
                          label: 'Fault type',
                          value: report.faultType,
                        ),
                        _ReportDetailRow(
                          icon: Icons.tag_rounded,
                          label: 'Signal ID',
                          value: report.signalId,
                        ),
                        _ReportDetailRow(
                          icon: Icons.location_on_outlined,
                          label: 'Location',
                          value: report.location,
                        ),
                        _ReportDetailRow(
                          icon: Icons.map_outlined,
                          label: 'District',
                          value: report.district,
                        ),
                        _ReportDetailRow(
                          icon: Icons.calendar_today_outlined,
                          label: 'Submitted',
                          value:
                              '${MaterialLocalizations.of(sheetContext).formatMediumDate(report.reportedAt)} at ${MaterialLocalizations.of(sheetContext).formatTimeOfDay(TimeOfDay.fromDateTime(report.reportedAt))}',
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Text(
                          'Description',
                          style: Theme.of(sheetContext).textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xSmall),
                        Text(report.details),
                        const SizedBox(height: AppSpacing.medium),
                        Text(
                          'Photo',
                          style: Theme.of(sheetContext).textTheme.titleSmall,
                        ),
                        const SizedBox(height: AppSpacing.xSmall),
                        Text(
                          report.photoName == null
                              ? 'No photo attached.'
                              : '${report.photoName} • Local demo preview only.',
                          style:
                              Theme.of(sheetContext).textTheme.bodySmall?.copyWith(
                                    color: Theme.of(sheetContext)
                                        .colorScheme
                                        .onSurfaceVariant,
                                  ),
                        ),
                        if (report.reviewRemarks != null) ...[
                          const SizedBox(height: AppSpacing.medium),
                          Text(
                            'Authority remarks',
                            style:
                                Theme.of(sheetContext).textTheme.titleSmall,
                          ),
                          const SizedBox(height: AppSpacing.xSmall),
                          Text(report.reviewRemarks!),
                        ],
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.large,
                      AppSpacing.small,
                      AppSpacing.large,
                      AppSpacing.medium,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () =>
                                Navigator.of(sheetContext).pop(false),
                            child: const Text('Close'),
                          ),
                        ),
                        if (report.status.canBeReviewed) ...[
                          const SizedBox(width: AppSpacing.medium),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () =>
                                  Navigator.of(sheetContext).pop(true),
                              icon: const Icon(Icons.fact_check_outlined),
                              label: const Text('Review report'),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (reviewRequested != true || !mounted) return;

    final updatedReport = await Navigator.of(context).push<AuthorityReport>(
      MaterialPageRoute(
        builder: (_) => ReportVerificationScreen(report: report),
      ),
    );
    if (updatedReport == null || !mounted) return;

    final reportIndex =
        _reports.indexWhere((item) => item.id == updatedReport.id);
    if (reportIndex == -1) {
      throw StateError('Reviewed report ${updatedReport.id} is not in the demo list.');
    }

    setState(() => _reports[reportIndex] = updatedReport);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${updatedReport.id} marked ${updatedReport.status.label.toLowerCase()} (demo).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reports = _reports;
    final faultTypes = reports.map((report) => report.faultType).toSet().toList()
      ..sort();
    final query = _searchQuery.trim().toLowerCase();
    final filteredReports = reports.where((report) {
      final matchesStatus =
          _selectedStatus == null || report.status == _selectedStatus;
      final matchesFault =
          _selectedFaultType == null || report.faultType == _selectedFaultType;
      final searchableText =
          '${report.id} ${report.junctionName} ${report.signalId} ${report.faultType} ${report.district} ${report.details}'
              .toLowerCase();
      return matchesStatus && matchesFault && searchableText.contains(query);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Report management')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: ListView(
              padding: AppSpacing.pageInsets,
              children: [
                AppPageHeader(
                  title: 'Submitted reports',
                  subtitle:
                      'Review, verify, and coordinate traffic signal responses.',
                  trailing: DemoDataBadge(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                TextField(
                  key: const ValueKey('authority-report-search'),
                  controller: _searchController,
                  onChanged: (value) => setState(() => _searchQuery = value),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Search ID, junction, signal, or description',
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
                        key: const ValueKey('authority-report-filter-all'),
                        label: const Text('All statuses'),
                        selected: _selectedStatus == null,
                        onSelected: (_) =>
                            setState(() => _selectedStatus = null),
                      ),
                      for (final status in AuthorityReportStatus.values) ...[
                        const SizedBox(width: AppSpacing.small),
                        ChoiceChip(
                          key: ValueKey(
                            'authority-report-filter-${status.name}',
                          ),
                          label: Text(status.label),
                          selected: _selectedStatus == status,
                          onSelected: (_) =>
                              setState(() => _selectedStatus = status),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.medium),
                DropdownButtonFormField<String>(
                  key: const ValueKey('authority-fault-filter'),
                  value: _selectedFaultType ?? _allFaultTypes,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Fault category',
                    prefixIcon: Icon(Icons.filter_list_rounded),
                  ),
                  items: [
                    const DropdownMenuItem(
                      value: _allFaultTypes,
                      child: Text(_allFaultTypes),
                    ),
                    ...faultTypes.map(
                      (faultType) => DropdownMenuItem(
                        value: faultType,
                        child: Text(faultType),
                      ),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      _selectedFaultType =
                          value == _allFaultTypes ? null : value;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.medium),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Showing ${filteredReports.length} of ${reports.length} reports',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color:
                                  Theme.of(context).colorScheme.onSurfaceVariant,
                            ),
                      ),
                    ),
                    if (_searchQuery.isNotEmpty ||
                        _selectedStatus != null ||
                        _selectedFaultType != null)
                      TextButton(
                        onPressed: _clearFilters,
                        child: const Text('Clear filters'),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.small),
                if (filteredReports.isEmpty)
                  const _NoReportsFound()
                else
                  ...filteredReports.map(
                    (report) => Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppSpacing.medium),
                      child: _AuthorityReportCard(
                        report: report,
                        onTap: () => _showReportDetails(report),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthorityReportCard extends StatelessWidget {
  const _AuthorityReportCard({
    required this.report,
    required this.onTap,
  });

  final AuthorityReport report;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      key: ValueKey('authority-report-card-${report.id}'),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AuthorityReportPhotoPreview(
                reportId: report.id,
                junctionName: report.junctionName,
                photoName: report.photoName,
                width: 96,
                height: 96,
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.xSmall,
                      runSpacing: AppSpacing.xSmall,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          report.id,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        AuthorityReportStatusChip(status: report.status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.junctionName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    Text(
                      report.faultType,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Row(
                      children: [
                        Icon(
                          Icons.tag_rounded,
                          size: 14,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.xSmall),
                        Expanded(
                          child: Text(
                            report.signalId,
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                          ),
                        ),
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

class _ReportDetailRow extends StatelessWidget {
  const _ReportDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.medium),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: colors.primary),
          const SizedBox(width: AppSpacing.medium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: AppSpacing.xSmall),
                Text(value, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoReportsFound extends StatelessWidget {
  const _NoReportsFound();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xLarge),
        child: Column(
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 36,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'No matching reports',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Adjust the search or filters to see submitted reports.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

