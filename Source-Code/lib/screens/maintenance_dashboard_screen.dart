import 'package:flutter/material.dart';

import '../data/maintenance_dummy_data.dart';
import '../models/maintenance_task.dart';
import '../models/user_role.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/app_page_header.dart';
import '../widgets/demo_data_badge.dart';
import 'maintenance_task_detail_screen.dart';
import 'notification_center_screen.dart';
import 'profile_settings_screen.dart';

class MaintenanceDashboardScreen extends StatefulWidget {
  const MaintenanceDashboardScreen({super.key});

  @override
  State<MaintenanceDashboardScreen> createState() =>
      _MaintenanceDashboardScreenState();
}

class _MaintenanceDashboardScreenState
    extends State<MaintenanceDashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final tasks = MaintenanceDummyData.tasks;
    final pages = <Widget>[
      _MaintenanceOverviewTab(tasks: tasks),
      _MaintenanceTaskListTab(
        title: 'Pending repairs',
        subtitle: 'Assigned work that is waiting to begin.',
        tasks: tasks
            .where((task) => task.status == MaintenanceTaskStatus.pending)
            .toList(),
      ),
      _MaintenanceTaskListTab(
        title: 'Ongoing repairs',
        subtitle: 'Work currently being completed by the team.',
        tasks: tasks
            .where((task) => task.status == MaintenanceTaskStatus.inProgress)
            .toList(),
      ),
      _MaintenanceTaskListTab(
        title: 'Completed repairs',
        subtitle: 'Recently finished signal repair work.',
        tasks: tasks
            .where((task) => task.status == MaintenanceTaskStatus.completed)
            .toList(),
      ),
      const NotificationCenterScreen(role: UserRole.maintenanceTeam),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: IndexedStack(
              index: _selectedIndex,
              children: pages,
            ),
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
            key: ValueKey('maintenance-tab-overview'),
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Overview',
          ),
          NavigationDestination(
            key: ValueKey('maintenance-tab-pending'),
            icon: Icon(Icons.pending_actions_outlined),
            selectedIcon: Icon(Icons.pending_actions_rounded),
            label: 'Pending',
          ),
          NavigationDestination(
            key: ValueKey('maintenance-tab-ongoing'),
            icon: Icon(Icons.engineering_outlined),
            selectedIcon: Icon(Icons.engineering_rounded),
            label: 'Ongoing',
          ),
          NavigationDestination(
            key: ValueKey('maintenance-tab-completed'),
            icon: Icon(Icons.task_alt_outlined),
            selectedIcon: Icon(Icons.task_alt_rounded),
            label: 'Completed',
          ),
          NavigationDestination(
            key: ValueKey('maintenance-tab-notifications'),
            icon: Icon(Icons.notifications_none_rounded),
            selectedIcon: Icon(Icons.notifications_rounded),
            label: 'Notifications',
          ),
        ],
      ),
    );
  }
}

class _MaintenanceOverviewTab extends StatelessWidget {
  const _MaintenanceOverviewTab({required this.tasks});

  final List<MaintenanceTask> tasks;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final metrics = [
      _MaintenanceMetric(
        label: 'Assigned tasks',
        value: tasks.length,
        icon: Icons.assignment_outlined,
        color: colors.primary,
      ),
      _MaintenanceMetric(
        label: 'Pending repairs',
        value: MaintenanceDummyData.countFor(MaintenanceTaskStatus.pending),
        icon: Icons.pending_actions_outlined,
        color: AppTheme.warningColor(context),
      ),
      _MaintenanceMetric(
        label: 'Ongoing repairs',
        value: MaintenanceDummyData.countFor(MaintenanceTaskStatus.inProgress),
        icon: Icons.engineering_outlined,
        color: colors.secondary,
      ),
      _MaintenanceMetric(
        label: 'Completed repairs',
        value: MaintenanceDummyData.countFor(MaintenanceTaskStatus.completed),
        icon: Icons.task_alt_outlined,
        color: AppTheme.successColor(context),
      ),
    ];

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        AppPageHeader(
          title: 'Maintenance team',
          subtitle: 'Signal repair operations • Riverton',
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ProfileSettingsButton(role: UserRole.maintenanceTeam),
              DemoDataBadge(color: colors.secondary),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xLarge),
        const _MaintenanceWelcomeCard(),
        const SizedBox(height: AppSpacing.xLarge),
        Text('Work summary', style: Theme.of(context).textTheme.titleLarge),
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
                childAspectRatio: columns == 4 ? 1.5 : 1.05,
              ),
              itemBuilder: (context, index) {
                final metric = metrics[index];
                return _MaintenanceMetricCard(
                  key: ValueKey('maintenance-metric-${metric.label}'),
                  metric: metric,
                );
              },
            );
          },
        ),
        const SizedBox(height: AppSpacing.xLarge),
        Text('Assigned tasks', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: AppSpacing.xSmall),
        Text(
          'Review priority, location, and due date for each work order.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.medium),
        ...tasks.map(
          (task) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.medium),
            child: _MaintenanceTaskCard(
              task: task,
              onTap: () => _openTaskDetails(context, task),
            ),
          ),
        ),
      ],
    );
  }
}

class _MaintenanceTaskListTab extends StatelessWidget {
  const _MaintenanceTaskListTab({
    required this.title,
    required this.subtitle,
    required this.tasks,
  });

  final String title;
  final String subtitle;
  final List<MaintenanceTask> tasks;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: AppSpacing.pageInsets,
      children: [
        AppPageHeader(
          title: title,
          subtitle: subtitle,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ProfileSettingsButton(role: UserRole.maintenanceTeam),
              DemoDataBadge(color: colors.secondary),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.large),
        Text(
          '${tasks.length} ${tasks.length == 1 ? 'task' : 'tasks'}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
        ),
        const SizedBox(height: AppSpacing.medium),
        if (tasks.isEmpty)
          const _MaintenanceEmptyState()
        else
          ...tasks.map(
            (task) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.medium),
              child: _MaintenanceTaskCard(
                task: task,
                onTap: () => _openTaskDetails(context, task),
              ),
            ),
          ),
      ],
    );
  }
}

class _MaintenanceMetric {
  const _MaintenanceMetric({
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

class _MaintenanceMetricCard extends StatelessWidget {
  const _MaintenanceMetricCard({
    super.key,
    required this.metric,
  });

  final _MaintenanceMetric metric;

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

class _MaintenanceWelcomeCard extends StatelessWidget {
  const _MaintenanceWelcomeCard();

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
            Icons.handyman_outlined,
            color: Colors.white,
            size: 34,
          ),
          const SizedBox(width: AppSpacing.large),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keep every intersection moving.',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: AppSpacing.xSmall),
                Text(
                  'Your assigned work and repair progress are sample data only.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.86),
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.medium),
          Icon(
            Icons.traffic_rounded,
            size: 34,
            color: Colors.white.withValues(alpha: 0.88),
          ),
        ],
      ),
    );
  }
}

class _MaintenanceTaskCard extends StatelessWidget {
  const _MaintenanceTaskCard({
    required this.task,
    required this.onTap,
  });

  final MaintenanceTask task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      key: ValueKey('maintenance-task-${task.id}'),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      task.id,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  _MaintenanceStatusChip(status: task.status),
                ],
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                task.faultType,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(
                '${task.junctionName} • Signal ${task.signalId}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: AppSpacing.small),
              Row(
                children: [
                  Icon(
                    Icons.location_on_outlined,
                    size: 16,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.xSmall),
                  Expanded(
                    child: Text(
                      task.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.medium),
              Text(
                task.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: AppSpacing.medium),
              Row(
                children: [
                  _PriorityBadge(priority: task.priority),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: AppSpacing.small),
              Row(
                children: [
                  Icon(
                    Icons.event_outlined,
                    size: 15,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: AppSpacing.xSmall),
                  Text(
                    'Reported ${MaterialLocalizations.of(context).formatMediumDate(task.reportedAt)}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                  const Spacer(),
                  Text(
                    'Due ${MaterialLocalizations.of(context).formatMediumDate(task.dueAt)}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _openTaskDetails(BuildContext context, MaintenanceTask task) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MaintenanceTaskDetailScreen(task: task),
    ),
  );
}

class _MaintenanceStatusChip extends StatelessWidget {
  const _MaintenanceStatusChip({required this.status});

  final MaintenanceTaskStatus status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      MaintenanceTaskStatus.pending => AppTheme.warningColor(context),
      MaintenanceTaskStatus.inProgress => Theme.of(context).colorScheme.primary,
      MaintenanceTaskStatus.completed => AppTheme.successColor(context),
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

class _PriorityBadge extends StatelessWidget {
  const _PriorityBadge({required this.priority});

  final MaintenanceTaskPriority priority;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = switch (priority) {
      MaintenanceTaskPriority.urgent => colors.error,
      MaintenanceTaskPriority.high => AppTheme.warningColor(context),
      MaintenanceTaskPriority.standard => colors.onSurfaceVariant,
    };

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        priority.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _MaintenanceEmptyState extends StatelessWidget {
  const _MaintenanceEmptyState();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xLarge),
        child: Column(
          children: [
            Icon(
              Icons.task_alt_outlined,
              size: 36,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'No tasks in this list',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
