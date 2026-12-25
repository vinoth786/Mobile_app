// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
StayPeriodDto _$StayPeriodDtoFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'overnight':
          return OvernightStayDto.fromJson(
            json
          );
                case 'hourly':
          return HourlyStayDto.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'StayPeriodDto',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$StayPeriodDto {



  /// Serializes this StayPeriodDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StayPeriodDto);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StayPeriodDto()';
}


}

/// @nodoc
class $StayPeriodDtoCopyWith<$Res>  {
$StayPeriodDtoCopyWith(StayPeriodDto _, $Res Function(StayPeriodDto) __);
}


/// Adds pattern-matching-related methods to [StayPeriodDto].
extension StayPeriodDtoPatterns on StayPeriodDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OvernightStayDto value)?  overnight,TResult Function( HourlyStayDto value)?  hourly,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OvernightStayDto() when overnight != null:
return overnight(_that);case HourlyStayDto() when hourly != null:
return hourly(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OvernightStayDto value)  overnight,required TResult Function( HourlyStayDto value)  hourly,}){
final _that = this;
switch (_that) {
case OvernightStayDto():
return overnight(_that);case HourlyStayDto():
return hourly(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OvernightStayDto value)?  overnight,TResult? Function( HourlyStayDto value)?  hourly,}){
final _that = this;
switch (_that) {
case OvernightStayDto() when overnight != null:
return overnight(_that);case HourlyStayDto() when hourly != null:
return hourly(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function(@DateOnlyConverter()  DateTime checkIn, @DateOnlyConverter()  DateTime checkOut)?  overnight,TResult Function( String slotId, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt)?  hourly,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OvernightStayDto() when overnight != null:
return overnight(_that.checkIn,_that.checkOut);case HourlyStayDto() when hourly != null:
return hourly(_that.slotId,_that.startsAt,_that.endsAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function(@DateOnlyConverter()  DateTime checkIn, @DateOnlyConverter()  DateTime checkOut)  overnight,required TResult Function( String slotId, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt)  hourly,}) {final _that = this;
switch (_that) {
case OvernightStayDto():
return overnight(_that.checkIn,_that.checkOut);case HourlyStayDto():
return hourly(_that.slotId,_that.startsAt,_that.endsAt);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function(@DateOnlyConverter()  DateTime checkIn, @DateOnlyConverter()  DateTime checkOut)?  overnight,TResult? Function( String slotId, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt)?  hourly,}) {final _that = this;
switch (_that) {
case OvernightStayDto() when overnight != null:
return overnight(_that.checkIn,_that.checkOut);case HourlyStayDto() when hourly != null:
return hourly(_that.slotId,_that.startsAt,_that.endsAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class OvernightStayDto extends StayPeriodDto {
  const OvernightStayDto({@DateOnlyConverter() required this.checkIn, @DateOnlyConverter() required this.checkOut,  String? $type}): $type = $type ?? 'overnight',super._();
  factory OvernightStayDto.fromJson(Map<String, dynamic> json) => _$OvernightStayDtoFromJson(json);

@DateOnlyConverter() final  DateTime checkIn;
@DateOnlyConverter() final  DateTime checkOut;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of StayPeriodDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OvernightStayDtoCopyWith<OvernightStayDto> get copyWith => _$OvernightStayDtoCopyWithImpl<OvernightStayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OvernightStayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OvernightStayDto&&(identical(other.checkIn, checkIn) || other.checkIn == checkIn)&&(identical(other.checkOut, checkOut) || other.checkOut == checkOut));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,checkIn,checkOut);
}

@override
String toString() {
    return 'StayPeriodDto.overnight(checkIn: $checkIn, checkOut: $checkOut)';
}


}

/// @nodoc
abstract mixin class $OvernightStayDtoCopyWith<$Res> implements $StayPeriodDtoCopyWith<$Res> {
  factory $OvernightStayDtoCopyWith(OvernightStayDto value, $Res Function(OvernightStayDto) _then) = _$OvernightStayDtoCopyWithImpl;
@useResult
$Res call({
@DateOnlyConverter() DateTime checkIn,@DateOnlyConverter() DateTime checkOut
});




}
/// @nodoc
class _$OvernightStayDtoCopyWithImpl<$Res>
    implements $OvernightStayDtoCopyWith<$Res> {
  _$OvernightStayDtoCopyWithImpl(this._self, this._then);

  final OvernightStayDto _self;
  final $Res Function(OvernightStayDto) _then;

/// Create a copy of StayPeriodDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? checkIn = null,Object? checkOut = null,}) {
  return _then(OvernightStayDto(
checkIn: null == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime,checkOut: null == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
@JsonSerializable()

class HourlyStayDto extends StayPeriodDto {
  const HourlyStayDto({required this.slotId, @UtcDateTimeConverter() required this.startsAt, @UtcDateTimeConverter() required this.endsAt,  String? $type}): $type = $type ?? 'hourly',super._();
  factory HourlyStayDto.fromJson(Map<String, dynamic> json) => _$HourlyStayDtoFromJson(json);

 final  String slotId;
@UtcDateTimeConverter() final  DateTime startsAt;
@UtcDateTimeConverter() final  DateTime endsAt;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of StayPeriodDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyStayDtoCopyWith<HourlyStayDto> get copyWith => _$HourlyStayDtoCopyWithImpl<HourlyStayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlyStayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyStayDto&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,slotId,startsAt,endsAt);
}

@override
String toString() {
    return 'StayPeriodDto.hourly(slotId: $slotId, startsAt: $startsAt, endsAt: $endsAt)';
}


}

/// @nodoc
abstract mixin class $HourlyStayDtoCopyWith<$Res> implements $StayPeriodDtoCopyWith<$Res> {
  factory $HourlyStayDtoCopyWith(HourlyStayDto value, $Res Function(HourlyStayDto) _then) = _$HourlyStayDtoCopyWithImpl;
@useResult
$Res call({
 String slotId,@UtcDateTimeConverter() DateTime startsAt,@UtcDateTimeConverter() DateTime endsAt
});




}
/// @nodoc
class _$HourlyStayDtoCopyWithImpl<$Res>
    implements $HourlyStayDtoCopyWith<$Res> {
  _$HourlyStayDtoCopyWithImpl(this._self, this._then);

  final HourlyStayDto _self;
  final $Res Function(HourlyStayDto) _then;

/// Create a copy of StayPeriodDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slotId = null,Object? startsAt = null,Object? endsAt = null,}) {
  return _then(HourlyStayDto(
slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$QuoteLineDto {

 String get label; Money get amount;
/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteLineDtoCopyWith<QuoteLineDto> get copyWith => _$QuoteLineDtoCopyWithImpl<QuoteLineDto>(this as QuoteLineDto, _$identity);

  /// Serializes this QuoteLineDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuoteLineDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteLineDto&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteLineDto;
  return Object.hash(runtimeType,_this.label,_this.amount);
}

@override
String toString() {
  final _this = this as QuoteLineDto;
  return 'QuoteLineDto(label: ${_this.label}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $QuoteLineDtoCopyWith<$Res>  {
  factory $QuoteLineDtoCopyWith(QuoteLineDto value, $Res Function(QuoteLineDto) _then) = _$QuoteLineDtoCopyWithImpl;
@useResult
$Res call({
 String label, Money amount
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$QuoteLineDtoCopyWithImpl<$Res>
    implements $QuoteLineDtoCopyWith<$Res> {
  _$QuoteLineDtoCopyWithImpl(this._self, this._then);

  final QuoteLineDto _self;
  final $Res Function(QuoteLineDto) _then;

/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? amount = null,}) {
  return _then(QuoteLineDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuoteLineDto].
extension QuoteLineDtoPatterns on QuoteLineDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteLineDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteLineDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteLineDto value)  $default,){
final _that = this;
switch (_that) {
case _QuoteLineDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteLineDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteLineDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  Money amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteLineDto() when $default != null:
return $default(_that.label,_that.amount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  Money amount)  $default,) {final _that = this;
switch (_that) {
case _QuoteLineDto():
return $default(_that.label,_that.amount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  Money amount)?  $default,) {final _that = this;
switch (_that) {
case _QuoteLineDto() when $default != null:
return $default(_that.label,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuoteLineDto implements QuoteLineDto {
  const _QuoteLineDto({required this.label, required this.amount});
  factory _QuoteLineDto.fromJson(Map<String, dynamic> json) => _$QuoteLineDtoFromJson(json);

@override final  String label;
@override final  Money amount;

/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteLineDtoCopyWith<_QuoteLineDto> get copyWith => __$QuoteLineDtoCopyWithImpl<_QuoteLineDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteLineDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteLineDto&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label,amount);
}

@override
String toString() {
    return 'QuoteLineDto(label: $label, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$QuoteLineDtoCopyWith<$Res> implements $QuoteLineDtoCopyWith<$Res> {
  factory _$QuoteLineDtoCopyWith(_QuoteLineDto value, $Res Function(_QuoteLineDto) _then) = __$QuoteLineDtoCopyWithImpl;
@override @useResult
$Res call({
 String label, Money amount
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$QuoteLineDtoCopyWithImpl<$Res>
    implements _$QuoteLineDtoCopyWith<$Res> {
  __$QuoteLineDtoCopyWithImpl(this._self, this._then);

  final _QuoteLineDto _self;
  final $Res Function(_QuoteLineDto) _then;

/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? amount = null,}) {
  return _then(_QuoteLineDto(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of QuoteLineDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// @nodoc
mixin _$QuoteDto {

 String get id; String get propertyName; String get timezone; List<QuoteLineDto> get lines; Money get total; String? get cancellationPolicy;
/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteDtoCopyWith<QuoteDto> get copyWith => _$QuoteDtoCopyWithImpl<QuoteDto>(this as QuoteDto, _$identity);

  /// Serializes this QuoteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuoteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.cancellationPolicy, _this.cancellationPolicy) || other.cancellationPolicy == _this.cancellationPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuoteDto;
  return Object.hash(runtimeType,_this.id,_this.propertyName,_this.timezone,const DeepCollectionEquality().hash(_this.lines),_this.total,_this.cancellationPolicy);
}

@override
String toString() {
  final _this = this as QuoteDto;
  return 'QuoteDto(id: ${_this.id}, propertyName: ${_this.propertyName}, timezone: ${_this.timezone}, lines: ${_this.lines}, total: ${_this.total}, cancellationPolicy: ${_this.cancellationPolicy})';
}


}

/// @nodoc
abstract mixin class $QuoteDtoCopyWith<$Res>  {
  factory $QuoteDtoCopyWith(QuoteDto value, $Res Function(QuoteDto) _then) = _$QuoteDtoCopyWithImpl;
@useResult
$Res call({
 String id, String propertyName, String timezone, List<QuoteLineDto> lines, Money total, String? cancellationPolicy
});


$MoneyCopyWith<$Res> get total;

}
/// @nodoc
class _$QuoteDtoCopyWithImpl<$Res>
    implements $QuoteDtoCopyWith<$Res> {
  _$QuoteDtoCopyWithImpl(this._self, this._then);

  final QuoteDto _self;
  final $Res Function(QuoteDto) _then;

/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? propertyName = null,Object? timezone = null,Object? lines = null,Object? total = null,Object? cancellationPolicy = freezed,}) {
  return _then(QuoteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuoteLineDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,cancellationPolicy: freezed == cancellationPolicy ? _self.cancellationPolicy : cancellationPolicy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [QuoteDto].
extension QuoteDtoPatterns on QuoteDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuoteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuoteDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuoteDto value)  $default,){
final _that = this;
switch (_that) {
case _QuoteDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuoteDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuoteDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String propertyName,  String timezone,  List<QuoteLineDto> lines,  Money total,  String? cancellationPolicy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuoteDto() when $default != null:
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String propertyName,  String timezone,  List<QuoteLineDto> lines,  Money total,  String? cancellationPolicy)  $default,) {final _that = this;
switch (_that) {
case _QuoteDto():
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String propertyName,  String timezone,  List<QuoteLineDto> lines,  Money total,  String? cancellationPolicy)?  $default,) {final _that = this;
switch (_that) {
case _QuoteDto() when $default != null:
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuoteDto extends QuoteDto {
  const _QuoteDto({required this.id, required this.propertyName, required this.timezone, required  List<QuoteLineDto> lines, required this.total, this.cancellationPolicy}): _lines = lines,super._();
  factory _QuoteDto.fromJson(Map<String, dynamic> json) => _$QuoteDtoFromJson(json);

@override final  String id;
@override final  String propertyName;
@override final  String timezone;
 final  List<QuoteLineDto> _lines;
@override List<QuoteLineDto> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  Money total;
@override final  String? cancellationPolicy;

/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteDtoCopyWith<_QuoteDto> get copyWith => __$QuoteDtoCopyWithImpl<_QuoteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuoteDto&&(identical(other.id, id) || other.id == id)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.total, total) || other.total == total)&&(identical(other.cancellationPolicy, cancellationPolicy) || other.cancellationPolicy == cancellationPolicy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,propertyName,timezone,const DeepCollectionEquality().hash(_lines),total,cancellationPolicy);
}

@override
String toString() {
    return 'QuoteDto(id: $id, propertyName: $propertyName, timezone: $timezone, lines: $lines, total: $total, cancellationPolicy: $cancellationPolicy)';
}


}

/// @nodoc
abstract mixin class _$QuoteDtoCopyWith<$Res> implements $QuoteDtoCopyWith<$Res> {
  factory _$QuoteDtoCopyWith(_QuoteDto value, $Res Function(_QuoteDto) _then) = __$QuoteDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String propertyName, String timezone, List<QuoteLineDto> lines, Money total, String? cancellationPolicy
});


@override $MoneyCopyWith<$Res> get total;

}
/// @nodoc
class __$QuoteDtoCopyWithImpl<$Res>
    implements _$QuoteDtoCopyWith<$Res> {
  __$QuoteDtoCopyWithImpl(this._self, this._then);

  final _QuoteDto _self;
  final $Res Function(_QuoteDto) _then;

/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? propertyName = null,Object? timezone = null,Object? lines = null,Object? total = null,Object? cancellationPolicy = freezed,}) {
  return _then(_QuoteDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuoteLineDto>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,cancellationPolicy: freezed == cancellationPolicy ? _self.cancellationPolicy : cancellationPolicy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of QuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// @nodoc
mixin _$BookingDto {

 String get id; String get reference; String get propertyId; String get propertyName; String get timezone; StayPeriodDto get stay; int get guests; int get rooms; Money get total; String get status; String get paymentStatus; String? get thumbnailUrl; String? get guestName; bool get canCancel; bool get canReview;
/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDtoCopyWith<BookingDto> get copyWith => _$BookingDtoCopyWithImpl<BookingDto>(this as BookingDto, _$identity);

  /// Serializes this BookingDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BookingDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&(identical(other.guests, _this.guests) || other.guests == _this.guests)&&(identical(other.rooms, _this.rooms) || other.rooms == _this.rooms)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.guestName, _this.guestName) || other.guestName == _this.guestName)&&(identical(other.canCancel, _this.canCancel) || other.canCancel == _this.canCancel)&&(identical(other.canReview, _this.canReview) || other.canReview == _this.canReview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BookingDto;
  return Object.hash(runtimeType,_this.id,_this.reference,_this.propertyId,_this.propertyName,_this.timezone,_this.stay,_this.guests,_this.rooms,_this.total,_this.status,_this.paymentStatus,_this.thumbnailUrl,_this.guestName,_this.canCancel,_this.canReview);
}

@override
String toString() {
  final _this = this as BookingDto;
  return 'BookingDto(id: ${_this.id}, reference: ${_this.reference}, propertyId: ${_this.propertyId}, propertyName: ${_this.propertyName}, timezone: ${_this.timezone}, stay: ${_this.stay}, guests: ${_this.guests}, rooms: ${_this.rooms}, total: ${_this.total}, status: ${_this.status}, paymentStatus: ${_this.paymentStatus}, thumbnailUrl: ${_this.thumbnailUrl}, guestName: ${_this.guestName}, canCancel: ${_this.canCancel}, canReview: ${_this.canReview})';
}


}

/// @nodoc
abstract mixin class $BookingDtoCopyWith<$Res>  {
  factory $BookingDtoCopyWith(BookingDto value, $Res Function(BookingDto) _then) = _$BookingDtoCopyWithImpl;
@useResult
$Res call({
 String id, String reference, String propertyId, String propertyName, String timezone, StayPeriodDto stay, int guests, int rooms, Money total, String status, String paymentStatus, String? thumbnailUrl, String? guestName, bool canCancel, bool canReview
});


$StayPeriodDtoCopyWith<$Res> get stay;$MoneyCopyWith<$Res> get total;

}
/// @nodoc
class _$BookingDtoCopyWithImpl<$Res>
    implements $BookingDtoCopyWith<$Res> {
  _$BookingDtoCopyWithImpl(this._self, this._then);

  final BookingDto _self;
  final $Res Function(BookingDto) _then;

/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? propertyId = null,Object? propertyName = null,Object? timezone = null,Object? stay = null,Object? guests = null,Object? rooms = null,Object? total = null,Object? status = null,Object? paymentStatus = null,Object? thumbnailUrl = freezed,Object? guestName = freezed,Object? canCancel = null,Object? canReview = null,}) {
  return _then(BookingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriodDto,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,guestName: freezed == guestName ? _self.guestName : guestName // ignore: cast_nullable_to_non_nullable
as String?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,canReview: null == canReview ? _self.canReview : canReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodDtoCopyWith<$Res> get stay {
  
  return $StayPeriodDtoCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingDto].
extension BookingDtoPatterns on BookingDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDto value)  $default,){
final _that = this;
switch (_that) {
case _BookingDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDto value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriodDto stay,  int guests,  int rooms,  Money total,  String status,  String paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDto() when $default != null:
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriodDto stay,  int guests,  int rooms,  Money total,  String status,  String paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)  $default,) {final _that = this;
switch (_that) {
case _BookingDto():
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriodDto stay,  int guests,  int rooms,  Money total,  String status,  String paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)?  $default,) {final _that = this;
switch (_that) {
case _BookingDto() when $default != null:
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingDto extends BookingDto {
  const _BookingDto({required this.id, required this.reference, required this.propertyId, required this.propertyName, required this.timezone, required this.stay, required this.guests, required this.rooms, required this.total, required this.status, required this.paymentStatus, this.thumbnailUrl, this.guestName, this.canCancel = false, this.canReview = false}): super._();
  factory _BookingDto.fromJson(Map<String, dynamic> json) => _$BookingDtoFromJson(json);

@override final  String id;
@override final  String reference;
@override final  String propertyId;
@override final  String propertyName;
@override final  String timezone;
@override final  StayPeriodDto stay;
@override final  int guests;
@override final  int rooms;
@override final  Money total;
@override final  String status;
@override final  String paymentStatus;
@override final  String? thumbnailUrl;
@override final  String? guestName;
@override@JsonKey() final  bool canCancel;
@override@JsonKey() final  bool canReview;

/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDtoCopyWith<_BookingDto> get copyWith => __$BookingDtoCopyWithImpl<_BookingDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDto&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.stay, stay) || other.stay == stay)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.total, total) || other.total == total)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.guestName, guestName) || other.guestName == guestName)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&(identical(other.canReview, canReview) || other.canReview == canReview));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reference,propertyId,propertyName,timezone,stay,guests,rooms,total,status,paymentStatus,thumbnailUrl,guestName,canCancel,canReview);
}

@override
String toString() {
    return 'BookingDto(id: $id, reference: $reference, propertyId: $propertyId, propertyName: $propertyName, timezone: $timezone, stay: $stay, guests: $guests, rooms: $rooms, total: $total, status: $status, paymentStatus: $paymentStatus, thumbnailUrl: $thumbnailUrl, guestName: $guestName, canCancel: $canCancel, canReview: $canReview)';
}


}

/// @nodoc
abstract mixin class _$BookingDtoCopyWith<$Res> implements $BookingDtoCopyWith<$Res> {
  factory _$BookingDtoCopyWith(_BookingDto value, $Res Function(_BookingDto) _then) = __$BookingDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String reference, String propertyId, String propertyName, String timezone, StayPeriodDto stay, int guests, int rooms, Money total, String status, String paymentStatus, String? thumbnailUrl, String? guestName, bool canCancel, bool canReview
});


@override $StayPeriodDtoCopyWith<$Res> get stay;@override $MoneyCopyWith<$Res> get total;

}
/// @nodoc
class __$BookingDtoCopyWithImpl<$Res>
    implements _$BookingDtoCopyWith<$Res> {
  __$BookingDtoCopyWithImpl(this._self, this._then);

  final _BookingDto _self;
  final $Res Function(_BookingDto) _then;

/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? propertyId = null,Object? propertyName = null,Object? timezone = null,Object? stay = null,Object? guests = null,Object? rooms = null,Object? total = null,Object? status = null,Object? paymentStatus = null,Object? thumbnailUrl = freezed,Object? guestName = freezed,Object? canCancel = null,Object? canReview = null,}) {
  return _then(_BookingDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriodDto,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,guestName: freezed == guestName ? _self.guestName : guestName // ignore: cast_nullable_to_non_nullable
as String?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,canReview: null == canReview ? _self.canReview : canReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodDtoCopyWith<$Res> get stay {
  
  return $StayPeriodDtoCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}/// Create a copy of BookingDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

// dart format on
