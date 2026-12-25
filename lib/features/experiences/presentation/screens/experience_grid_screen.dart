import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/constants/app_constants.dart';
import 'package:travluv/features/experiences/domain/entities/experience.dart';
import 'package:travluv/features/experiences/presentation/providers/experience_list.dart';
import 'package:travluv/features/experiences/presentation/widgets/experience_card.dart';
import 'package:travluv/features/food/presentation/providers/food_list.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/models/paged_state.dart';

class ExperiencesScreen extends ConsumerWidget {
  const ExperiencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => _ExperienceGrid(
    title: context.l10n.experiences,
    value: ref.watch(experienceListProvider),
    onLoadMore: () => ref.read(experienceListProvider.notifier).loadMore(),
    onRetry: () => ref.invalidate(experienceListProvider),
  );
}

class FoodScreen extends ConsumerWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => _ExperienceGrid(
    title: context.l10n.localFood,
    value: ref.watch(foodListProvider),
    onLoadMore: () => ref.read(foodListProvider.notifier).loadMore(),
    onRetry: () => ref.invalidate(foodListProvider),
  );
}

class _ExperienceGrid extends StatelessWidget {
  const _ExperienceGrid({
    required this.title,
    required this.value,
    required this.onLoadMore,
    required this.onRetry,
  });

  final String title;
  final AsyncValue<PagedState<Experience>> value;
  final VoidCallback onLoadMore;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: AsyncView(
      value: value,
      onRetry: onRetry,
      builder: (page) => page.items.isEmpty
          ? EmptyState(title: context.l10n.noResults)
          : NotificationListener<ScrollNotification>(
              onNotification: (notification) {
                if (page.loadMoreError == null &&
                    notification.metrics.extentAfter <
                        AppConstants.paginationThreshold) {
                  onLoadMore();
                }
                return false;
              },
              child: MasonryGridView.extent(
                maxCrossAxisExtent: 240,
                padding: const EdgeInsets.all(AppSpacing.lg),
                mainAxisSpacing: AppSpacing.xl,
                crossAxisSpacing: AppSpacing.lg,
                itemCount: page.items.length,
                itemBuilder: (_, index) =>
                    ExperienceCard(experience: page.items[index]),
              ),
            ),
    ),
  );
}
