import '../models/signal_notification.dart';
import '../models/user_role.dart';

abstract final class NotificationDummyData {
  static List<SignalNotification> forRole(UserRole role) {
    return switch (role) {
      UserRole.citizen => const [
          SignalNotification(
            id: 'citizen-submitted',
            type: SignalNotificationType.reportSubmitted,
            title: 'Report received',
            message: 'Your report for Cedar Avenue & 8th Street was submitted.',
            timestamp: '12 minutes ago',
          ),
          SignalNotification(
            id: 'citizen-verified',
            type: SignalNotificationType.reportVerified,
            title: 'Report verified',
            message: 'The traffic authority verified your signal report.',
            timestamp: '1 hour ago',
          ),
          SignalNotification(
            id: 'citizen-rejected',
            type: SignalNotificationType.reportRejected,
            title: 'More information needed',
            message: 'Your report could not be verified. Review the remarks.',
            timestamp: 'Yesterday',
            isRead: true,
          ),
          SignalNotification(
            id: 'citizen-assigned',
            type: SignalNotificationType.reportAssigned,
            title: 'Repair team assigned',
            message: 'A maintenance team has been assigned to your report.',
            timestamp: 'Yesterday',
          ),
          SignalNotification(
            id: 'citizen-resolved',
            type: SignalNotificationType.reportResolved,
            title: 'Signal repair resolved',
            message: 'The reported issue at Pine Street & Market Road is fixed.',
            timestamp: '2 days ago',
            isRead: true,
          ),
        ],
      UserRole.trafficAuthority => const [
          SignalNotification(
            id: 'authority-submitted',
            type: SignalNotificationType.reportSubmitted,
            title: 'New citizen report',
            message: 'A signal fault was reported at Cedar Avenue & 8th Street.',
            timestamp: '8 minutes ago',
          ),
          SignalNotification(
            id: 'authority-verified',
            type: SignalNotificationType.reportVerified,
            title: 'Report verified',
            message: 'Report SS-2412 is ready for maintenance assignment.',
            timestamp: '45 minutes ago',
          ),
          SignalNotification(
            id: 'authority-rejected',
            type: SignalNotificationType.reportRejected,
            title: 'Report rejected',
            message: 'A duplicate report was rejected with review remarks.',
            timestamp: '3 hours ago',
            isRead: true,
          ),
          SignalNotification(
            id: 'authority-assigned',
            type: SignalNotificationType.reportAssigned,
            title: 'Repair assignment updated',
            message: 'Work order MT-4108 is assigned to the north district team.',
            timestamp: 'Yesterday',
          ),
          SignalNotification(
            id: 'authority-resolved',
            type: SignalNotificationType.reportResolved,
            title: 'Repair marked resolved',
            message: 'A completed signal repair was confirmed at Elm Street.',
            timestamp: '2 days ago',
            isRead: true,
          ),
        ],
      UserRole.maintenanceTeam => const [
          SignalNotification(
            id: 'maintenance-submitted',
            type: SignalNotificationType.reportSubmitted,
            title: 'New signal report received',
            message: 'A citizen report is awaiting authority review.',
            timestamp: '20 minutes ago',
            isRead: true,
          ),
          SignalNotification(
            id: 'maintenance-verified',
            type: SignalNotificationType.reportVerified,
            title: 'Report verified',
            message: 'The authority verified a signal fault for field review.',
            timestamp: '1 hour ago',
            isRead: true,
          ),
          SignalNotification(
            id: 'maintenance-rejected',
            type: SignalNotificationType.reportRejected,
            title: 'Report rejected',
            message: 'A report was rejected before a repair task was created.',
            timestamp: 'Yesterday',
            isRead: true,
          ),
          SignalNotification(
            id: 'maintenance-assigned',
            type: SignalNotificationType.reportAssigned,
            title: 'Repair task assigned',
            message: 'Task MT-4108 at Cedar Avenue is ready for your team.',
            timestamp: '15 minutes ago',
          ),
          SignalNotification(
            id: 'maintenance-resolved',
            type: SignalNotificationType.reportResolved,
            title: 'Repair marked resolved',
            message: 'A signal repair was completed at Union Boulevard.',
            timestamp: '2 days ago',
            isRead: true,
          ),
        ],
    };
  }

  static int unreadCountFor(UserRole role) {
    return forRole(role).where((notification) => !notification.isRead).length;
  }
}
