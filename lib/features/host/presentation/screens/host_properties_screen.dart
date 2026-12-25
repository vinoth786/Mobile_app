import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/host/domain/entities/host_entities.dart';
import 'package:travluv/features/host/presentation/providers/host_providers.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/widgets/app_image.dart';

String listingStatusLabel(AppLocalizations l10n, ListingStatus status) =>
    switch (status) {
      ListingStatus.draft => l10n.listingDraft,
      ListingStatus.inReview => l10n.listingInReview,
      ListingStatus.live => l10n.listingLive,
      ListingStatus.paused => l10n.listingPaused,
    };

class HostPropertiesScreen extends ConsumerWidget {
  const HostPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    void create() => context.push(AppRoutes.hostNewProperty).ignore();
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.myProperties),
        actions: [
          IconButton(
            tooltip: l10n.addProperty,
            icon: const Icon(LucideIcons.plus),
            onPressed: create,
          ),
        ],
      ),
      body: AsyncView(
        value: ref.watch(hostPropertiesProvider),
        onRetry: () => ref.invalidate(hostPropertiesProvider),
        builder: (items) => items.isEmpty
            ? EmptyState(
                icon: LucideIcons.house,
                title: l10n.noPropertiesTitle,
                actionLabel: l10n.addProperty,
                onAction: create,
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                itemCount: items.length,
                itemBuilder: (_, index) => ListTile(
                  leading: SizedBox.square(
                    dimension: 56,
                    child: AppImage(
                      items[index].photoUrls.firstOrNull,
                      borderRadius: AppRadius.small,
                    ),
                  ),
                  title: Text(items[index].name),
                  subtitle: Text(
                    '${items[index].city} · '
                    '${listingStatusLabel(l10n, items[index].status)}',
                  ),
                  trailing: const Icon(LucideIcons.chevronRight),
                  onTap: () =>
                      context.push(AppRoutes.hostProperty(items[index].id)),
                ),
              ),
      ),
    );
  }
}
