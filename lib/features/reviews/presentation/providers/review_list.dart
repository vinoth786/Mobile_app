import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/features/reviews/data/review_repository.dart';
import 'package:travluv/features/reviews/domain/entities/review.dart';
import 'package:travluv/shared/models/paged_state.dart';

part 'review_list.g.dart';

/// Reviews of one property, or of all the host's properties when
/// [propertyId] is `null`.
@riverpod
class ReviewList extends _$ReviewList with PaginationMixin<Review> {
  @override
  Future<PagedState<Review>> build(String? propertyId) => loadFirst();

  @override
  Future<Paged<Review>> fetchPage(String? cursor) {
    final repository = ref.read(reviewRepositoryProvider);
    final token = ref.cancelToken();
    final id = propertyId;
    return id == null
        ? repository.forHost(cursor: cursor, cancelToken: token)
        : repository.forProperty(id, cursor: cursor, cancelToken: token);
  }
}
