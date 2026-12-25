import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/shared/models/money.dart';

part 'room.freezed.dart';

/// A bookable unit. A homestay or villa simply has one.
@freezed
abstract class Room with _$Room {
  const factory Room({
    required String id,
    required String name,
    required int maxGuests,

    /// Units left for the requested dates, as last reported by the backend.
    required int available,
    required Money pricePerNight,
    String? thumbnailUrl,
  }) = _Room;
}
