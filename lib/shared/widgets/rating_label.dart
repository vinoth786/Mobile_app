import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/utils/formatters.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';

class RatingLabel extends ConsumerWidget {
  const RatingLabel({required this.rating, this.count, super.key});

  final double? rating;
  final int? count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rating = this.rating;
    if (rating == null) {
      return Text(context.l10n.newListing, style: context.text.labelMedium);
    }
    final formatters = ref.watch(formattersProvider);
    final count = this.count;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        Icon(Icons.star_rounded, size: 18, color: context.colors.tertiary),
        Text(
          [
            formatters.rating(rating),
            if (count != null) '(${formatters.number(count)})',
          ].join(' '),
          style: context.text.labelMedium,
        ),
      ],
    );
  }
}
