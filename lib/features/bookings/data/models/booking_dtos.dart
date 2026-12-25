import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travluv/core/utils/date_codec.dart';
import 'package:travluv/core/utils/enum_codec.dart';
import 'package:travluv/features/bookings/domain/entities/booking.dart';
import 'package:travluv/features/payments/domain/entities/payment.dart';
import 'package:travluv/shared/models/money.dart';

part 'booking_dtos.freezed.dart';
part 'booking_dtos.g.dart';

@Freezed(unionKey: 'kind')
sealed class StayPeriodDto with _$StayPeriodDto {
  const factory StayPeriodDto.overnight({
    @DateOnlyConverter() required DateTime checkIn,
    @DateOnlyConverter() required DateTime checkOut,
  }) = OvernightStayDto;

  const factory StayPeriodDto.hourly({
    required String slotId,
    @UtcDateTimeConverter() required DateTime startsAt,
    @UtcDateTimeConverter() required DateTime endsAt,
  }) = HourlyStayDto;
  const StayPeriodDto._();

  factory StayPeriodDto.fromJson(Map<String, dynamic> json) =>
      _$StayPeriodDtoFromJson(json);

  StayPeriod toEntity() => switch (this) {
    OvernightStayDto(:final checkIn, :final checkOut) => StayPeriod.overnight(
      checkIn: checkIn,
      checkOut: checkOut,
    ),
    HourlyStayDto(:final slotId, :final startsAt, :final endsAt) =>
      StayPeriod.hourly(slotId: slotId, start: startsAt, end: endsAt),
  };
}

@freezed
abstract class QuoteLineDto with _$QuoteLineDto {
  const factory QuoteLineDto({required String label, required Money amount}) =
      _QuoteLineDto;

  factory QuoteLineDto.fromJson(Map<String, dynamic> json) =>
      _$QuoteLineDtoFromJson(json);
}

@freezed
abstract class QuoteDto with _$QuoteDto {
  const factory QuoteDto({
    required String id,
    required String propertyName,
    required String timezone,
    required List<QuoteLineDto> lines,
    required Money total,
    String? cancellationPolicy,
  }) = _QuoteDto;
  const QuoteDto._();

  factory QuoteDto.fromJson(Map<String, dynamic> json) =>
      _$QuoteDtoFromJson(json);

  Quote toEntity() => Quote(
    id: id,
    propertyName: propertyName,
    timezone: timezone,
    lines: [for (final line in lines) (label: line.label, amount: line.amount)],
    total: total,
    cancellationPolicy: cancellationPolicy,
  );
}

@freezed
abstract class BookingDto with _$BookingDto {
  const factory BookingDto({
    required String id,
    required String reference,
    required String propertyId,
    required String propertyName,
    required String timezone,
    required StayPeriodDto stay,
    required int guests,
    required int rooms,
    required Money total,
    required String status,
    required String paymentStatus,
    String? thumbnailUrl,
    String? guestName,
    @Default(false) bool canCancel,
    @Default(false) bool canReview,
  }) = _BookingDto;
  const BookingDto._();

  factory BookingDto.fromJson(Map<String, dynamic> json) =>
      _$BookingDtoFromJson(json);

  Booking toEntity() => Booking(
    id: id,
    reference: reference,
    propertyId: propertyId,
    propertyName: propertyName,
    timezone: timezone,
    stay: stay.toEntity(),
    guests: guests,
    rooms: rooms,
    total: total,
    status: enumFromApi(BookingStatus.values, status, BookingStatus.unknown),
    paymentStatus: enumFromApi(
      PaymentStatus.values,
      paymentStatus,
      PaymentStatus.unknown,
    ),
    thumbnailUrl: thumbnailUrl,
    guestName: guestName,
    canCancel: canCancel,
    canReview: canReview,
  );
}
