import 'package:flutter/material.dart';

import '../models/maintenance_task.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import '../widgets/authority_report_photo_preview.dart';
import 'maintenance_repair_update_screen.dart';

class MaintenanceTaskDetailScreen extends StatelessWidget {
  const MaintenanceTaskDetailScreen({
    super.key,
    required this.task,
  });

  final MaintenanceTask task;

  Future<void> _showNavigationPreview(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.navigation_outlined),
        title: const Text('Navigation preview'),
        content: Text(
          'Demo route to ${task.location}. No maps app was opened and GPS was not accessed.',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final localizations = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Maintenance task details')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: AppSpacing.pageInsets,
                    children: [
                      Wrap(
                        spacing: AppSpacing.small,
                        runSpacing: AppSpacing.small,
                        children: [
                          _TaskBadge(
                            icon: Icons.assignment_outlined,
                            label: task.id,
                            color: colors.primary,
                          ),
                          _TaskBadge(
                            icon: Icons.circle,
                            label: task.status.label,
                            color: _statusColor(context, task.status),
                          ),
                          _TaskBadge(
                            icon: Icons.flag_outlined,
                            label: task.priority.label,
                            color: _priorityColor(context, task.priority),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.large),
                      Text(
                        task.faultType,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppSpacing.xSmall),
                      Text(
                        task.junctionName,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.large),
                      Text(
                        'Citizen photograph',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.small),
                      AuthorityReportPhotoPreview(
                        reportId: task.id,
                        junctionName: task.junctionName,
                        photoName: task.photoName,
                        height: 220,
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        '${task.photoName} • Demo preview only.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.large),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.large),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Report information',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.large),
                              _TaskDetailRow(
                                icon: Icons.tag_rounded,
                                label: 'Report ID',
                                value: task.id,
                              ),
                              _TaskDetailRow(
                                icon: Icons.alt_route_rounded,
                                label: 'Junction',
                                value: task.junctionName,
                              ),
                              _TaskDetailRow(
                                icon: Icons.warning_amber_rounded,
                                label: 'Fault category',
                                value: task.faultType,
                              ),
                              _TaskDetailRow(
                                icon: Icons.traffic_rounded,
                                label: 'Signal ID',
                                value: task.signalId,
                              ),
                              _TaskDetailRow(
                                icon: Icons.location_on_outlined,
                                label: 'Location',
                                value: task.location,
                              ),
                              _TaskDetailRow(
                                icon: Icons.calendar_today_outlined,
                                label: 'Reported',
                                value:
                                    '${localizations.formatMediumDate(task.reportedAt)} at ${localizations.formatTimeOfDay(TimeOfDay.fromDateTime(task.reportedAt))}',
                              ),
                              _TaskDetailRow(
                                icon: Icons.event_outlined,
                                label: 'Due date',
                                value: localizations.formatMediumDate(task.dueAt),
                                isLast: true,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.medium),
                      _TaskTextCard(
                        title: 'Description',
                        icon: Icons.description_outlined,
                        text: task.description,
                      ),
                      const SizedBox(height: AppSpacing.medium),
                      _TaskTextCard(
                        title: 'Authority remarks',
                        icon: Icons.comment_outlined,
                        text: task.authorityRemarks,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xLarge,
                    AppSpacing.small,
                    AppSpacing.xLarge,
                    AppSpacing.medium,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          key: const ValueKey('maintenance-repair-update'),
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    MaintenanceRepairUpdateScreen(task: task),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit_note_rounded),
                          label: const Text('Update repair'),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.small),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          key: const ValueKey('maintenance-navigation-preview'),
                          onPressed: () => _showNavigationPreview(context),
                          icon: const Icon(Icons.navigation_rounded),
                          label: const Text('Navigate to location'),
                        ),
                      ),
                    ],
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

class _TaskBadge extends StatelessWidget {
  const _TaskBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium,
        vertical: AppSpacing.small,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: AppSpacing.xSmall),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _TaskDetailRow extends StatelessWidget {
  const _TaskDetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.medium),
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

class _TaskTextCard extends StatelessWidget {
  const _TaskTextCard({
    required this.title,
    required this.icon,
    required this.text,
  });

  final String title;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: AppSpacing.small),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: AppSpacing.small),
            Text(text),
          ],
        ),
      ),
    );
  }
}

Color _statusColor(BuildContext context, MaintenanceTaskStatus status) {
  final colors = Theme.of(context).colorScheme;

  return switch (status) {
    MaintenanceTaskStatus.pending => AppTheme.warningColor(context),
    MaintenanceTaskStatus.inProgress => colors.primary,
    MaintenanceTaskStatus.completed => AppTheme.successColor(context),
  };
}

Color _priorityColor(
  BuildContext context,
  MaintenanceTaskPriority priority,
) {
  final colors = Theme.of(context).colorScheme;

  return switch (priority) {
    MaintenanceTaskPriority.urgent => colors.error,
    MaintenanceTaskPriority.high => AppTheme.warningColor(context),
    MaintenanceTaskPriority.standard => colors.onSurfaceVariant,
  };
}
