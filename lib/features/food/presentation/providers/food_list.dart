import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/experiences/data/experience_dto.dart';
import 'package:travluv/features/experiences/domain/entities/experience.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'food_list.g.dart';

@riverpod
class FoodList extends _$FoodList with PaginationMixin<Experience> {
  @override
  Future<PagedState<Experience>> build() => loadFirst();

  @override
  Future<Paged<Experience>> fetchPage(String? cursor) async {
    final page = await ref
        .read(apiClientProvider)
        .getPage(
          ApiEndpoints.food,
          ExperienceDto.fromJson,
          query: {'cursor': cursor, 'limit': AppConstants.pageSize},
        );
    return page.map((item) => item.toEntity());
  }
}
