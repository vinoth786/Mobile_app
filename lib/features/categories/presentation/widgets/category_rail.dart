import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/categories/data/category_repository.dart';
import 'package:travluv/features/categories/domain/entities/stay_category.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class CategoryRail extends ConsumerWidget {
  const CategoryRail({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    // The rail is optional navigation: when it fails, the home screen simply
    // goes without it.
    if (categories.hasError && !categories.hasValue) {
      return const SizedBox.shrink();
    }
    final items =
        categories.value ??
        const [
          StayCategory(id: '1', label: 'Loading'),
          StayCategory(id: '2', label: 'Loading'),
          StayCategory(id: '3', label: 'Loading'),
          StayCategory(id: '4', label: 'Loading'),
        ];
    return Skeletonizer(
      enabled: categories.isLoading && !categories.hasValue,
      child: SizedBox(
        height: 104 * MediaQuery.textScalerOf(context).scale(1).clamp(1, 1.5),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: AppSpacing.page,
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
          itemBuilder: (_, index) => _CategoryTile(items[index]),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile(this.category);

  static const _bundled = {'home', 'hotel', 'hourly', 'nature', 'food'};

  final StayCategory category;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: AppRadius.medium,
    onTap: () =>
        context.push(AppRoutes.staysFor(StayFilter(types: {?category.type}))),
    child: SizedBox(
      width: 88,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.sm,
        children: [
          SizedBox.square(
            dimension: 48,
            child: _bundled.contains(category.animation)
                // Plays once per appearance. An endless loop would keep the
                // GPU awake for decoration.
                ? RepaintBoundary(
                    child: Lottie.asset(
                      'assets/animations/${category.animation}.json',
                      repeat: false,
                      animate: !MediaQuery.disableAnimationsOf(context),
                    ),
                  )
                : Icon(LucideIcons.house, color: context.colors.primary),
          ),
          Text(
            category.label,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: context.text.labelMedium,
          ),
        ],
      ),
    ),
  );
}
