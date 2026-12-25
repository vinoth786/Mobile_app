import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:travluv/core/errors/failure_mapper.dart';
import 'package:travluv/core/network/api_response.dart';

part 'paged_state.freezed.dart';

@freezed
abstract class PagedState<T> with _$PagedState<T> {
  const factory PagedState({
    required List<T> items,
    String? nextCursor,
    @Default(false) bool isLoadingMore,
    Object? loadMoreError,
  }) = _PagedState<T>;
  const PagedState._();

  factory PagedState.first(Paged<T> page) =>
      PagedState(items: page.items, nextCursor: page.nextCursor);

  bool get hasMore => nextCursor != null;
}

/// Infinite scrolling for any `AsyncNotifier<PagedState<T>>`.
mixin PaginationMixin<T>
    on AnyNotifier<AsyncValue<PagedState<T>>, PagedState<T>> {
  Future<Paged<T>> fetchPage(String? cursor);

  Future<PagedState<T>> loadFirst() async =>
      PagedState.first(await fetchPage(null));

  /// Ignored while a page is loading, so fast scrolling cannot duplicate
  /// requests. A failure keeps the items that are already visible.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null ||
        state.isLoading ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    state = AsyncData(
      current.copyWith(isLoadingMore: true, loadMoreError: null),
    );
    try {
      final page = await fetchPage(current.nextCursor);
      if (!ref.mounted) return;
      state = AsyncData(
        PagedState(
          items: [...current.items, ...page.items],
          nextCursor: page.nextCursor,
        ),
      );
    } on Object catch (error) {
      if (!ref.mounted) return;
      state = AsyncData(
        current.copyWith(
          isLoadingMore: false,
          loadMoreError: mapToFailure(error),
        ),
      );
    }
  }
}
