import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';

class AuthorityReportStatusChip extends StatelessWidget {
  const AuthorityReportStatusChip({super.key, required this.status});

  final AuthorityReportStatus status;

  @override
  Widget build(BuildContext context) {
    final color = authorityReportStatusColor(context, status);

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

Color authorityReportStatusColor(
  BuildContext context,
  AuthorityReportStatus status,
) {
  final colors = Theme.of(context).colorScheme;

  return switch (status) {
    AuthorityReportStatus.submitted => AppTheme.warningColor(context),
    AuthorityReportStatus.underReview => colors.primary,
    AuthorityReportStatus.verified => colors.secondary,
    AuthorityReportStatus.assigned => AppTheme.warningColor(context),
    AuthorityReportStatus.inProgress => colors.primary,
    AuthorityReportStatus.resolved => AppTheme.successColor(context),
    AuthorityReportStatus.rejected => colors.error,
  };
}
