import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/bookings/data/repositories/booking_repository_impl.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/bookings/domain/repositories/booking_repository.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'booking_providers.g.dart';

@riverpod
class BookingList extends _$BookingList with PaginationMixin<Booking> {
  @override
  Future<PagedState<Booking>> build(BookingScope scope) {
    ref.watch(currentUserIdProvider);
    return loadFirst();
  }

  @override
  Future<Paged<Booking>> fetchPage(String? cursor) =>
      ref.read(bookingRepositoryProvider).list(scope, cursor: cursor);
}

@riverpod
Future<Booking> bookingDetails(Ref ref, String id) =>
    ref.watch(bookingRepositoryProvider).byId(id);

/// Call after anything that changes a booking.
extension BookingInvalidation on Ref {
  void invalidateBooking(String id) {
    invalidate(bookingDetailsProvider(id));
    invalidate(bookingListProvider);
  }
}
