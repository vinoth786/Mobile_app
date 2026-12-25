import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/app/router/routes.dart';
import 'package:travluv/app/theme/app_tokens.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';
import 'package:travluv/features/properties/domain/entities/stay_filter.dart';
import 'package:travluv/features/wishlist/presentation/widgets/wishlist_button.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/app_image.dart';
import 'package:travluv/shared/widgets/rating_label.dart';

class PropertyCard extends StatelessWidget {
  const PropertyCard({required this.property, this.filter, super.key});

  final PropertySummary property;

  /// Search criteria to carry over to the property page.
  final StayFilter? filter;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: AppRadius.medium,
    onTap: () => context.push(AppRoutes.property(property.id, filter: filter)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Stack(
          alignment: AlignmentDirectional.topEnd,
          children: [
            AppImage(
              property.thumbnailUrl,
              aspectRatio: 16 / 10,
              borderRadius: AppRadius.medium,
            ),
            WishlistButton(propertyId: property.id),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                property.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.text.titleMedium,
              ),
            ),
            RatingLabel(rating: property.rating, count: property.reviewCount),
          ],
        ),
        Text(
          '${property.city}, ${property.country}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.text.bodySmall,
        ),
        PriceLabel(property: property, hourly: filter?.isHourly ?? false),
      ],
    ),
  );
}

class PriceLabel extends ConsumerWidget {
  const PriceLabel({required this.property, this.hourly = false, super.key});

  final PropertySummary property;
  final bool hourly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final price = hourly ? property.hourlyPriceFrom : property.pricePerNight;
    if (price == null) return const SizedBox.shrink();
    final amount = ref.watch(formattersProvider).money(price);
    return Text(
      hourly
          ? context.l10n.priceFrom(amount)
          : context.l10n.pricePerNight(amount),
      style: context.text.titleSmall,
    );
  }
}
