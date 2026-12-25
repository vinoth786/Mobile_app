import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/shared/models/money.dart';

part 'host_dtos.freezed.dart';
part 'host_dtos.g.dart';

@freezed
abstract class HostDashboardDto with _$HostDashboardDto {
  const factory HostDashboardDto({
    required int pendingRequests,
    required int upcomingStays,
    required int occupancyPercent,
    required Money monthEarnings,
  }) = _HostDashboardDto;
  const HostDashboardDto._();

  factory HostDashboardDto.fromJson(Map<String, dynamic> json) =>
      _$HostDashboardDtoFromJson(json);

  HostDashboard toEntity() => HostDashboard(
    pendingRequests: pendingRequests,
    upcomingStays: upcomingStays,
    occupancyPercent: occupancyPercent,
    monthEarnings: monthEarnings,
  );
}

@freezed
abstract class HostPropertyDto with _$HostPropertyDto {
  const factory HostPropertyDto({
    required String id,
    required String name,
    required String type,
    required String address,
    required String city,
    required String country,
    required String status,
    @Default('') String description,
    @Default(<String>[]) List<String> photoUrls,
  }) = _HostPropertyDto;
  const HostPropertyDto._();

  factory HostPropertyDto.fromJson(Map<String, dynamic> json) =>
      _$HostPropertyDtoFromJson(json);

  HostProperty toEntity() => HostProperty(
    id: id,
    name: name,
    type: enumFromApi(PropertyType.values, type, PropertyType.other),
    description: description,
    address: address,
    city: city,
    country: country,
    status: enumFromApi(ListingStatus.values, status, ListingStatus.draft),
    photoUrls: photoUrls,
  );
}

@freezed
abstract class HostRoomDto with _$HostRoomDto {
  const factory HostRoomDto({
    required String id,
    required String name,
    required int maxGuests,
    required int units,
    required Money pricePerNight,
  }) = _HostRoomDto;
  const HostRoomDto._();

  factory HostRoomDto.fromJson(Map<String, dynamic> json) =>
      _$HostRoomDtoFromJson(json);

  HostRoom toEntity() => HostRoom(
    id: id,
    name: name,
    maxGuests: maxGuests,
    units: units,
    pricePerNight: pricePerNight,
  );
}

@freezed
abstract class CalendarDayDto with _$CalendarDayDto {
  const factory CalendarDayDto({
    @DateOnlyConverter() required DateTime date,
    required int booked,
    required int available,
    required Money price,
    @Default(false) bool closed,
  }) = _CalendarDayDto;
  const CalendarDayDto._();

  factory CalendarDayDto.fromJson(Map<String, dynamic> json) =>
      _$CalendarDayDtoFromJson(json);

  CalendarDay toEntity() => CalendarDay(
    date: date,
    booked: booked,
    available: available,
    price: price,
    closed: closed,
  );
}

@freezed
abstract class HostSlotDto with _$HostSlotDto {
  const factory HostSlotDto({
    required String id,
    required int startMinute,
    required int hours,
    required Money price,
    @Default(true) bool active,
  }) = _HostSlotDto;
  const HostSlotDto._();

  factory HostSlotDto.fromJson(Map<String, dynamic> json) =>
      _$HostSlotDtoFromJson(json);

  HostSlot toEntity() => HostSlot(
    id: id,
    startMinute: startMinute,
    hours: hours,
    price: price,
    active: active,
  );
}

@freezed
abstract class PayoutDto with _$PayoutDto {
  const factory PayoutDto({
    @DateOnlyConverter() required DateTime date,
    required Money amount,
    required String status,
  }) = _PayoutDto;

  factory PayoutDto.fromJson(Map<String, dynamic> json) =>
      _$PayoutDtoFromJson(json);
}

@freezed
abstract class HostEarningsDto with _$HostEarningsDto {
  const factory HostEarningsDto({
    required Money available,
    required Money pending,
    @Default(<PayoutDto>[]) List<PayoutDto> payouts,
    String? payoutAccountLabel,
  }) = _HostEarningsDto;
  const HostEarningsDto._();

  factory HostEarningsDto.fromJson(Map<String, dynamic> json) =>
      _$HostEarningsDtoFromJson(json);

  HostEarnings toEntity() => HostEarnings(
    available: available,
    pending: pending,
    payoutAccountLabel: payoutAccountLabel,
    payouts: [
      for (final payout in payouts)
        (
          date: payout.date,
          amount: payout.amount,
          status: enumFromApi(
            PayoutStatus.values,
            payout.status,
            PayoutStatus.processing,
          ),
        ),
    ],
  );
}
