import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/shared/models/money.dart';

part 'host_entities.freezed.dart';

@freezed
abstract class HostDashboard with _$HostDashboard {
  const factory HostDashboard({
    required int pendingRequests,
    required int upcomingStays,
    required int occupancyPercent,
    required Money monthEarnings,
  }) = _HostDashboard;
}

enum ListingStatus { draft, inReview, live, paused }

@freezed
abstract class HostProperty with _$HostProperty {
  const factory HostProperty({
    required String id,
    required String name,
    required PropertyType type,
    required String description,
    required String address,
    required String city,
    required String country,
    required ListingStatus status,
    @Default(<String>[]) List<String> photoUrls,
  }) = _HostProperty;
}

/// Input of the registration and edit form.
@freezed
abstract class PropertyInput with _$PropertyInput {
  const factory PropertyInput({
    required String name,
    required PropertyType type,
    required String description,
    required String address,
    required String city,
    required String country,
  }) = _PropertyInput;
}

@freezed
abstract class HostRoom with _$HostRoom {
  const factory HostRoom({
    required String id,
    required String name,
    required int maxGuests,

    /// Number of identical units.
    required int units,
    required Money pricePerNight,
  }) = _HostRoom;
}

/// Inventory and price of a room type on one date.
@freezed
abstract class CalendarDay with _$CalendarDay {
  const factory CalendarDay({
    required DateTime date,
    required int booked,
    required int available,
    required Money price,
    @Default(false) bool closed,
  }) = _CalendarDay;
}

/// Recurring daily slot offered for hourly stays.
@freezed
abstract class HostSlot with _$HostSlot {
  const factory HostSlot({
    required String id,

    /// Minutes after midnight at the property.
    required int startMinute,
    required int hours,
    required Money price,
    required bool active,
  }) = _HostSlot;
}

enum PayoutStatus { scheduled, processing, paid, failed }

typedef Payout = ({DateTime date, Money amount, PayoutStatus status});

@freezed
abstract class HostEarnings with _$HostEarnings {
  const factory HostEarnings({
    required Money available,
    required Money pending,
    required List<Payout> payouts,

    /// Masked by the backend. Bank details are never held by the app.
    String? payoutAccountLabel,
  }) = _HostEarnings;
}
