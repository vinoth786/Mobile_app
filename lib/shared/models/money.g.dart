// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'money.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Money _$MoneyFromJson(Map<String, dynamic> json) =>
    $checkedCreate('_Money', json, ($checkedConvert) {
      final val = _Money(
        minorUnits: $checkedConvert('amount_minor', (v) => (v as num).toInt()),
        currency: $checkedConvert('currency', (v) => v as String),
      );
      return val;
    }, fieldKeyMap: const {'minorUnits': 'amount_minor'});

Map<String, dynamic> _$MoneyToJson(_Money instance) => <String, dynamic>{
  'amount_minor': instance.minorUnits,
  'currency': instance.currency,
};
