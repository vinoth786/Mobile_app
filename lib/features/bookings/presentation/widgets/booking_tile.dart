import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/widgets/stay_period_text.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';

String bookingStatusLabel(AppLocalizations l10n, BookingStatus status) =>
    switch (status) {
      BookingStatus.pendingPayment => l10n.statusPendingPayment,
      BookingStatus.pendingHost => l10n.statusPendingHost,
      BookingStatus.confirmed => l10n.statusConfirmed,
      BookingStatus.completed => l10n.statusCompleted,
      BookingStatus.cancelled => l10n.statusCancelled,
      BookingStatus.declined => l10n.statusDeclined,
      BookingStatus.expired => l10n.statusExpired,
      BookingStatus.unknown => l10n.statusProcessing,
    };

class BookingTile extends StatelessWidget {
  const BookingTile({
    required this.booking,
    this.onTap,
    this.footer,
    super.key,
  });

  final Booking booking;
  final VoidCallback? onTap;
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.md,
              children: [
                SizedBox.square(
                  dimension: 72,
                  child: AppImage(
                    booking.thumbnailUrl,
                    borderRadius: AppRadius.small,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(
                        booking.guestName ?? booking.propertyName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.titleSmall,
                      ),
                      if (booking.guestName != null)
                        Text(
                          booking.propertyName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.text.bodySmall,
                        ),
                      StayPeriodText(
                        stay: booking.stay,
                        timezone: booking.timezone,
                        style: context.text.bodySmall,
                      ),
                      Text(
                        bookingStatusLabel(context.l10n, booking.status),
                        style: context.text.labelMedium?.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            ?footer,
          ],
        ),
      ),
    ),
  );
}
