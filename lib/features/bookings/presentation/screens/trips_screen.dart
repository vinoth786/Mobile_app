import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/domain/repositories/booking_repository.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/bookings/presentation/widgets/booking_tile.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/paged_list_view.dart';

class TripsScreen extends StatelessWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: BookingScope.values.length,
    child: Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.trips),
        bottom: TabBar(
          tabs: [
            Tab(text: context.l10n.upcoming),
            Tab(text: context.l10n.past),
          ],
        ),
      ),
      body: TabBarView(
        children: [
          for (final scope in BookingScope.values) _TripList(scope: scope),
        ],
      ),
    ),
  );
}

class _TripList extends ConsumerWidget {
  const _TripList({required this.scope});

  final BookingScope scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = bookingListProvider(scope);
    return PagedListView<Booking>(
      value: ref.watch(provider),
      onLoadMore: () => ref.read(provider.notifier).loadMore(),
      onRefresh: () => ref.refresh(provider.future),
      itemBuilder: (context, booking) => BookingTile(
        booking: booking,
        onTap: () => context.push(AppRoutes.trip(booking.id)),
      ),
      empty: EmptyState(
        icon: LucideIcons.luggage,
        title: context.l10n.noTripsTitle,
        message: context.l10n.noTripsMessage,
        actionLabel: context.l10n.exploreStays,
        onAction: () => context.go(AppRoutes.search),
      ),
    );
  }
}
