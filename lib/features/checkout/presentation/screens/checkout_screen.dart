import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/errors/app_failure.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/widgets/stay_period_text.dart';
import 'package:travluv/features/checkout/presentation/providers/checkout_controller.dart';
import 'package:travluv/features/payments/presentation/providers/payment_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/models/money.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({required this.draft, super.key});

  final BookingDraft draft;

  Future<void> _submit(BuildContext context, WidgetRef ref, Quote quote) async {
    final Booking booking;
    try {
      booking = await ref
          .read(checkoutControllerProvider(draft).notifier)
          .reserve(quote);
    } on ConflictFailure {
      // Sold out or repriced meanwhile: show the current offer.
      ref.invalidate(checkoutQuoteProvider(draft));
      rethrow;
    }
    if (!context.mounted) return;
    if (!booking.awaitsPayment) {
      return context.go(AppRoutes.trip(booking.id));
    }
    final outcome = await ref
        .read(paymentControllerProvider(booking.id).notifier)
        .pay();
    if (context.mounted) {
      context.go(AppRoutes.paymentResult(booking.id, outcome));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = checkoutQuoteProvider(draft);
    final payments = ref.watch(
      appConfigProvider.select((config) => config.features.onlinePayments),
    );
    // Keep both notifiers alive while the screen is open.
    final booking = ref.watch(checkoutControllerProvider(draft));
    if (booking != null) ref.watch(paymentControllerProvider(booking.id));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkout)),
      body: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (quote) => ReadableBody(
          children: [
            Text(quote.propertyName, style: context.text.headlineSmall),
            StayPeriodText(
              stay: draft.stay,
              timezone: quote.timezone,
              style: context.text.bodyLarge,
            ),
            Text(
              '${l10n.guestCount(draft.guests)} · ${l10n.roomCount(draft.rooms)}',
            ),
            const Divider(),
            for (final line in quote.lines)
              _PriceRow(label: line.label, amount: line.amount),
            _PriceRow(label: l10n.total, amount: quote.total, emphasized: true),
            if (quote.cancellationPolicy != null)
              Text(quote.cancellationPolicy!, style: context.text.bodySmall),
            if (payments)
              AppButton(
                label: l10n.payAmount(
                  ref.watch(formattersProvider).money(quote.total),
                ),
                style: AppButtonStyle.accent,
                onPressed: () => _submit(context, ref, quote),
              )
            else
              Text(l10n.paymentsUnavailable),
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends ConsumerWidget {
  const _PriceRow({
    required this.label,
    required this.amount,
    this.emphasized = false,
  });

  final String label;
  final Money amount;
  final bool emphasized;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final style = emphasized
        ? context.text.titleMedium
        : context.text.bodyMedium;
    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(ref.watch(formattersProvider).money(amount), style: style),
      ],
    );
  }
}
