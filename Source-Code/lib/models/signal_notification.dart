import 'package:flutter/material.dart';

enum SignalNotificationType {
  reportSubmitted,
  reportVerified,
  reportRejected,
  reportAssigned,
  reportResolved,
}

extension SignalNotificationTypeDetails on SignalNotificationType {
  String get label => switch (this) {
        SignalNotificationType.reportSubmitted => 'Report submitted',
        SignalNotificationType.reportVerified => 'Report verified',
        SignalNotificationType.reportRejected => 'Report rejected',
        SignalNotificationType.reportAssigned => 'Report assigned',
        SignalNotificationType.reportResolved => 'Report resolved',
      };

  IconData get icon => switch (this) {
        SignalNotificationType.reportSubmitted => Icons.send_outlined,
        SignalNotificationType.reportVerified => Icons.verified_outlined,
        SignalNotificationType.reportRejected => Icons.cancel_outlined,
        SignalNotificationType.reportAssigned => Icons.assignment_ind_outlined,
        SignalNotificationType.reportResolved => Icons.task_alt_rounded,
      };
}

class SignalNotification {
  const SignalNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.timestamp,
    this.isRead = false,
  });

  final String id;
  final SignalNotificationType type;
  final String title;
  final String message;
  final String timestamp;
  final bool isRead;

  SignalNotification copyWith({bool? isRead}) {
    return SignalNotification(
      id: id,
      type: type,
      title: title,
      message: message,
      timestamp: timestamp,
      isRead: isRead ?? this.isRead,
    );
  }
}
