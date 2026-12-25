import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/bookings/presentation/widgets/booking_tile.dart';
import 'package:travluv/features/bookings/presentation/widgets/stay_period_text.dart';
import 'package:travluv/features/cancellations/cancellation.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/presentation/providers/payment_controller.dart';
import 'package:travluv/features/refunds/refund.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_dialogs.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class TripDetailsScreen extends ConsumerWidget {
  const TripDetailsScreen({required this.bookingId, super.key});

  final String bookingId;

  Future<void> _pay(BuildContext context, WidgetRef ref) async {
    final outcome = await ref
        .read(paymentControllerProvider(bookingId).notifier)
        .pay();
    if (context.mounted) {
      context.go(AppRoutes.paymentResult(bookingId, outcome));
    }
  }

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final provider = cancellationControllerProvider(bookingId);
    // Always a fresh quote: refund amounts drop as the stay gets closer.
    final quote = await ref.refresh(provider.future);
    if (!context.mounted) return;
    final l10n = context.l10n;
    final formatters = ref.read(formattersProvider);
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.cancelBookingTitle,
      message: l10n.cancelBookingMessage(
        formatters.money(quote.refundAmount),
        formatters.money(quote.fee),
      ),
      confirmLabel: l10n.cancelBooking,
      destructive: true,
    );
    if (!confirmed) return;
    await ref.read(provider.notifier).confirm(quote);
    if (context.mounted) context.showMessage(l10n.bookingCancelled);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final provider = bookingDetailsProvider(bookingId);
    ref
      ..watch(paymentControllerProvider(bookingId))
      ..listen(cancellationControllerProvider(bookingId), (_, _) {});
    return Scaffold(
      appBar: AppBar(title: Text(l10n.booking)),
      body: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (booking) => ReadableBody(
          children: [
            AppImage(
              booking.thumbnailUrl,
              aspectRatio: 16 / 9,
              borderRadius: AppRadius.medium,
            ),
            Text(booking.propertyName, style: context.text.headlineSmall),
            Text(
              bookingStatusLabel(l10n, booking.status),
              style: context.text.titleSmall?.copyWith(
                color: context.colors.primary,
              ),
            ),
            StayPeriodText(stay: booking.stay, timezone: booking.timezone),
            Text(
              '${l10n.guestCount(booking.guests)} · '
              '${l10n.roomCount(booking.rooms)}',
            ),
            Text(l10n.bookingReference(booking.reference)),
            Text(
              '${l10n.total}: '
              '${ref.watch(formattersProvider).money(booking.total)}',
              style: context.text.titleMedium,
            ),
            if (_mayHaveRefund(booking)) _RefundCard(bookingId: bookingId),
            if (booking.awaitsPayment)
              AppButton(
                label: l10n.completePayment,
                style: AppButtonStyle.accent,
                onPressed: () => _pay(context, ref),
              ),
            if (booking.canReview)
              AppButton(
                label: l10n.writeReview,
                icon: LucideIcons.star,
                onPressed: () => context.push(AppRoutes.tripReview(bookingId)),
              ),
            AppButton(
              label: l10n.viewStay,
              style: AppButtonStyle.outlined,
              onPressed: () =>
                  context.push(AppRoutes.property(booking.propertyId)),
            ),
            if (booking.canCancel)
              AppButton(
                label: l10n.cancelBooking,
                style: AppButtonStyle.text,
                onPressed: () => _cancel(context, ref),
              ),
          ],
        ),
      ),
    );
  }

  bool _mayHaveRefund(Booking booking) =>
      (booking.status == BookingStatus.cancelled ||
          booking.status == BookingStatus.declined) &&
      booking.paymentStatus != PaymentStatus.pending &&
      booking.paymentStatus != PaymentStatus.failed;
}

class _RefundCard extends ConsumerWidget {
  const _RefundCard({required this.bookingId});

  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final formatters = ref.watch(formattersProvider);
    final provider = bookingRefundProvider(bookingId);
    return Card(
      child: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (refund) => ListTile(
          leading: const Icon(LucideIcons.undo2),
          title: Text(l10n.refundOf(formatters.money(refund.amount))),
          subtitle: Text(
            [
              switch (refund.status) {
                RefundStatus.pending ||
                RefundStatus.processing => l10n.statusProcessing,
                RefundStatus.completed => l10n.statusCompleted,
                RefundStatus.failed => l10n.refundFailed,
              },
              if (refund.expectedBy != null)
                l10n.expectedBy(formatters.date(refund.expectedBy!)),
            ].join(' · '),
          ),
        ),
      ),
    );
  }
}
