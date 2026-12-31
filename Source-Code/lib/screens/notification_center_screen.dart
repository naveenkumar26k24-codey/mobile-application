import 'package:flutter/material.dart';

import '../data/notification_dummy_data.dart';
import '../models/signal_notification.dart';
import '../models/user_role.dart';
import '../theme/app_spacing.dart';
import '../widgets/app_page_header.dart';

class NotificationCenterScreen extends StatefulWidget {
  const NotificationCenterScreen({
    super.key,
    required this.role,
    this.onUnreadCountChanged,
    this.embedded = false,
  });

  final UserRole role;
  final ValueChanged<int>? onUnreadCountChanged;
  final bool embedded;

  @override
  State<NotificationCenterScreen> createState() =>
      _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  late final List<SignalNotification> _notifications = List.of(
    NotificationDummyData.forRole(widget.role),
  );

  int get _unreadCount =>
      _notifications.where((notification) => !notification.isRead).length;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onUnreadCountChanged?.call(_unreadCount);
    });
  }

  void _markRead(int index) {
    if (_notifications[index].isRead) return;
    setState(() {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    });
    widget.onUnreadCountChanged?.call(_unreadCount);
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear all notifications?'),
        content: const Text(
          'This removes the sample notifications from this screen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('notifications-clear-confirm'),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Clear all'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    setState(_notifications.clear);
    widget.onUnreadCountChanged?.call(0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final clearAllButton = TextButton.icon(
      key: const ValueKey('notifications-clear-all'),
      onPressed: _notifications.isEmpty ? null : _clearAll,
      icon: const Icon(Icons.delete_sweep_outlined),
      label: const Text('Clear all'),
    );
    final list = ListView(
      padding: AppSpacing.pageInsets,
      children: [
        if (widget.embedded)
          AppPageHeader(
            title: 'Notifications',
            subtitle: '${widget.role.label} updates • Dummy data',
            trailing: clearAllButton,
          )
        else
          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.role.label} updates • Dummy data',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
              clearAllButton,
            ],
          ),
        const SizedBox(height: AppSpacing.medium),
        Text(
          _notifications.isEmpty
              ? 'No notifications'
              : '$_unreadCount unread • ${_notifications.length} total',
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.large),
        if (_notifications.isEmpty)
          const _EmptyNotifications()
        else
          ...List.generate(
            _notifications.length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.medium),
              child: _NotificationCard(
                key: ValueKey('notification-${_notifications[index].id}'),
                notification: _notifications[index],
                onTap: () => _markRead(index),
              ),
            ),
          ),
      ],
    );

    if (widget.embedded) return list;

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 880),
            child: list,
          ),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final SignalNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground = notification.isRead
        ? colors.onSurfaceVariant
        : colors.onPrimaryContainer;
    final background = notification.isRead
        ? colors.surface
        : colors.primaryContainer;

    return Card(
      color: background,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.large),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: notification.isRead
                    ? colors.surfaceContainerHighest
                    : colors.primary,
                foregroundColor: notification.isRead
                    ? colors.onSurfaceVariant
                    : colors.onPrimary,
                child: Icon(notification.type.icon),
              ),
              const SizedBox(width: AppSpacing.medium),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notification.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: foreground,
                        fontWeight: notification.isRead
                            ? FontWeight.w600
                            : FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      notification.message,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Wrap(
                      spacing: AppSpacing.small,
                      runSpacing: AppSpacing.xSmall,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          notification.type.label,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 14,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(width: AppSpacing.xSmall),
                            Flexible(
                              child: Text(
                                notification.timestamp,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(color: colors.onSurfaceVariant),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          notification.isRead ? 'Read' : 'Unread',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: notification.isRead
                                    ? colors.onSurfaceVariant
                                    : colors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (!notification.isRead) ...[
                const SizedBox(width: AppSpacing.small),
                Icon(Icons.circle, size: 10, color: colors.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xLarge),
        child: Column(
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 38,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'You’re all caught up',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'New report and repair updates will appear here.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
