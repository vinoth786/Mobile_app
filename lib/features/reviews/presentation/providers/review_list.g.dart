// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Reviews of one property, or of all the host's properties when
/// [propertyId] is `null`.

@ProviderFor(ReviewList)
final reviewListProvider = ReviewListFamily._();

/// Reviews of one property, or of all the host's properties when
/// [propertyId] is `null`.
final class ReviewListProvider
    extends $AsyncNotifierProvider<ReviewList, PagedState<Review>> {
  /// Reviews of one property, or of all the host's properties when
  /// [propertyId] is `null`.
  ReviewListProvider._({
    required ReviewListFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'reviewListProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$reviewListHash();

  @override
  String toString() {
    return r'reviewListProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ReviewList create() => ReviewList();

  @override
  bool operator ==(Object other) {
    return other is ReviewListProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$reviewListHash() => r'1bfa58ab2238e1a0af988f81c38baf9f7f69f22b';

/// Reviews of one property, or of all the host's properties when
/// [propertyId] is `null`.

final class ReviewListFamily extends $Family
    with
        $ClassFamilyOverride<
          ReviewList,
          AsyncValue<PagedState<Review>>,
          PagedState<Review>,
          FutureOr<PagedState<Review>>,
          String?
        > {
  ReviewListFamily._()
    : super(
        retry: null,
        name: r'reviewListProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Reviews of one property, or of all the host's properties when
  /// [propertyId] is `null`.

  ReviewListProvider call(String? propertyId) =>
      ReviewListProvider._(argument: propertyId, from: this);

  @override
  String toString() => r'reviewListProvider';
}

/// Reviews of one property, or of all the host's properties when
/// [propertyId] is `null`.

abstract class _$ReviewList extends $AsyncNotifier<PagedState<Review>> {
  late final _$args = ref.$arg as String?;
  String? get propertyId => _$args;

  FutureOr<PagedState<Review>> build(String? propertyId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<PagedState<Review>>, PagedState<Review>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PagedState<Review>>, PagedState<Review>>,
              AsyncValue<PagedState<Review>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
