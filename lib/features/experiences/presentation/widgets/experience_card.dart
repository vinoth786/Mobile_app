import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/experiences/domain/entities/experience.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';
import 'package:travluv/shared/widgets/rating_label.dart';

class ExperienceCard extends ConsumerWidget {
  const ExperienceCard({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final price = experience.priceFrom;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.xs,
        children: [
          AppImage(
            experience.imageUrl,
            aspectRatio: experience.aspectRatio,
            borderRadius: AppRadius.medium,
          ),
          Text(
            experience.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.titleSmall,
          ),
          Text(experience.city, style: context.text.bodySmall),
          if (experience.rating != null) RatingLabel(rating: experience.rating),
          if (price != null)
            Text(
              context.l10n.priceFrom(
                ref.watch(formattersProvider).money(price),
              ),
              style: context.text.labelMedium,
            ),
        ],
      ),
    );
  }
}
