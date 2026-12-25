import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/models/paged_state.dart';

/// Lazily built, infinitely scrolling list or grid with pull to refresh.
class PagedListView<T> extends StatelessWidget {
  const PagedListView({
    required this.value,
    required this.itemBuilder,
    required this.onLoadMore,
    required this.onRefresh,
    required this.empty,
    this.maxItemWidth = 480,
    this.header,
    super.key,
  });

  final AsyncValue<PagedState<T>> value;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final VoidCallback onLoadMore;
  final Future<void> Function() onRefresh;
  final Widget empty;

  /// Wide screens show as many columns as fit this width.
  final double maxItemWidth;
  final Widget? header;

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis == Axis.vertical &&
        notification.metrics.extentAfter < AppConstants.paginationThreshold) {
      onLoadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => AsyncView(
    value: value,
    onRetry: onRefresh,
    loading: const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: ListSkeleton(),
    ),
    builder: (page) => RefreshIndicator(
      onRefresh: onRefresh,
      child: NotificationListener<ScrollNotification>(
        onNotification: page.loadMoreError == null ? _onScroll : null,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final columns = (constraints.maxWidth / maxItemWidth).ceil();
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                if (header != null) SliverToBoxAdapter(child: header),
                if (page.items.isEmpty)
                  SliverFillRemaining(hasScrollBody: false, child: empty)
                else
                  SliverPadding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    sliver: SliverList.separated(
                      itemCount: (page.items.length / columns).ceil(),
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: AppSpacing.lg),
                      itemBuilder: (context, row) =>
                          _row(context, page.items, row, columns),
                    ),
                  ),
                SliverToBoxAdapter(child: _footer(context, page)),
              ],
            );
          },
        ),
      ),
    ),
  );

  Widget _row(BuildContext context, List<T> items, int row, int columns) {
    if (columns == 1) return itemBuilder(context, items[row]);
    final start = row * columns;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.lg,
      children: [
        for (var i = start; i < start + columns; i++)
          Expanded(
            child: i < items.length
                ? itemBuilder(context, items[i])
                : const SizedBox.shrink(),
          ),
      ],
    );
  }

  Widget _footer(BuildContext context, PagedState<T> page) {
    if (page.loadMoreError != null) {
      return Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: AppButton(
          label: context.l10n.retry,
          onPressed: onLoadMore,
          style: AppButtonStyle.outlined,
        ),
      );
    }
    return page.isLoadingMore
        ? const Padding(
            padding: EdgeInsets.all(AppSpacing.xl),
            child: Center(child: CircularProgressIndicator()),
          )
        : const SizedBox(height: AppSpacing.xl);
  }
}
