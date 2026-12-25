import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/errors/failure_message.dart';
import 'package:travluv/core/permissions/permission_service.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    this.message,
    this.icon = LucideIcons.compass,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.md,
        children: [
          Icon(icon, size: 40, color: context.colors.primary),
          Text(
            title,
            style: context.text.titleMedium,
            textAlign: TextAlign.center,
          ),
          if (message != null)
            Text(
              message!,
              style: context.text.bodySmall,
              textAlign: TextAlign.center,
            ),
          if (actionLabel != null)
            AppButton(
              label: actionLabel!,
              onPressed: onAction,
              style: AppButtonStyle.outlined,
            ),
        ],
      ),
    ),
  );
}

class ErrorState extends ConsumerWidget {
  const ErrorState({required this.error, required this.onRetry, super.key});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final needsSettings =
        error is PermissionDeniedFailure &&
        (error as PermissionDeniedFailure).permanent;
    return EmptyState(
      icon: error is OfflineFailure
          ? LucideIcons.wifiOff
          : LucideIcons.circleAlert,
      title: failureMessage(context.l10n, error),
      actionLabel: needsSettings
          ? context.l10n.openSettings
          : context.l10n.retry,
      onAction: needsSettings
          ? ref.read(permissionServiceProvider).openSettings
          : onRetry,
    );
  }
}

/// Renders an [AsyncValue]. Data stays visible while it refreshes, and when a
/// refresh fails.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    required this.value,
    required this.onRetry,
    required this.builder,
    this.loading,
    super.key,
  });

  final AsyncValue<T> value;
  final VoidCallback onRetry;
  final Widget Function(T data) builder;
  final Widget? loading;

  @override
  Widget build(BuildContext context) => switch (value) {
    AsyncValue(hasValue: true, :final value) => builder(value as T),
    AsyncValue(:final error?) => ErrorState(error: error, onRetry: onRetry),
    _ => loading ?? const Center(child: CircularProgressIndicator()),
  };
}

/// Placeholder rows that match the shape of a stay list.
class ListSkeleton extends StatelessWidget {
  const ListSkeleton({this.itemCount = 4, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) => Skeletonizer(
    child: ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.lg),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.lg),
      itemBuilder: (_, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.sm,
        children: [
          const Bone(
            height: 160,
            width: double.infinity,
            borderRadius: AppRadius.medium,
          ),
          Bone.text(words: 3, style: context.text.titleMedium),
          Bone.text(words: 2, style: context.text.bodySmall),
        ],
      ),
    ),
  );
}
