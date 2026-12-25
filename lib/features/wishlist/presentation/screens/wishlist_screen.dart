import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/properties/presentation/widgets/property_card.dart';
import 'package:travluv/features/wishlist/presentation/providers/wishlist_controller.dart';
import 'package:travluv/shared/components/app_states.dart';

class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.wishlist)),
    body: AsyncView(
      value: ref.watch(wishlistProvider),
      onRetry: () => ref.invalidate(wishlistProvider),
      builder: (items) => items.isEmpty
          ? EmptyState(
              icon: LucideIcons.heart,
              title: context.l10n.noSavedTitle,
              message: context.l10n.noSavedMessage,
              actionLabel: context.l10n.exploreStays,
              onAction: () => context.go(AppRoutes.search),
            )
          : RefreshIndicator(
              onRefresh: () => ref.refresh(wishlistProvider.future),
              child: ListView.separated(
                padding: const EdgeInsets.all(AppSpacing.lg),
                itemCount: items.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.lg),
                itemBuilder: (_, index) => PropertyCard(property: items[index]),
              ),
            ),
    ),
  );
}
