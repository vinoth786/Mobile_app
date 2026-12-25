// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hourly_stay_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HourlySlotDto {

 String get id; String get roomId; String get roomName;@UtcDateTimeConverter() DateTime get startsAt;@UtcDateTimeConverter() DateTime get endsAt; Money get price; int get available;
/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlySlotDtoCopyWith<HourlySlotDto> get copyWith => _$HourlySlotDtoCopyWithImpl<HourlySlotDto>(this as HourlySlotDto, _$identity);

  /// Serializes this HourlySlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HourlySlotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlySlotDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.startsAt, _this.startsAt) || other.startsAt == _this.startsAt)&&(identical(other.endsAt, _this.endsAt) || other.endsAt == _this.endsAt)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HourlySlotDto;
  return Object.hash(runtimeType,_this.id,_this.roomId,_this.roomName,_this.startsAt,_this.endsAt,_this.price,_this.available);
}

@override
String toString() {
  final _this = this as HourlySlotDto;
  return 'HourlySlotDto(id: ${_this.id}, roomId: ${_this.roomId}, roomName: ${_this.roomName}, startsAt: ${_this.startsAt}, endsAt: ${_this.endsAt}, price: ${_this.price}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $HourlySlotDtoCopyWith<$Res>  {
  factory $HourlySlotDtoCopyWith(HourlySlotDto value, $Res Function(HourlySlotDto) _then) = _$HourlySlotDtoCopyWithImpl;
@useResult
$Res call({
 String id, String roomId, String roomName,@UtcDateTimeConverter() DateTime startsAt,@UtcDateTimeConverter() DateTime endsAt, Money price, int available
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$HourlySlotDtoCopyWithImpl<$Res>
    implements $HourlySlotDtoCopyWith<$Res> {
  _$HourlySlotDtoCopyWithImpl(this._self, this._then);

  final HourlySlotDto _self;
  final $Res Function(HourlySlotDto) _then;

/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? roomName = null,Object? startsAt = null,Object? endsAt = null,Object? price = null,Object? available = null,}) {
  return _then(HourlySlotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [HourlySlotDto].
extension HourlySlotDtoPatterns on HourlySlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HourlySlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HourlySlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HourlySlotDto value)  $default,){
final _that = this;
switch (_that) {
case _HourlySlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HourlySlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _HourlySlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roomId,  String roomName, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt,  Money price,  int available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HourlySlotDto() when $default != null:
return $default(_that.id,_that.roomId,_that.roomName,_that.startsAt,_that.endsAt,_that.price,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roomId,  String roomName, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt,  Money price,  int available)  $default,) {final _that = this;
switch (_that) {
case _HourlySlotDto():
return $default(_that.id,_that.roomId,_that.roomName,_that.startsAt,_that.endsAt,_that.price,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roomId,  String roomName, @UtcDateTimeConverter()  DateTime startsAt, @UtcDateTimeConverter()  DateTime endsAt,  Money price,  int available)?  $default,) {final _that = this;
switch (_that) {
case _HourlySlotDto() when $default != null:
return $default(_that.id,_that.roomId,_that.roomName,_that.startsAt,_that.endsAt,_that.price,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HourlySlotDto extends HourlySlotDto {
  const _HourlySlotDto({required this.id, required this.roomId, required this.roomName, @UtcDateTimeConverter() required this.startsAt, @UtcDateTimeConverter() required this.endsAt, required this.price, required this.available}): super._();
  factory _HourlySlotDto.fromJson(Map<String, dynamic> json) => _$HourlySlotDtoFromJson(json);

@override final  String id;
@override final  String roomId;
@override final  String roomName;
@override@UtcDateTimeConverter() final  DateTime startsAt;
@override@UtcDateTimeConverter() final  DateTime endsAt;
@override final  Money price;
@override final  int available;

/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlySlotDtoCopyWith<_HourlySlotDto> get copyWith => __$HourlySlotDtoCopyWithImpl<_HourlySlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlySlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlySlotDto&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.endsAt, endsAt) || other.endsAt == endsAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,roomId,roomName,startsAt,endsAt,price,available);
}

@override
String toString() {
    return 'HourlySlotDto(id: $id, roomId: $roomId, roomName: $roomName, startsAt: $startsAt, endsAt: $endsAt, price: $price, available: $available)';
}


}

/// @nodoc
abstract mixin class _$HourlySlotDtoCopyWith<$Res> implements $HourlySlotDtoCopyWith<$Res> {
  factory _$HourlySlotDtoCopyWith(_HourlySlotDto value, $Res Function(_HourlySlotDto) _then) = __$HourlySlotDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String roomId, String roomName,@UtcDateTimeConverter() DateTime startsAt,@UtcDateTimeConverter() DateTime endsAt, Money price, int available
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$HourlySlotDtoCopyWithImpl<$Res>
    implements _$HourlySlotDtoCopyWith<$Res> {
  __$HourlySlotDtoCopyWithImpl(this._self, this._then);

  final _HourlySlotDto _self;
  final $Res Function(_HourlySlotDto) _then;

/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? roomName = null,Object? startsAt = null,Object? endsAt = null,Object? price = null,Object? available = null,}) {
  return _then(_HourlySlotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,endsAt: null == endsAt ? _self.endsAt : endsAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of HourlySlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// @nodoc
mixin _$HourlyAvailabilityDto {

 List<HourlySlotDto> get slots; int get bookingWindowDays;
/// Create a copy of HourlyAvailabilityDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyAvailabilityDtoCopyWith<HourlyAvailabilityDto> get copyWith => _$HourlyAvailabilityDtoCopyWithImpl<HourlyAvailabilityDto>(this as HourlyAvailabilityDto, _$identity);

  /// Serializes this HourlyAvailabilityDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HourlyAvailabilityDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyAvailabilityDto&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&(identical(other.bookingWindowDays, _this.bookingWindowDays) || other.bookingWindowDays == _this.bookingWindowDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HourlyAvailabilityDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.slots),_this.bookingWindowDays);
}

@override
String toString() {
  final _this = this as HourlyAvailabilityDto;
  return 'HourlyAvailabilityDto(slots: ${_this.slots}, bookingWindowDays: ${_this.bookingWindowDays})';
}


}

/// @nodoc
abstract mixin class $HourlyAvailabilityDtoCopyWith<$Res>  {
  factory $HourlyAvailabilityDtoCopyWith(HourlyAvailabilityDto value, $Res Function(HourlyAvailabilityDto) _then) = _$HourlyAvailabilityDtoCopyWithImpl;
@useResult
$Res call({
 List<HourlySlotDto> slots, int bookingWindowDays
});




}
/// @nodoc
class _$HourlyAvailabilityDtoCopyWithImpl<$Res>
    implements $HourlyAvailabilityDtoCopyWith<$Res> {
  _$HourlyAvailabilityDtoCopyWithImpl(this._self, this._then);

  final HourlyAvailabilityDto _self;
  final $Res Function(HourlyAvailabilityDto) _then;

/// Create a copy of HourlyAvailabilityDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slots = null,Object? bookingWindowDays = null,}) {
  return _then(HourlyAvailabilityDto(
slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<HourlySlotDto>,bookingWindowDays: null == bookingWindowDays ? _self.bookingWindowDays : bookingWindowDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HourlyAvailabilityDto].
extension HourlyAvailabilityDtoPatterns on HourlyAvailabilityDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HourlyAvailabilityDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HourlyAvailabilityDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HourlyAvailabilityDto value)  $default,){
final _that = this;
switch (_that) {
case _HourlyAvailabilityDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HourlyAvailabilityDto value)?  $default,){
final _that = this;
switch (_that) {
case _HourlyAvailabilityDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HourlySlotDto> slots,  int bookingWindowDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HourlyAvailabilityDto() when $default != null:
return $default(_that.slots,_that.bookingWindowDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HourlySlotDto> slots,  int bookingWindowDays)  $default,) {final _that = this;
switch (_that) {
case _HourlyAvailabilityDto():
return $default(_that.slots,_that.bookingWindowDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HourlySlotDto> slots,  int bookingWindowDays)?  $default,) {final _that = this;
switch (_that) {
case _HourlyAvailabilityDto() when $default != null:
return $default(_that.slots,_that.bookingWindowDays);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HourlyAvailabilityDto extends HourlyAvailabilityDto {
  const _HourlyAvailabilityDto({required  List<HourlySlotDto> slots, this.bookingWindowDays = HourlyStayPolicy.defaultWindowDays}): _slots = slots,super._();
  factory _HourlyAvailabilityDto.fromJson(Map<String, dynamic> json) => _$HourlyAvailabilityDtoFromJson(json);

 final  List<HourlySlotDto> _slots;
@override List<HourlySlotDto> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

@override@JsonKey() final  int bookingWindowDays;

/// Create a copy of HourlyAvailabilityDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyAvailabilityDtoCopyWith<_HourlyAvailabilityDto> get copyWith => __$HourlyAvailabilityDtoCopyWithImpl<_HourlyAvailabilityDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HourlyAvailabilityDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyAvailabilityDto&&const DeepCollectionEquality().equals(other.slots, _slots)&&(identical(other.bookingWindowDays, bookingWindowDays) || other.bookingWindowDays == bookingWindowDays));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_slots),bookingWindowDays);
}

@override
String toString() {
    return 'HourlyAvailabilityDto(slots: $slots, bookingWindowDays: $bookingWindowDays)';
}


}

/// @nodoc
abstract mixin class _$HourlyAvailabilityDtoCopyWith<$Res> implements $HourlyAvailabilityDtoCopyWith<$Res> {
  factory _$HourlyAvailabilityDtoCopyWith(_HourlyAvailabilityDto value, $Res Function(_HourlyAvailabilityDto) _then) = __$HourlyAvailabilityDtoCopyWithImpl;
@override @useResult
$Res call({
 List<HourlySlotDto> slots, int bookingWindowDays
});




}
/// @nodoc
class __$HourlyAvailabilityDtoCopyWithImpl<$Res>
    implements _$HourlyAvailabilityDtoCopyWith<$Res> {
  __$HourlyAvailabilityDtoCopyWithImpl(this._self, this._then);

  final _HourlyAvailabilityDto _self;
  final $Res Function(_HourlyAvailabilityDto) _then;

/// Create a copy of HourlyAvailabilityDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slots = null,Object? bookingWindowDays = null,}) {
  return _then(_HourlyAvailabilityDto(
slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<HourlySlotDto>,bookingWindowDays: null == bookingWindowDays ? _self.bookingWindowDays : bookingWindowDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
