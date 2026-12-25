import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travluv/app/localization/l10n.dart';
import 'package:travluv/core/utils/store_service.dart';
import 'package:travluv/features/bookings/presentation/providers/booking_providers.dart';
import 'package:travluv/features/reviews/data/review_repository.dart';
import 'package:travluv/shared/components/app_button.dart';
import 'package:travluv/shared/components/app_text_field.dart';
import 'package:travluv/shared/extensions/context_extensions.dart';
import 'package:travluv/shared/widgets/responsive.dart';

class WriteReviewScreen extends ConsumerStatefulWidget {
  const WriteReviewScreen({required this.bookingId, super.key});

  final String bookingId;

  @override
  ConsumerState<WriteReviewScreen> createState() => _WriteReviewScreenState();
}

class _WriteReviewScreenState extends ConsumerState<WriteReviewScreen> {
  final _comment = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    await ref
        .read(reviewRepositoryProvider)
        .submit(
          widget.bookingId,
          rating: _rating,
          comment: _comment.text.trim(),
        );
    if (!mounted) return;
    ref
      ..invalidate(bookingDetailsProvider(widget.bookingId))
      ..invalidate(bookingListProvider);
    if (_rating >= 4) {
      ref.read(storeServiceProvider).onPositiveReviewSubmitted().ignore();
    }
    context
      ..showMessage(context.l10n.reviewThanks)
      ..pop();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.writeReview)),
    body: ReadableBody(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var star = 1; star <= 5; star++)
              IconButton(
                iconSize: 40,
                tooltip: context.l10n.starCount(star),
                isSelected: star <= _rating,
                icon: const Icon(Icons.star_border_rounded),
                selectedIcon: Icon(
                  Icons.star_rounded,
                  color: context.colors.tertiary,
                ),
                onPressed: () => setState(() => _rating = star),
              ),
          ],
        ),
        AppTextField(
          label: context.l10n.reviewComment,
          controller: _comment,
          maxLines: 5,
          maxLength: 1000,
        ),
        AppButton(
          label: context.l10n.submit,
          onPressed: _rating == 0 ? null : _submit,
        ),
      ],
    ),
  );
}
