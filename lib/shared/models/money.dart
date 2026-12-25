import 'package:freezed_annotation/freezed_annotation.dart';

part 'money.freezed.dart';
part 'money.g.dart';

/// An amount in the smallest unit of its currency (paise, cents), so that no
/// price is ever computed with floating point numbers.
@freezed
abstract class Money with _$Money {
  const factory Money({
    @JsonKey(name: 'amount_minor') required int minorUnits,
    required String currency,
  }) = _Money;

  factory Money.fromJson(Map<String, dynamic> json) => _$MoneyFromJson(json);
}
