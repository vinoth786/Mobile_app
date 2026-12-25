// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hourly_slot.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HourlySlot {

 String get id; String get roomId; String get roomName;/// Instants in UTC.
 DateTime get start; DateTime get end;/// Total for the slot. The backend sets it per date, time and demand.
 Money get price; int get available;
/// Create a copy of HourlySlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlySlotCopyWith<HourlySlot> get copyWith => _$HourlySlotCopyWithImpl<HourlySlot>(this as HourlySlot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HourlySlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlySlot&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.roomName, _this.roomName) || other.roomName == _this.roomName)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.available, _this.available) || other.available == _this.available));
}


@override
int get hashCode {
  final _this = this as HourlySlot;
  return Object.hash(runtimeType,_this.id,_this.roomId,_this.roomName,_this.start,_this.end,_this.price,_this.available);
}

@override
String toString() {
  final _this = this as HourlySlot;
  return 'HourlySlot(id: ${_this.id}, roomId: ${_this.roomId}, roomName: ${_this.roomName}, start: ${_this.start}, end: ${_this.end}, price: ${_this.price}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $HourlySlotCopyWith<$Res>  {
  factory $HourlySlotCopyWith(HourlySlot value, $Res Function(HourlySlot) _then) = _$HourlySlotCopyWithImpl;
@useResult
$Res call({
 String id, String roomId, String roomName, DateTime start, DateTime end, Money price, int available
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$HourlySlotCopyWithImpl<$Res>
    implements $HourlySlotCopyWith<$Res> {
  _$HourlySlotCopyWithImpl(this._self, this._then);

  final HourlySlot _self;
  final $Res Function(HourlySlot) _then;

/// Create a copy of HourlySlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roomId = null,Object? roomName = null,Object? start = null,Object? end = null,Object? price = null,Object? available = null,}) {
  return _then(HourlySlot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of HourlySlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [HourlySlot].
extension HourlySlotPatterns on HourlySlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HourlySlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HourlySlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HourlySlot value)  $default,){
final _that = this;
switch (_that) {
case _HourlySlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HourlySlot value)?  $default,){
final _that = this;
switch (_that) {
case _HourlySlot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String roomId,  String roomName,  DateTime start,  DateTime end,  Money price,  int available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HourlySlot() when $default != null:
return $default(_that.id,_that.roomId,_that.roomName,_that.start,_that.end,_that.price,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String roomId,  String roomName,  DateTime start,  DateTime end,  Money price,  int available)  $default,) {final _that = this;
switch (_that) {
case _HourlySlot():
return $default(_that.id,_that.roomId,_that.roomName,_that.start,_that.end,_that.price,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String roomId,  String roomName,  DateTime start,  DateTime end,  Money price,  int available)?  $default,) {final _that = this;
switch (_that) {
case _HourlySlot() when $default != null:
return $default(_that.id,_that.roomId,_that.roomName,_that.start,_that.end,_that.price,_that.available);case _:
  return null;

}
}

}

/// @nodoc


class _HourlySlot extends HourlySlot {
  const _HourlySlot({required this.id, required this.roomId, required this.roomName, required this.start, required this.end, required this.price, required this.available}): super._();
  

@override final  String id;
@override final  String roomId;
@override final  String roomName;
/// Instants in UTC.
@override final  DateTime start;
@override final  DateTime end;
/// Total for the slot. The backend sets it per date, time and demand.
@override final  Money price;
@override final  int available;

/// Create a copy of HourlySlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlySlotCopyWith<_HourlySlot> get copyWith => __$HourlySlotCopyWithImpl<_HourlySlot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlySlot&&(identical(other.id, id) || other.id == id)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.roomName, roomName) || other.roomName == roomName)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.price, price) || other.price == price)&&(identical(other.available, available) || other.available == available));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,roomId,roomName,start,end,price,available);
}

@override
String toString() {
    return 'HourlySlot(id: $id, roomId: $roomId, roomName: $roomName, start: $start, end: $end, price: $price, available: $available)';
}


}

/// @nodoc
abstract mixin class _$HourlySlotCopyWith<$Res> implements $HourlySlotCopyWith<$Res> {
  factory _$HourlySlotCopyWith(_HourlySlot value, $Res Function(_HourlySlot) _then) = __$HourlySlotCopyWithImpl;
@override @useResult
$Res call({
 String id, String roomId, String roomName, DateTime start, DateTime end, Money price, int available
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$HourlySlotCopyWithImpl<$Res>
    implements _$HourlySlotCopyWith<$Res> {
  __$HourlySlotCopyWithImpl(this._self, this._then);

  final _HourlySlot _self;
  final $Res Function(_HourlySlot) _then;

/// Create a copy of HourlySlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roomId = null,Object? roomName = null,Object? start = null,Object? end = null,Object? price = null,Object? available = null,}) {
  return _then(_HourlySlot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,roomName: null == roomName ? _self.roomName : roomName // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of HourlySlot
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
mixin _$HourlyAvailability {

 List<HourlySlot> get slots;/// How far ahead the host accepts hourly bookings.
 int get windowDays;
/// Create a copy of HourlyAvailability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyAvailabilityCopyWith<HourlyAvailability> get copyWith => _$HourlyAvailabilityCopyWithImpl<HourlyAvailability>(this as HourlyAvailability, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HourlyAvailability;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyAvailability&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&(identical(other.windowDays, _this.windowDays) || other.windowDays == _this.windowDays));
}


@override
int get hashCode {
  final _this = this as HourlyAvailability;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.slots),_this.windowDays);
}

@override
String toString() {
  final _this = this as HourlyAvailability;
  return 'HourlyAvailability(slots: ${_this.slots}, windowDays: ${_this.windowDays})';
}


}

/// @nodoc
abstract mixin class $HourlyAvailabilityCopyWith<$Res>  {
  factory $HourlyAvailabilityCopyWith(HourlyAvailability value, $Res Function(HourlyAvailability) _then) = _$HourlyAvailabilityCopyWithImpl;
@useResult
$Res call({
 List<HourlySlot> slots, int windowDays
});




}
/// @nodoc
class _$HourlyAvailabilityCopyWithImpl<$Res>
    implements $HourlyAvailabilityCopyWith<$Res> {
  _$HourlyAvailabilityCopyWithImpl(this._self, this._then);

  final HourlyAvailability _self;
  final $Res Function(HourlyAvailability) _then;

/// Create a copy of HourlyAvailability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slots = null,Object? windowDays = null,}) {
  return _then(HourlyAvailability(
slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<HourlySlot>,windowDays: null == windowDays ? _self.windowDays : windowDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [HourlyAvailability].
extension HourlyAvailabilityPatterns on HourlyAvailability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HourlyAvailability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HourlyAvailability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HourlyAvailability value)  $default,){
final _that = this;
switch (_that) {
case _HourlyAvailability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HourlyAvailability value)?  $default,){
final _that = this;
switch (_that) {
case _HourlyAvailability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<HourlySlot> slots,  int windowDays)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HourlyAvailability() when $default != null:
return $default(_that.slots,_that.windowDays);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<HourlySlot> slots,  int windowDays)  $default,) {final _that = this;
switch (_that) {
case _HourlyAvailability():
return $default(_that.slots,_that.windowDays);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<HourlySlot> slots,  int windowDays)?  $default,) {final _that = this;
switch (_that) {
case _HourlyAvailability() when $default != null:
return $default(_that.slots,_that.windowDays);case _:
  return null;

}
}

}

/// @nodoc


class _HourlyAvailability implements HourlyAvailability {
  const _HourlyAvailability({required  List<HourlySlot> slots, required this.windowDays}): _slots = slots;
  

 final  List<HourlySlot> _slots;
@override List<HourlySlot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

/// How far ahead the host accepts hourly bookings.
@override final  int windowDays;

/// Create a copy of HourlyAvailability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HourlyAvailabilityCopyWith<_HourlyAvailability> get copyWith => __$HourlyAvailabilityCopyWithImpl<_HourlyAvailability>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HourlyAvailability&&const DeepCollectionEquality().equals(other.slots, _slots)&&(identical(other.windowDays, windowDays) || other.windowDays == windowDays));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_slots),windowDays);
}

@override
String toString() {
    return 'HourlyAvailability(slots: $slots, windowDays: $windowDays)';
}


}

/// @nodoc
abstract mixin class _$HourlyAvailabilityCopyWith<$Res> implements $HourlyAvailabilityCopyWith<$Res> {
  factory _$HourlyAvailabilityCopyWith(_HourlyAvailability value, $Res Function(_HourlyAvailability) _then) = __$HourlyAvailabilityCopyWithImpl;
@override @useResult
$Res call({
 List<HourlySlot> slots, int windowDays
});




}
/// @nodoc
class __$HourlyAvailabilityCopyWithImpl<$Res>
    implements _$HourlyAvailabilityCopyWith<$Res> {
  __$HourlyAvailabilityCopyWithImpl(this._self, this._then);

  final _HourlyAvailability _self;
  final $Res Function(_HourlyAvailability) _then;

/// Create a copy of HourlyAvailability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slots = null,Object? windowDays = null,}) {
  return _then(_HourlyAvailability(
slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<HourlySlot>,windowDays: null == windowDays ? _self.windowDays : windowDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
