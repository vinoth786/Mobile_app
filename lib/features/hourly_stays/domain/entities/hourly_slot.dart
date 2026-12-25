import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/shared/models/money.dart';

part 'hourly_slot.freezed.dart';

@freezed
abstract class HourlySlot with _$HourlySlot {
  const factory HourlySlot({
    required String id,
    required String roomId,
    required String roomName,

    /// Instants in UTC.
    required DateTime start,
    required DateTime end,

    /// Total for the slot. The backend sets it per date, time and demand.
    required Money price,
    required int available,
  }) = _HourlySlot;
  const HourlySlot._();

  /// Whether it is worth offering. Only the backend can confirm a slot.
  bool canBook({required DateTime now, required int rooms}) =>
      available >= rooms && start.isAfter(now);
}

@freezed
abstract class HourlyAvailability with _$HourlyAvailability {
  const factory HourlyAvailability({
    required List<HourlySlot> slots,

    /// How far ahead the host accepts hourly bookings.
    required int windowDays,
  }) = _HourlyAvailability;
}

typedef HourlyQuery = ({String propertyId, DateTime date, int hours});
