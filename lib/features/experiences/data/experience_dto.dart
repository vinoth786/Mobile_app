import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/features/experiences/domain/entities/experience.dart';
import 'package:travluv/shared/models/money.dart';

part 'experience_dto.freezed.dart';
part 'experience_dto.g.dart';

@freezed
abstract class ExperienceDto with _$ExperienceDto {
  const factory ExperienceDto({
    required String id,
    required String title,
    required String city,
    String? imageUrl,
    int? imageWidth,
    int? imageHeight,
    Money? priceFrom,
    double? rating,
    int? durationMinutes,
  }) = _ExperienceDto;
  const ExperienceDto._();

  factory ExperienceDto.fromJson(Map<String, dynamic> json) =>
      _$ExperienceDtoFromJson(json);

  Experience toEntity() {
    final width = imageWidth ?? 0;
    final height = imageHeight ?? 0;
    return Experience(
      id: id,
      title: title,
      city: city,
      imageUrl: imageUrl,
      aspectRatio: width > 0 && height > 0
          ? (width / height).clamp(0.6, 1.8)
          : 1,
      priceFrom: priceFrom,
      rating: rating,
      durationMinutes: durationMinutes,
    );
  }
}
