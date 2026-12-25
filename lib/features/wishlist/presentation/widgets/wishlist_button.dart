import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/features/authentication/presentation/providers/auth_controller.dart';
import 'package:travluv/features/wishlist/presentation/providers/wishlist_controller.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class WishlistButton extends ConsumerWidget {
  const WishlistButton({required this.propertyId, super.key});

  final String propertyId;

  Future<void> _toggle(BuildContext context, WidgetRef ref) async {
    if (ref.read(currentUserIdProvider) == null) {
      await context.push(AppRoutes.signIn);
      return;
    }
    try {
      await ref.read(savedPropertyIdsProvider.notifier).toggle(propertyId);
    } on Exception catch (error) {
      if (context.mounted) context.showFailure(error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(
      savedPropertyIdsProvider.select((ids) => ids.contains(propertyId)),
    );
    return IconButton(
      tooltip: saved ? context.l10n.removeSaved : context.l10n.save,
      style: IconButton.styleFrom(
        backgroundColor: context.colors.surfaceContainerLow,
      ),
      icon: Icon(
        saved ? Icons.favorite : Icons.favorite_border,
        color: saved ? context.colors.secondary : context.colors.onSurface,
      ),
      onPressed: () => _toggle(context, ref),
    );
  }
}
