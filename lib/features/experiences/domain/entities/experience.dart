import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/shared/models/money.dart';

part 'experience.freezed.dart';

/// Something to do or taste near a stay. Experiences and local food share
/// this shape and differ only in their endpoint and copy.
@freezed
abstract class Experience with _$Experience {
  const factory Experience({
    required String id,
    required String title,
    required String city,
    String? imageUrl,

    /// Width / height of the image, for the masonry layout.
    @Default(1.0) double aspectRatio,
    Money? priceFrom,
    double? rating,
    int? durationMinutes,
  }) = _Experience;
}
