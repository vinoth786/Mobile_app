import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/host/data/repositories/host_repository_impl.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'host_providers.g.dart';

@riverpod
Future<HostDashboard> hostDashboard(Ref ref) =>
    ref.watch(hostRepositoryProvider).dashboard();

@riverpod
Future<HostEarnings> hostEarnings(Ref ref) =>
    ref.watch(hostRepositoryProvider).earnings();

@riverpod
Future<List<HostProperty>> hostProperties(Ref ref) =>
    ref.watch(hostRepositoryProvider).properties();

@riverpod
Future<List<HostRoom>> hostRooms(Ref ref, String propertyId) =>
    ref.watch(hostRepositoryProvider).rooms(propertyId);

@riverpod
Future<List<HostSlot>> hostSlots(Ref ref, String roomId) =>
    ref.watch(hostRepositoryProvider).slots(roomId);

/// One month, keyed by its first day.
@riverpod
Future<List<CalendarDay>> hostCalendar(
  Ref ref,
  String roomId,
  DateTime month,
) => ref
    .watch(hostRepositoryProvider)
    .calendar(
      roomId,
      from: month,
      to: DateTime.utc(month.year, month.month + 1, 0),
    );

@riverpod
class HostBookings extends _$HostBookings with PaginationMixin<Booking> {
  @override
  Future<PagedState<Booking>> build({required bool pendingOnly}) => loadFirst();

  @override
  Future<Paged<Booking>> fetchPage(String? cursor) => ref
      .read(hostRepositoryProvider)
      .bookings(pendingOnly: pendingOnly, cursor: cursor);

  Future<void> decide(String bookingId, {required bool accept}) async {
    final link = ref.keepAlive();
    try {
      await ref.read(hostRepositoryProvider).decide(bookingId, accept: accept);
      ref
        ..invalidate(hostDashboardProvider)
        ..invalidate(hostBookingsProvider);
    } finally {
      link.close();
    }
  }
}
