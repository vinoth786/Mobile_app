import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class HostEarningsScreen extends ConsumerWidget {
  const HostEarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.earnings)),
      body: AsyncView(
        value: ref.watch(hostEarningsProvider),
        onRetry: () => ref.invalidate(hostEarningsProvider),
        builder: (data) => ReadableBody(
          children: [
            Text(l10n.availableBalance, style: context.text.bodySmall),
            Text(
              formatters.money(data.available),
              style: context.text.displaySmall,
            ),
            Text('${l10n.pendingBalance}: ${formatters.money(data.pending)}'),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(LucideIcons.landmark),
              title: Text(l10n.payoutAccount),
              subtitle: Text(
                data.payoutAccountLabel ?? l10n.payoutAccountMissing,
              ),
            ),
            Text(l10n.payouts, style: context.text.titleLarge),
            if (data.payouts.isEmpty) Text(l10n.noPayouts),
            for (final payout in data.payouts)
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(formatters.date(payout.date)),
                subtitle: Text(switch (payout.status) {
                  PayoutStatus.scheduled => l10n.payoutScheduled,
                  PayoutStatus.processing => l10n.statusProcessing,
                  PayoutStatus.paid => l10n.payoutPaid,
                  PayoutStatus.failed => l10n.payoutFailed,
                }),
                trailing: Text(formatters.money(payout.amount)),
              ),
          ],
        ),
      ),
    );
  }
}
