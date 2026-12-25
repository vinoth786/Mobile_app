import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/shared/models/money.dart';

part 'booking.freezed.dart';

enum BookingStatus {
  pendingPayment,
  pendingHost,
  confirmed,
  completed,
  cancelled,
  declined,
  expired,

  /// A state added on the backend after this app version was released.
  unknown,
}

@freezed
sealed class StayPeriod with _$StayPeriod {
  /// Calendar dates at the property.
  const factory StayPeriod.overnight({
    required DateTime checkIn,
    required DateTime checkOut,
  }) = OvernightStay;

  /// Instants in UTC, for one slot published by the backend.
  const factory StayPeriod.hourly({
    required String slotId,
    required DateTime start,
    required DateTime end,
  }) = HourlyStay;
}

/// What the user wants to book. It is stored in the checkout URL, so it
/// survives sign-in and process death.
@freezed
abstract class BookingDraft with _$BookingDraft {
  const factory BookingDraft({
    required String propertyId,
    required String roomId,
    required StayPeriod stay,
    @Default(1) int guests,
    @Default(1) int rooms,
  }) = _BookingDraft;
  const BookingDraft._();

  /// Returns `null` for an incomplete or tampered link.
  static BookingDraft? tryParse(Map<String, String> query) {
    final propertyId = query['property_id'];
    final roomId = query['room_id'];
    final guests = int.tryParse(query['guests'] ?? '');
    final rooms = int.tryParse(query['rooms'] ?? '');
    if (propertyId == null || roomId == null || guests == null) return null;
    if (rooms == null || guests < 1 || rooms < 1) return null;

    DateTime? date(String key) => DateTime.tryParse('${query[key]}T00:00:00Z');
    final slotId = query['slot_id'];
    final start = slotId == null
        ? date('check_in')
        : DateTime.tryParse(query['starts_at'] ?? '')?.toUtc();
    final end = slotId == null
        ? date('check_out')
        : DateTime.tryParse(query['ends_at'] ?? '')?.toUtc();
    if (start == null || end == null || !end.isAfter(start)) return null;

    return BookingDraft(
      propertyId: propertyId,
      roomId: roomId,
      guests: guests,
      rooms: rooms,
      stay: slotId == null
          ? StayPeriod.overnight(checkIn: start, checkOut: end)
          : StayPeriod.hourly(slotId: slotId, start: start, end: end),
    );
  }

  /// Shared by the route and the API request body.
  Map<String, String> toQuery() => {
    'property_id': propertyId,
    'room_id': roomId,
    'guests': '$guests',
    'rooms': '$rooms',
    ...switch (stay) {
      OvernightStay(:final checkIn, :final checkOut) => {
        'check_in': dateOnly(checkIn),
        'check_out': dateOnly(checkOut),
      },
      HourlyStay(:final slotId, :final start, :final end) => {
        'slot_id': slotId,
        'starts_at': start.toIso8601String(),
        'ends_at': end.toIso8601String(),
      },
    },
  };
}

/// Price calculated by the backend. The app never computes totals.
@freezed
abstract class Quote with _$Quote {
  const factory Quote({
    required String id,
    required String propertyName,
    required String timezone,
    required List<QuoteLine> lines,
    required Money total,
    String? cancellationPolicy,
  }) = _Quote;
}

typedef QuoteLine = ({String label, Money amount});

@freezed
abstract class Booking with _$Booking {
  const factory Booking({
    required String id,
    required String reference,
    required String propertyId,
    required String propertyName,
    required String timezone,
    required StayPeriod stay,
    required int guests,
    required int rooms,
    required Money total,
    required BookingStatus status,
    required PaymentStatus paymentStatus,
    String? thumbnailUrl,
    String? guestName,

    /// Permissions are decided by the backend, so policy changes need no app
    /// release.
    @Default(false) bool canCancel,
    @Default(false) bool canReview,
  }) = _Booking;
  const Booking._();

  bool get awaitsPayment => status == BookingStatus.pendingPayment;
}
