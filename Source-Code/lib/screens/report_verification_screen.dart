import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import '../theme/app_spacing.dart';
import '../widgets/authority_report_photo_preview.dart';
import '../widgets/authority_report_status_chip.dart';

class ReportVerificationScreen extends StatefulWidget {
  const ReportVerificationScreen({
    super.key,
    required this.report,
  });

  final AuthorityReport report;

  @override
  State<ReportVerificationScreen> createState() =>
      _ReportVerificationScreenState();
}

class _ReportVerificationScreenState extends State<ReportVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final _remarksController = TextEditingController(
    text: widget.report.reviewRemarks ?? '',
  );

  AuthorityReport get _report => widget.report;

  bool get _canReview => _report.status.canBeReviewed;

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _confirmDecision(AuthorityReportStatus decision) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final rejecting = decision == AuthorityReportStatus.rejected;
    final remarks = _remarksController.text.trim();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: Icon(
          rejecting ? Icons.cancel_outlined : Icons.verified_outlined,
          color: rejecting
              ? Theme.of(dialogContext).colorScheme.error
              : Theme.of(dialogContext).colorScheme.primary,
        ),
        title: Text(rejecting ? 'Reject this report?' : 'Verify this report?'),
        content: Text(
          '${_report.id} will be marked ${decision.label.toLowerCase()} in this local demo.\n\nReviewer remarks: $remarks',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: rejecting
                ? FilledButton.styleFrom(
                    backgroundColor: Theme.of(dialogContext).colorScheme.error,
                  )
                : null,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(rejecting ? 'Reject report' : 'Verify report'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    Navigator.of(context).pop(
      _report.copyWith(
        status: decision,
        reviewRemarks: remarks,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final reportedDate = MaterialLocalizations.of(context)
        .formatMediumDate(_report.reportedAt);

    return Scaffold(
      appBar: AppBar(title: const Text('Verify report')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              children: [
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      padding: AppSpacing.pageInsets,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                _report.id,
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ),
                            AuthorityReportStatusChip(status: _report.status),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.small),
                        Text(
                          'Citizen-submitted traffic signal report',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.large),
                        AuthorityReportPhotoPreview(
                          reportId: _report.id,
                          junctionName: _report.junctionName,
                          photoName: _report.photoName,
                          height: 210,
                        ),
                        if (_report.photoName != null) ...[
                          const SizedBox(height: AppSpacing.small),
                          Text(
                            '${_report.photoName} • Local demo preview only.',
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: colors.onSurfaceVariant,
                                    ),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.large),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.large),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Report information',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSpacing.large),
                                _VerificationDetail(
                                  icon: Icons.alt_route_rounded,
                                  label: 'Junction',
                                  value: _report.junctionName,
                                ),
                                _VerificationDetail(
                                  icon: Icons.location_on_outlined,
                                  label: 'Location',
                                  value: _report.location,
                                ),
                                _VerificationDetail(
                                  icon: Icons.tag_rounded,
                                  label: 'Signal ID',
                                  value: _report.signalId,
                                ),
                                _VerificationDetail(
                                  icon: Icons.warning_amber_rounded,
                                  label: 'Fault type',
                                  value: _report.faultType,
                                ),
                                _VerificationDetail(
                                  icon: Icons.map_outlined,
                                  label: 'District',
                                  value: _report.district,
                                ),
                                _VerificationDetail(
                                  icon: Icons.calendar_today_outlined,
                                  label: 'Submitted',
                                  value:
                                      '$reportedDate at ${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(_report.reportedAt))}',
                                  isLast: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.large),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Citizen description',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSpacing.small),
                                Text(_report.details),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.medium),
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(AppSpacing.large),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Reviewer remarks',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                const SizedBox(height: AppSpacing.small),
                                TextFormField(
                                  key: const ValueKey('verification-remarks'),
                                  controller: _remarksController,
                                  enabled: _canReview,
                                  minLines: 3,
                                  maxLines: 5,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  decoration: const InputDecoration(
                                    hintText:
                                        'Add the reason or verification notes',
                                    alignLabelWithHint: true,
                                  ),
                                  validator: (value) {
                                    if (_canReview &&
                                        (value == null ||
                                            value.trim().isEmpty)) {
                                      return 'Enter reviewer remarks before continuing.';
                                    }
                                    return null;
                                  },
                                ),
                                if (!_canReview &&
                                    _report.reviewRemarks != null) ...[
                                  const SizedBox(height: AppSpacing.small),
                                  Text(
                                    'Saved demo review: ${_report.reviewRemarks}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.xLarge,
                    AppSpacing.small,
                    AppSpacing.xLarge,
                    AppSpacing.medium,
                  ),
                  child: _canReview
                      ? Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                key: const ValueKey('reject-report'),
                                onPressed: () => _confirmDecision(
                                  AuthorityReportStatus.rejected,
                                ),
                                icon: const Icon(Icons.close_rounded),
                                label: const Text('Reject'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: colors.error,
                                  side: BorderSide(color: colors.error),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.medium),
                            Expanded(
                              child: FilledButton.icon(
                                key: const ValueKey('verify-report'),
                                onPressed: () => _confirmDecision(
                                  AuthorityReportStatus.verified,
                                ),
                                icon: const Icon(Icons.verified_outlined),
                                label: const Text('Verify'),
                              ),
                            ),
                          ],
                        )
                      : Text(
                          'This report is already ${_report.status.label.toLowerCase()}. Review actions are unavailable.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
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

class _VerificationDetail extends StatelessWidget {
  const _VerificationDetail({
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
