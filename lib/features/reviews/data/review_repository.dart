import 'package:dio/dio.dart' show CancelToken;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/core/network/api_client.dart';
import 'package:travluv/core/network/api_endpoints.dart';
import 'package:travluv/core/network/api_response.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/features/reviews/domain/entities/review.dart';

part 'review_repository.freezed.dart';
part 'review_repository.g.dart';

@freezed
abstract class ReviewDto with _$ReviewDto {
  const factory ReviewDto({
    required String id,
    required String authorName,
    required int rating,
    @UtcDateTimeConverter() required DateTime createdAt,
    @Default('') String comment,
    String? propertyName,
  }) = _ReviewDto;
  const ReviewDto._();

  factory ReviewDto.fromJson(Map<String, dynamic> json) =>
      _$ReviewDtoFromJson(json);

  Review toEntity() => Review(
    id: id,
    authorName: authorName,
    rating: rating,
    comment: comment,
    createdAt: createdAt,
    propertyName: propertyName,
  );
}

class ReviewRepository {
  const ReviewRepository(this._api);

  final ApiClient _api;

  Future<Paged<Review>> forProperty(
    String propertyId, {
    String? cursor,
    CancelToken? cancelToken,
  }) => _page(ApiEndpoints.propertyReviews(propertyId), cursor, cancelToken);

  /// Reviews of all properties of the signed-in host.
  Future<Paged<Review>> forHost({String? cursor, CancelToken? cancelToken}) =>
      _page(ApiEndpoints.hostReviews, cursor, cancelToken);

  Future<void> submit(
    String bookingId, {
    required int rating,
    required String comment,
  }) => _api.command(
    'PUT',
    ApiEndpoints.bookingReview(bookingId),
    body: {'rating': rating, 'comment': comment},
  );

  Future<Paged<Review>> _page(
    String path,
    String? cursor,
    CancelToken? cancelToken,
  ) async {
    final page = await _api.getPage(
      path,
      ReviewDto.fromJson,
      query: {'cursor': cursor, 'limit': AppConstants.pageSize},
      cancelToken: cancelToken,
    );
    return page.map((item) => item.toEntity());
  }
}

@Riverpod(keepAlive: true)
ReviewRepository reviewRepository(Ref ref) =>
    ReviewRepository(ref.watch(apiClientProvider));
