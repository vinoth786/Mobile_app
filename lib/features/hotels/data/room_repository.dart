import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/features/hotels/domain/entities/room.dart';
import 'package:travluv/shared/models/money.dart';

part 'room_repository.freezed.dart';
part 'room_repository.g.dart';

@freezed
abstract class RoomDto with _$RoomDto {
  const factory RoomDto({
    required String id,
    required String name,
    required int maxGuests,
    required int available,
    required Money pricePerNight,
    String? thumbnailUrl,
  }) = _RoomDto;
  const RoomDto._();

  factory RoomDto.fromJson(Map<String, dynamic> json) =>
      _$RoomDtoFromJson(json);

  Room toEntity() => Room(
    id: id,
    name: name,
    maxGuests: maxGuests,
    available: available,
    pricePerNight: pricePerNight,
    thumbnailUrl: thumbnailUrl,
  );
}

typedef RoomQuery = ({String propertyId, DateTime checkIn, DateTime checkOut});

/// Rooms for the dates. The numbers are a snapshot: the backend checks the
/// inventory again, atomically, when a booking is created.
@riverpod
Future<List<Room>> availableRooms(Ref ref, RoomQuery query) async {
  final items = await ref
      .watch(apiClientProvider)
      .getList(
        ApiEndpoints.propertyRooms(query.propertyId),
        RoomDto.fromJson,
        query: {
          'check_in': dateOnly(query.checkIn),
          'check_out': dateOnly(query.checkOut),
        },
        cancelToken: ref.cancelToken(),
      );
  return [for (final item in items) item.toEntity()];
}
