import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/features/destinations/domain/entities/destination.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';

class DestinationCard extends ConsumerWidget {
  const DestinationCard({
    required this.destination,
    required this.onTap,
    super.key,
  });

  final Destination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) => InkWell(
    borderRadius: AppRadius.medium,
    onTap: onTap,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: AppImage(destination.imageUrl, borderRadius: AppRadius.medium),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          destination.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.titleSmall,
        ),
        Text(
          destination.stayCount == null
              ? destination.country
              : context.l10n.stayCount(destination.stayCount!),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.bodySmall,
        ),
      ],
    ),
  );
}
