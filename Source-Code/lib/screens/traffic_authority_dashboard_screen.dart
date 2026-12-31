import 'package:flutter/material.dart';

import '../data/authority_dummy_data.dart';
import '../models/authority_report.dart';
import '../models/user_role.dart';
import '../routes/app_routes.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/app_page_header.dart';
import '../widgets/authority_report_status_chip.dart';
import '../widgets/demo_data_badge.dart';
import 'notification_center_screen.dart';
import 'profile_settings_screen.dart';

class TrafficAuthorityDashboardScreen extends StatelessWidget {
  const TrafficAuthorityDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final metrics = [
      _AuthorityMetric(
        label: 'Total reports',
        value: AuthorityDummyData.totalReports,
        icon: Icons.assignment_outlined,
        color: colors.primary,
      ),
      _AuthorityMetric(
        label: 'Verified reports',
        value: AuthorityDummyData.countFor(AuthorityReportStatus.verified),
        icon: Icons.verified_outlined,
        color: colors.secondary,
      ),
      _AuthorityMetric(
        label: 'Assigned reports',
        value: AuthorityDummyData.countFor(AuthorityReportStatus.assigned),
        icon: Icons.assignment_ind_outlined,
        color: AppTheme.warningColor(context),
      ),
      _AuthorityMetric(
        label: 'Resolved reports',
        value: AuthorityDummyData.countFor(AuthorityReportStatus.resolved),
        icon: Icons.task_alt_rounded,
        color: AppTheme.successColor(context),
      ),
    ];

    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: ListView(
            padding: AppSpacing.pageInsets,
            children: [
              AppPageHeader(
                title: 'Traffic authority',
                subtitle: 'Signal fault operations • Riverton',
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      key: const ValueKey('authority-notifications-button'),
                      tooltip: 'Notifications',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const NotificationCenterScreen(
                              role: UserRole.trafficAuthority,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                    const ProfileSettingsButton(
                      role: UserRole.trafficAuthority,
                    ),
                    DemoDataBadge(color: colors.secondary),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xLarge),
              _AuthorityWelcomeCard(total: AuthorityDummyData.totalReports),
              const SizedBox(height: AppSpacing.xLarge),
              const _SectionHeading(
                title: 'Report overview',
                subtitle: 'Summary across the current sample reporting period',
              ),
              const SizedBox(height: AppSpacing.medium),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 760 ? 4 : 2;
                  return GridView.builder(
                    itemCount: metrics.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: AppSpacing.medium,
                      crossAxisSpacing: AppSpacing.medium,
                      childAspectRatio: columns == 4 ? 1.65 : 1.3,
                    ),
                    itemBuilder: (context, index) {
                      final metric = metrics[index];
                      return _AuthorityMetricCard(
                        key: ValueKey('authority-metric-${metric.label}'),
                        metric: metric,
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xLarge),
              LayoutBuilder(
                builder: (context, constraints) {
                  final volumeChart = _MonthlyReportChart(
                    values: AuthorityDummyData.monthlyReportCounts,
                  );
                  final statusChart = _ReportStatusChart(
                    values: AuthorityDummyData.statusCounts,
                  );
                  if (constraints.maxWidth >= 760) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: volumeChart),
                        const SizedBox(width: AppSpacing.medium),
                        Expanded(child: statusChart),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      volumeChart,
                      const SizedBox(height: AppSpacing.medium),
                      statusChart,
                    ],
                  );
                },
              ),
              const SizedBox(height: AppSpacing.xLarge),
              _SectionHeading(
                title: 'Recent reports',
                subtitle: 'Latest sample submissions from across the city',
                actionLabel: 'View all',
                onAction: () {
                  Navigator.of(context).pushNamed(AppRoutes.authorityReports);
                },
              ),
              const SizedBox(height: AppSpacing.medium),
              _RecentReportsCard(reports: AuthorityDummyData.recentReports),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthorityMetric {
  const _AuthorityMetric({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
}

class _AuthorityMetricCard extends StatelessWidget {
  const _AuthorityMetricCard({
    super.key,
    required this.metric,
  });

  final _AuthorityMetric metric;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: metric.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppTheme.buttonRadius),
              ),
              child: SizedBox(
                width: 40,
                height: 40,
                child: Icon(metric.icon, color: metric.color, size: 21),
              ),
            ),
            const Spacer(),
            Text(
              '${metric.value}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                  ),
            ),
            Text(
              metric.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthorityWelcomeCard extends StatelessWidget {
  const _AuthorityWelcomeCard({required this.total});

  final int total;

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
      child: Row(
        children: [
          const Icon(
            Icons.health_and_safety_outlined,
            color: Colors.white,
            size: 34,
          ),
          const SizedBox(width: AppSpacing.large),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Safer intersections start with clear action.',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: AppSpacing.xSmall),
                Text(
                  '$total sample reports are included in this operations overview.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.86),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xSmall),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class _MonthlyReportChart extends StatelessWidget {
  const _MonthlyReportChart({required this.values});

  final List<MonthlyReportCount> values;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final maxCount = values.map((value) => value.count).reduce(
          (first, second) => first > second ? first : second,
        );

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monthly report volume',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Reports received over six months',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: AppSpacing.large),
            SizedBox(
              height: 168,
              child: Column(
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Column(
                          children: List.generate(
                            4,
                            (index) => Expanded(
                              child: Align(
                                alignment: Alignment.topCenter,
                                child: Divider(
                                  height: 1,
                                  color: colors.outlineVariant
                                      .withValues(alpha: 0.65),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            for (var index = 0; index < values.length; index++)
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      '${values[index].count}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: colors.onSurfaceVariant,
                                          ),
                                    ),
                                    const SizedBox(height: AppSpacing.xSmall),
                                    Container(
                                      height:
                                          94 * values[index].count / maxCount,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        color: index == values.length - 1
                                            ? colors.secondary
                                            : colors.primary
                                                .withValues(alpha: 0.62),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                          top: Radius.circular(6),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Row(
                    children: [
                      for (final value in values)
                        Expanded(
                          child: Text(
                            value.month,
                            textAlign: TextAlign.center,
                            style:
                                Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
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
    );
  }
}

class _ReportStatusChart extends StatelessWidget {
  const _ReportStatusChart({required this.values});

  final List<AuthorityStatusCount> values;

  @override
  Widget build(BuildContext context) {
    final maxCount =
        values.map((value) => value.count).reduce((a, b) => a > b ? a : b);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Status distribution',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Current sample reports by stage',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: AppSpacing.medium),
            for (final item in values)
              _StatusDistributionRow(
                item: item,
                maximum: maxCount,
              ),
          ],
        ),
      ),
    );
  }
}

class _StatusDistributionRow extends StatelessWidget {
  const _StatusDistributionRow({
    required this.item,
    required this.maximum,
  });

  final AuthorityStatusCount item;
  final int maximum;

  @override
  Widget build(BuildContext context) {
    final color = authorityReportStatusColor(context, item.status);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xSmall),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.status.label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Text(
                '${item.count}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xSmall),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: item.count / maximum,
              minHeight: 6,
              color: color,
              backgroundColor: color.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentReportsCard extends StatelessWidget {
  const _RecentReportsCard({required this.reports});

  final List<AuthorityReport> reports;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          for (var index = 0; index < reports.length; index++) ...[
            _RecentAuthorityReportTile(report: reports[index]),
            if (index != reports.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _RecentAuthorityReportTile extends StatelessWidget {
  const _RecentAuthorityReportTile({required this.report});

  final AuthorityReport report;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.large),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      report.id,
                      style: Theme.of(context).textTheme.titleSmall,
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
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              AuthorityReportStatusChip(status: report.status),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            report.faultType,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.xSmall),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 15,
                color: colors.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.xSmall),
              Expanded(
                child: Text(
                  report.district,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
              ),
              Text(
                MaterialLocalizations.of(context)
                    .formatMediumDate(report.reportedAt),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
