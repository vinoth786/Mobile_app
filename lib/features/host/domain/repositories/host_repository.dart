import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/shared/models/money.dart';

abstract interface class HostRepository {
  Future<HostDashboard> dashboard();
  Future<HostEarnings> earnings();

  Future<List<HostProperty>> properties();
  Future<HostProperty> createProperty(
    PropertyInput input, {
    required String idempotencyKey,
  });
  Future<HostProperty> updateProperty(String id, PropertyInput input);
  Future<void> addPhotos(String propertyId, List<String> uploadIds);
  Future<void> setVideo(
    String propertyId, {
    required String videoUploadId,
    String? posterUploadId,
  });

  /// Sends the proof of ownership and asks for the listing to be reviewed.
  Future<void> submitForReview(String propertyId, String documentUploadId);

  Future<List<HostRoom>> rooms(String propertyId);
  Future<void> addRoom(
    String propertyId, {
    required String name,
    required int maxGuests,
    required int units,
    required Money pricePerNight,
    required String idempotencyKey,
  });

  Future<List<CalendarDay>> calendar(
    String roomId, {
    required DateTime from,
    required DateTime to,
  });
  Future<void> updateDay(
    String roomId,
    DateTime date, {
    required int available,
    required Money price,
    required bool closed,
  });

  Future<List<HostSlot>> slots(String roomId);

  /// Replaces all slots, so that the backend can check them as a whole.
  Future<void> saveSlots(String roomId, List<HostSlot> slots);

  Future<Paged<Booking>> bookings({required bool pendingOnly, String? cursor});
  Future<void> decide(String bookingId, {required bool accept});
}
