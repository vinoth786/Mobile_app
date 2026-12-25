import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/configuration/app_config.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/deep_links.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/notifications/domain/entities/inbox_item.dart';
import 'package:travluv/features/notifications/presentation/providers/inbox.dart';
import 'package:travluv/shared/components/app_states.dart';
import 'package:travluv/shared/components/paged_list_view.dart';

class InboxScreen extends ConsumerWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatters = ref.watch(formattersProvider);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.notifications)),
      body: PagedListView<InboxItem>(
        value: ref.watch(inboxProvider),
        onLoadMore: () => ref.read(inboxProvider.notifier).loadMore(),
        onRefresh: () => ref.refresh(inboxProvider.future),
        maxItemWidth: double.maxFinite,
        itemBuilder: (context, item) => ListTile(
          leading: Icon(item.isRead ? LucideIcons.bell : LucideIcons.bellDot),
          title: Text(item.title),
          subtitle: Text(
            '${item.body}\n${formatters.dateTime(item.createdAt)}',
          ),
          onTap: () {
            ref.read(inboxProvider.notifier).markRead(item).ignore();
            final location = parseDeepLink(
              item.link,
              webHost: ref.read(appConfigProvider).webHost,
            );
            if (location != null) context.push(location).ignore();
          },
        ),
        empty: EmptyState(
          icon: LucideIcons.bell,
          title: context.l10n.noNotifications,
        ),
      ),
    );
  }
}
