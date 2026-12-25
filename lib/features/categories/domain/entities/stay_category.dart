import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/features/properties/domain/entities/property.dart';

part 'stay_category.freezed.dart';

/// A tile on the home screen. The label comes localized from the backend.
@freezed
abstract class StayCategory with _$StayCategory {
  const factory StayCategory({
    required String id,
    required String label,
    PropertyType? type,

    /// Name of a bundled animation in `assets/animations`.
    String? animation,
  }) = _StayCategory;
}
