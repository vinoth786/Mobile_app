import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/categories/domain/entities/stay_category.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';

part 'category_repository.freezed.dart';
part 'category_repository.g.dart';

@freezed
abstract class CategoryDto with _$CategoryDto {
  const factory CategoryDto({
    required String id,
    required String label,
    String? propertyType,
    String? animation,
  }) = _CategoryDto;
  const CategoryDto._();

  factory CategoryDto.fromJson(Map<String, dynamic> json) =>
      _$CategoryDtoFromJson(json);

  StayCategory toEntity() => StayCategory(
    id: id,
    label: label,
    type: enumFromApiOrNull(PropertyType.values, propertyType),
    animation: animation,
  );
}

/// Read-only list with no logic of its own, so this provider is the
/// repository; an interface and a use case would add nothing.
@Riverpod(keepAlive: true)
Future<List<StayCategory>> categories(Ref ref) async {
  final items = await ref
      .watch(apiClientProvider)
      .getList(
        ApiEndpoints.categories,
        CategoryDto.fromJson,
        cancelToken: ref.cancelToken(),
      );
  return [for (final item in items) item.toEntity()];
}
