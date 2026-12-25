import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/core/notifications/push_service.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/features/payments/presentation/providers/payment_controller.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class PaymentResultScreen extends ConsumerWidget {
  const PaymentResultScreen({
    required this.bookingId,
    required this.outcome,
    super.key,
  });

  final String bookingId;

  /// From the URL, so it is only a hint. The booking has the last word.
  final PaymentOutcome outcome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final paymentStatus = ref
        .watch(bookingDetailsProvider(bookingId))
        .value
        ?.paymentStatus;
    final confirmed = paymentStatus == PaymentStatus.succeeded;
    final shown = confirmed
        ? PaymentOutcome.paid
        : (outcome == PaymentOutcome.paid
              ? PaymentOutcome.processing
              : outcome);

    final (icon, title, message) = switch (shown) {
      PaymentOutcome.paid => (
        LucideIcons.circleCheck,
        l10n.paymentPaidTitle,
        l10n.paymentPaidMessage,
      ),
      PaymentOutcome.processing => (
        LucideIcons.clock,
        l10n.paymentProcessingTitle,
        l10n.paymentProcessingMessage,
      ),
      PaymentOutcome.cancelled => (
        LucideIcons.circleX,
        l10n.paymentCancelledTitle,
        l10n.paymentCancelledMessage,
      ),
      PaymentOutcome.failed => (
        LucideIcons.circleAlert,
        l10n.paymentFailedTitle,
        l10n.paymentFailedMessage,
      ),
    };
    final canRetry =
        shown == PaymentOutcome.cancelled || shown == PaymentOutcome.failed;
    final payment = paymentControllerProvider(bookingId);
    ref.watch(payment);

    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false),
      body: ReadableBody(
        children: [
          Icon(icon, size: 56, color: context.colors.primary),
          Text(
            title,
            style: context.text.headlineSmall,
            textAlign: TextAlign.center,
          ),
          Text(message, textAlign: TextAlign.center),
          if (canRetry)
            AppButton(
              label: l10n.payAgain,
              style: AppButtonStyle.accent,
              onPressed: () async {
                final next = await ref.read(payment.notifier).pay();
                if (context.mounted) {
                  context.go(AppRoutes.paymentResult(bookingId, next));
                }
              },
            ),
          if (shown == PaymentOutcome.processing)
            AppButton(
              label: l10n.checkStatus,
              onPressed: () =>
                  ref.refresh(bookingDetailsProvider(bookingId).future),
            ),
          // The first moment a notification is clearly useful, so this is
          // where the permission is requested.
          if (shown == PaymentOutcome.paid)
            AppButton(
              label: l10n.notifyMe,
              icon: LucideIcons.bell,
              style: AppButtonStyle.outlined,
              onPressed: ref.read(pushServiceProvider).enable,
            ),
          AppButton(
            label: l10n.viewBooking,
            style: canRetry ? AppButtonStyle.text : AppButtonStyle.primary,
            onPressed: () => context.go(AppRoutes.trip(bookingId)),
          ),
        ],
      ),
    );
  }
}
