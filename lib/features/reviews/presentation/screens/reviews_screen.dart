import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/reviews/domain/entities/review.dart';
import 'package:travluv/features/reviews/presentation/providers/review_list.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/paged_list_view.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/rating_label.dart';

class ReviewsScreen extends ConsumerWidget {
  const ReviewsScreen({this.propertyId, super.key});

  final String? propertyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = reviewListProvider(propertyId);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.reviews)),
      body: PagedListView<Review>(
        value: ref.watch(provider),
        onLoadMore: () => ref.read(provider.notifier).loadMore(),
        onRefresh: () => ref.refresh(provider.future),
        itemBuilder: (_, review) => _ReviewTile(review),
        empty: EmptyState(
          icon: LucideIcons.star,
          title: context.l10n.noReviews,
        ),
      ),
    );
  }
}

class _ReviewTile extends ConsumerWidget {
  const _ReviewTile(this.review);

  final Review review;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: AppSpacing.xs,
    children: [
      Row(
        children: [
          Expanded(
            child: Text(review.authorName, style: context.text.titleSmall),
          ),
          RatingLabel(rating: review.rating.toDouble()),
        ],
      ),
      Text(
        [
          ?review.propertyName,
          ref.watch(formattersProvider).date(review.createdAt),
        ].join(' · '),
        style: context.text.bodySmall,
      ),
      if (review.comment.isNotEmpty) Text(review.comment),
    ],
  );
}
