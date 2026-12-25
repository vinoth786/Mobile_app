import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/features/destinations/domain/entities/destination.dart';

part 'destination_repository.freezed.dart';
part 'destination_repository.g.dart';

@freezed
abstract class DestinationDto with _$DestinationDto {
  const factory DestinationDto({
    required String id,
    required String name,
    required String country,
    String? imageUrl,
    int? stayCount,
  }) = _DestinationDto;
  const DestinationDto._();

  factory DestinationDto.fromJson(Map<String, dynamic> json) =>
      _$DestinationDtoFromJson(json);

  Destination toEntity() => Destination(
    id: id,
    name: name,
    country: country,
    imageUrl: imageUrl,
    stayCount: stayCount,
  );
}

/// Destinations matching [query]; an empty query returns popular ones.
@riverpod
Future<List<Destination>> destinations(Ref ref, String query) async {
  final items = await ref
      .watch(apiClientProvider)
      .getList(
        ApiEndpoints.destinations,
        DestinationDto.fromJson,
        query: {'q': query.isEmpty ? null : query},
        cancelToken: ref.cancelToken(),
      );
  return [for (final item in items) item.toEntity()];
}
