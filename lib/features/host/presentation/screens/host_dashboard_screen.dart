import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class HostDashboardScreen extends ConsumerWidget {
  const HostDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hostDashboard)),
      body: AsyncView(
        value: ref.watch(hostDashboardProvider),
        onRetry: () => ref.invalidate(hostDashboardProvider),
        builder: (data) => RefreshIndicator(
          onRefresh: () => ref.refresh(hostDashboardProvider.future),
          child: ReadableBody(
            children: [
              Text(l10n.monthEarnings, style: context.text.bodySmall),
              Text(
                formatters.money(data.monthEarnings),
                style: context.text.displaySmall,
              ),
              for (final (label, value) in [
                (l10n.bookingRequests, formatters.number(data.pendingRequests)),
                (l10n.upcoming, formatters.number(data.upcomingStays)),
                (l10n.occupancy, '${data.occupancyPercent}%'),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                  child: Row(
                    children: [
                      Expanded(child: Text(label)),
                      Text(value, style: context.text.titleMedium),
                    ],
                  ),
                ),
              if (data.pendingRequests > 0)
                AppButton(
                  label: l10n.reviewRequests,
                  onPressed: () => context.go(AppRoutes.hostBookings),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
