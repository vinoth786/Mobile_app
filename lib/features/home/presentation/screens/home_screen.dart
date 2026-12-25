import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/categories/data/category_repository.dart';
import 'package:travluv/features/categories/presentation/widgets/category_rail.dart';
import 'package:travluv/features/destinations/data/destination_repository.dart';
import 'package:travluv/features/destinations/presentation/widgets/destination_card.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/properties/presentation/providers/property_providers.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

/// Each section watches its own provider, so one slow endpoint neither blocks
/// nor rebuilds the rest of the screen.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(categoriesProvider)
      ..invalidate(destinationsProvider)
      ..invalidate(featuredPropertiesProvider);
    await ref.read(featuredPropertiesProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final hourlyEnabled = ref.watch(
      appConfigProvider.select((config) => config.features.hourlyStays),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            tooltip: l10n.nearbyStays,
            icon: const Icon(LucideIcons.mapPin),
            onPressed: () => context.push(AppRoutes.nearby),
          ),
          if (ref.watch(currentUserIdProvider) != null)
            IconButton(
              tooltip: l10n.notifications,
              icon: const Icon(LucideIcons.bell),
              onPressed: () => context.push(AppRoutes.notifications),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: _SearchEntry(onTap: () => context.go(AppRoutes.search)),
              ),
            ),
            const SliverToBoxAdapter(child: CategoryRail()),
            if (hourlyEnabled) const SliverToBoxAdapter(child: _HourlyBanner()),
            _SectionTitle(
              title: l10n.popularDestinations,
              onSeeAll: () => context.push(AppRoutes.destinations),
            ),
            const SliverToBoxAdapter(child: _DestinationRail()),
            SliverPadding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              sliver: SliverToBoxAdapter(
                child: Row(
                  spacing: AppSpacing.md,
                  children: [
                    Expanded(
                      child: AppButton(
                        label: l10n.experiences,
                        icon: LucideIcons.mountain,
                        style: AppButtonStyle.outlined,
                        onPressed: () => context.push(AppRoutes.experiences),
                      ),
                    ),
                    Expanded(
                      child: AppButton(
                        label: l10n.localFood,
                        icon: LucideIcons.utensils,
                        style: AppButtonStyle.outlined,
                        onPressed: () => context.push(AppRoutes.food),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            _SectionTitle(title: l10n.featuredStays),
            const _FeaturedStays(),
            const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
          ],
        ),
      ),
    );
  }
}

class _SearchEntry extends StatelessWidget {
  const _SearchEntry({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: DecoratedBox(
      decoration: const BoxDecoration(
        borderRadius: AppRadius.medium,
        boxShadow: AppShadows.raised,
      ),
      child: Material(
        color: context.colors.surfaceContainerLow,
        borderRadius: AppRadius.medium,
        child: InkWell(
          borderRadius: AppRadius.medium,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                const Icon(LucideIcons.search),
                Expanded(child: Text(context.l10n.searchHint)),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _HourlyBanner extends StatelessWidget {
  const _HourlyBanner();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(AppSpacing.lg),
    child: Material(
      color: context.colors.primary,
      borderRadius: AppRadius.medium,
      child: InkWell(
        borderRadius: AppRadius.medium,
        onTap: () => context.push(
          AppRoutes.staysFor(const StayFilter(kind: StayKind.hourly)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            spacing: AppSpacing.lg,
            children: [
              Icon(LucideIcons.clock, color: context.colors.onPrimary),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.hourlyStays,
                      style: context.text.titleMedium?.copyWith(
                        color: context.colors.onPrimary,
                      ),
                    ),
                    Text(
                      context.l10n.hourlyStaysMessage,
                      style: context.text.bodyMedium?.copyWith(
                        color: context.colors.onPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.all(AppSpacing.lg),
    sliver: SliverToBoxAdapter(
      child: Row(
        children: [
          Expanded(child: Text(title, style: context.text.titleLarge)),
          if (onSeeAll != null)
            TextButton(onPressed: onSeeAll, child: Text(context.l10n.seeAll)),
        ],
      ),
    ),
  );
}

class _DestinationRail extends ConsumerWidget {
  const _DestinationRail();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = destinationsProvider('');
    return SizedBox(
      height: 210,
      child: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (items) => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: AppSpacing.page,
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
          itemBuilder: (context, index) => SizedBox(
            width: 150,
            child: DestinationCard(
              destination: items[index],
              onTap: () => context.push(
                AppRoutes.staysFor(StayFilter(destinationId: items[index].id)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeaturedStays extends ConsumerWidget {
  const _FeaturedStays();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stays = ref.watch(featuredPropertiesProvider);
    final items = stays.value;
    if (items == null) {
      return SliverToBoxAdapter(
        child: stays.hasError
            ? ErrorState(
                error: stays.error!,
                onRetry: () => ref.invalidate(featuredPropertiesProvider),
              )
            : const ListSkeleton(itemCount: 2),
      );
    }
    return SliverPadding(
      padding: AppSpacing.page,
      sliver: SliverList.separated(
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.xl),
        itemBuilder: (_, index) => PropertyCard(property: items[index]),
      ),
    );
  }
}
