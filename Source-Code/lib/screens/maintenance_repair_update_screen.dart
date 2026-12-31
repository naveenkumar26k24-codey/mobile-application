import 'package:flutter/material.dart';

import '../models/maintenance_task.dart';
import '../theme/app_spacing.dart';
import '../widgets/authority_report_photo_preview.dart';

class MaintenanceRepairUpdateScreen extends StatefulWidget {
  const MaintenanceRepairUpdateScreen({
    super.key,
    required this.task,
  });

  final MaintenanceTask task;

  @override
  State<MaintenanceRepairUpdateScreen> createState() =>
      _MaintenanceRepairUpdateScreenState();
}

class _MaintenanceRepairUpdateScreenState
    extends State<MaintenanceRepairUpdateScreen> {
  static const _statuses = ['Assigned', 'In progress', 'Resolved'];

  late String _selectedStatus = switch (widget.task.status) {
    MaintenanceTaskStatus.pending => 'Assigned',
    MaintenanceTaskStatus.inProgress => 'In progress',
    MaintenanceTaskStatus.completed => 'Resolved',
  };
  bool _completionConfirmed = false;

  Future<void> _confirmUpdate() async {
    final selectedStatus = _selectedStatus;
    final isResolving = selectedStatus == 'Resolved';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const ValueKey('repair-update-confirmation'),
        icon: Icon(
          isResolving ? Icons.task_alt_rounded : Icons.sync_rounded,
        ),
        title: Text(
          isResolving ? 'Confirm repair completion?' : 'Save repair update?',
        ),
        content: Text(
          isResolving
              ? 'Mark this repair as resolved? This is a frontend-only demo; no update will be sent or stored.'
              : 'Set this repair status to $selectedStatus? This is a frontend-only demo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('repair-update-confirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(isResolving ? 'Confirm completion' : 'Save update'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    if (isResolving) {
      setState(() => _completionConfirmed = true);
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            isResolving
                ? 'Repair completion confirmed for this demo only.'
                : 'Repair status update confirmed for this demo only.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Update repair')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: AppSpacing.pageInsets,
                    children: [
                      Text(
                        'Record repair progress',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: AppSpacing.xSmall),
                      Text(
                        'Add a status and repair notes for this assigned signal task.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.large),
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppSpacing.large),
                          child: Row(
                            children: [
                              Icon(
                                Icons.traffic_rounded,
                                color: colors.primary,
                              ),
                              const SizedBox(width: AppSpacing.medium),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      widget.task.id,
                                      style:
                                          Theme.of(context).textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: AppSpacing.xSmall),
                                    Text(
                                      widget.task.junctionName,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.large),
                      DropdownButtonFormField<String>(
                        key: const ValueKey('repair-status-dropdown'),
                        value: _selectedStatus,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Repair status',
                          prefixIcon: Icon(Icons.track_changes_rounded),
                        ),
                        items: _statuses
                            .map(
                              (status) => DropdownMenuItem(
                                value: status,
                                child: Text(status),
                              ),
                            )
                            .toList(),
                        onChanged: (status) {
                          if (status == null) return;
                          setState(() {
                            _selectedStatus = status;
                            _completionConfirmed = false;
                          });
                        },
                      ),
                      const SizedBox(height: AppSpacing.large),
                      TextField(
                        key: const ValueKey('repair-notes-field'),
                        minLines: 3,
                        maxLines: 5,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          labelText: 'Repair notes',
                          hintText:
                              'Describe the inspection, repair, and final checks.',
                          alignLabelWithHint: true,
                          prefixIcon: Padding(
                            padding: EdgeInsets.only(bottom: 52),
                            child: Icon(Icons.edit_note_rounded),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xLarge),
                      Text(
                        'After-repair photo',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.small),
                      AuthorityReportPhotoPreview(
                        reportId: 'after-${widget.task.id}',
                        junctionName: widget.task.junctionName,
                        photoName: 'after-repair-${widget.task.id}.jpg',
                        height: 190,
                      ),
                      const SizedBox(height: AppSpacing.small),
                      Text(
                        'Illustrative demo preview only; no photo is uploaded or saved.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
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
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      key: const ValueKey('repair-update-submit'),
                      onPressed:
                          _completionConfirmed ? null : _confirmUpdate,
                      icon: Icon(
                        _selectedStatus == 'Resolved'
                            ? Icons.task_alt_rounded
                            : Icons.save_outlined,
                      ),
                      label: Text(
                        _completionConfirmed
                            ? 'Completion confirmed'
                            : _selectedStatus == 'Resolved'
                                ? 'Confirm completion'
                                : 'Save repair update',
                      ),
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
