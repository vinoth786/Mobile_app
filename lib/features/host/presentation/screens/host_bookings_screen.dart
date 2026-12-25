import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/presentation/widgets/booking_tile.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/paged_list_view.dart';

class HostBookingsScreen extends StatelessWidget {
  const HostBookingsScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 2,
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.bookings),
        bottom: TabBar(
          tabs: [
            Tab(text: context.l10n.bookingRequests),
            Tab(text: context.l10n.allBookings),
          ],
        ),
      ),
      body: const TabBarView(
        children: [
          _HostBookingList(pendingOnly: true),
          _HostBookingList(pendingOnly: false),
        ],
      ),
    ),
  );
}

class _HostBookingList extends ConsumerWidget {
  const _HostBookingList({required this.pendingOnly});

  final bool pendingOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = hostBookingsProvider(pendingOnly: pendingOnly);
    final controller = ref.read(provider.notifier);
    return PagedListView<Booking>(
      value: ref.watch(provider),
      onLoadMore: controller.loadMore,
      onRefresh: () => ref.refresh(provider.future),
      itemBuilder: (context, booking) => BookingTile(
        booking: booking,
        footer: booking.status == BookingStatus.pendingHost
            ? Row(
                spacing: AppSpacing.md,
                children: [
                  Expanded(
                    child: AppButton(
                      label: context.l10n.decline,
                      style: AppButtonStyle.outlined,
                      onPressed: () =>
                          controller.decide(booking.id, accept: false),
                    ),
                  ),
                  Expanded(
                    child: AppButton(
                      label: context.l10n.accept,
                      onPressed: () =>
                          controller.decide(booking.id, accept: true),
                    ),
                  ),
                ],
              )
            : null,
      ),
      empty: EmptyState(
        icon: LucideIcons.calendarCheck,
        title: context.l10n.noBookings,
      ),
    );
  }
}
