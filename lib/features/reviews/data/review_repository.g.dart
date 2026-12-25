// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_repository.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewDto _$ReviewDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  '_ReviewDto',
  json,
  ($checkedConvert) {
    final val = _ReviewDto(
      id: $checkedConvert('id', (v) => v as String),
      authorName: $checkedConvert('author_name', (v) => v as String),
      rating: $checkedConvert('rating', (v) => (v as num).toInt()),
      createdAt: $checkedConvert(
        'created_at',
        (v) => const UtcDateTimeConverter().fromJson(v as String),
      ),
      comment: $checkedConvert('comment', (v) => v as String? ?? ''),
      propertyName: $checkedConvert('property_name', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'authorName': 'author_name',
    'createdAt': 'created_at',
    'propertyName': 'property_name',
  },
);

Map<String, dynamic> _$ReviewDtoToJson(_ReviewDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'author_name': instance.authorName,
      'rating': instance.rating,
      'created_at': const UtcDateTimeConverter().toJson(instance.createdAt),
      'comment': instance.comment,
      'property_name': instance.propertyName,
    };

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(reviewRepository)
final reviewRepositoryProvider = ReviewRepositoryProvider._();

final class ReviewRepositoryProvider
    extends
        $FunctionalProvider<
          ReviewRepository,
          ReviewRepository,
          ReviewRepository
        >
    with $Provider<ReviewRepository> {
  ReviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'reviewRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$reviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<ReviewRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReviewRepository create(Ref ref) {
    return reviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReviewRepository>(value),
    );
  }
}

String _$reviewRepositoryHash() => r'559da50f9e699767eac47f1dfe8cfd9b6842499f';
