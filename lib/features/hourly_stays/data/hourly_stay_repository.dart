import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/features/hourly_stays/domain/entities/hourly_slot.dart';
import 'package:travluv/features/hourly_stays/domain/hourly_stay_policy.dart';
import 'package:travluv/shared/models/money.dart';

part 'hourly_stay_repository.freezed.dart';
part 'hourly_stay_repository.g.dart';

@freezed
abstract class HourlySlotDto with _$HourlySlotDto {
  const factory HourlySlotDto({
    required String id,
    required String roomId,
    required String roomName,
    @UtcDateTimeConverter() required DateTime startsAt,
    @UtcDateTimeConverter() required DateTime endsAt,
    required Money price,
    required int available,
  }) = _HourlySlotDto;
  const HourlySlotDto._();

  factory HourlySlotDto.fromJson(Map<String, dynamic> json) =>
      _$HourlySlotDtoFromJson(json);

  HourlySlot toEntity() => HourlySlot(
    id: id,
    roomId: roomId,
    roomName: roomName,
    start: startsAt,
    end: endsAt,
    price: price,
    available: available,
  );
}

@freezed
abstract class HourlyAvailabilityDto with _$HourlyAvailabilityDto {
  const factory HourlyAvailabilityDto({
    required List<HourlySlotDto> slots,
    @Default(HourlyStayPolicy.defaultWindowDays) int bookingWindowDays,
  }) = _HourlyAvailabilityDto;
  const HourlyAvailabilityDto._();

  factory HourlyAvailabilityDto.fromJson(Map<String, dynamic> json) =>
      _$HourlyAvailabilityDtoFromJson(json);

  HourlyAvailability toEntity() => HourlyAvailability(
    slots: [for (final slot in slots) slot.toEntity()]
      ..sort((a, b) => a.start.compareTo(b.start)),
    windowDays: bookingWindowDays,
  );
}

@riverpod
Future<HourlyAvailability> hourlyAvailability(
  Ref ref,
  HourlyQuery query,
) async {
  final dto = await ref
      .watch(apiClientProvider)
      .getObject(
        ApiEndpoints.hourlySlots(query.propertyId),
        HourlyAvailabilityDto.fromJson,
        query: {'date': dateOnly(query.date), 'duration_hours': query.hours},
        cancelToken: ref.cancelToken(),
      );
  return dto.toEntity();
}
