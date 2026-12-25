import 'package:freezed_annotation/freezed_annotation.dart';

part 'destination.freezed.dart';

@freezed
abstract class Destination with _$Destination {
  const factory Destination({
    required String id,
    required String name,
    required String country,
    String? imageUrl,
    int? stayCount,
  }) = _Destination;
}
