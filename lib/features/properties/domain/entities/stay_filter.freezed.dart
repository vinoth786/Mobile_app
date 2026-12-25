// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stay_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StayFilter {

 String get query; String? get destinationId; Set<PropertyType> get types; StayKind get kind; DateTime? get checkIn; DateTime? get checkOut;/// Calendar date of an hourly stay.
 DateTime? get date; int get hours; int get guests; int get rooms;
/// Create a copy of StayFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StayFilterCopyWith<StayFilter> get copyWith => _$StayFilterCopyWithImpl<StayFilter>(this as StayFilter, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StayFilter;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StayFilter&&(identical(other.query, _this.query) || other.query == _this.query)&&(identical(other.destinationId, _this.destinationId) || other.destinationId == _this.destinationId)&&const DeepCollectionEquality().equals(other.types, _this.types)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.checkIn, _this.checkIn) || other.checkIn == _this.checkIn)&&(identical(other.checkOut, _this.checkOut) || other.checkOut == _this.checkOut)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.guests, _this.guests) || other.guests == _this.guests)&&(identical(other.rooms, _this.rooms) || other.rooms == _this.rooms));
}


@override
int get hashCode {
  final _this = this as StayFilter;
  return Object.hash(runtimeType,_this.query,_this.destinationId,const DeepCollectionEquality().hash(_this.types),_this.kind,_this.checkIn,_this.checkOut,_this.date,_this.hours,_this.guests,_this.rooms);
}

@override
String toString() {
  final _this = this as StayFilter;
  return 'StayFilter(query: ${_this.query}, destinationId: ${_this.destinationId}, types: ${_this.types}, kind: ${_this.kind}, checkIn: ${_this.checkIn}, checkOut: ${_this.checkOut}, date: ${_this.date}, hours: ${_this.hours}, guests: ${_this.guests}, rooms: ${_this.rooms})';
}


}

/// @nodoc
abstract mixin class $StayFilterCopyWith<$Res>  {
  factory $StayFilterCopyWith(StayFilter value, $Res Function(StayFilter) _then) = _$StayFilterCopyWithImpl;
@useResult
$Res call({
 String query, String? destinationId, Set<PropertyType> types, StayKind kind, DateTime? checkIn, DateTime? checkOut, DateTime? date, int hours, int guests, int rooms
});




}
/// @nodoc
class _$StayFilterCopyWithImpl<$Res>
    implements $StayFilterCopyWith<$Res> {
  _$StayFilterCopyWithImpl(this._self, this._then);

  final StayFilter _self;
  final $Res Function(StayFilter) _then;

/// Create a copy of StayFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? destinationId = freezed,Object? types = null,Object? kind = null,Object? checkIn = freezed,Object? checkOut = freezed,Object? date = freezed,Object? hours = null,Object? guests = null,Object? rooms = null,}) {
  return _then(StayFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self.types : types // ignore: cast_nullable_to_non_nullable
as Set<PropertyType>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StayKind,checkIn: freezed == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime?,checkOut: freezed == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [StayFilter].
extension StayFilterPatterns on StayFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StayFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StayFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StayFilter value)  $default,){
final _that = this;
switch (_that) {
case _StayFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StayFilter value)?  $default,){
final _that = this;
switch (_that) {
case _StayFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  String? destinationId,  Set<PropertyType> types,  StayKind kind,  DateTime? checkIn,  DateTime? checkOut,  DateTime? date,  int hours,  int guests,  int rooms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StayFilter() when $default != null:
return $default(_that.query,_that.destinationId,_that.types,_that.kind,_that.checkIn,_that.checkOut,_that.date,_that.hours,_that.guests,_that.rooms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  String? destinationId,  Set<PropertyType> types,  StayKind kind,  DateTime? checkIn,  DateTime? checkOut,  DateTime? date,  int hours,  int guests,  int rooms)  $default,) {final _that = this;
switch (_that) {
case _StayFilter():
return $default(_that.query,_that.destinationId,_that.types,_that.kind,_that.checkIn,_that.checkOut,_that.date,_that.hours,_that.guests,_that.rooms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  String? destinationId,  Set<PropertyType> types,  StayKind kind,  DateTime? checkIn,  DateTime? checkOut,  DateTime? date,  int hours,  int guests,  int rooms)?  $default,) {final _that = this;
switch (_that) {
case _StayFilter() when $default != null:
return $default(_that.query,_that.destinationId,_that.types,_that.kind,_that.checkIn,_that.checkOut,_that.date,_that.hours,_that.guests,_that.rooms);case _:
  return null;

}
}

}

/// @nodoc


class _StayFilter extends StayFilter {
  const _StayFilter({this.query = '', this.destinationId,  Set<PropertyType> types = const <PropertyType>{}, this.kind = StayKind.overnight, this.checkIn, this.checkOut, this.date, this.hours = HourlyStayPolicy.minHours, this.guests = 1, this.rooms = 1}): _types = types,super._();
  

@override@JsonKey() final  String query;
@override final  String? destinationId;
 final  Set<PropertyType> _types;
@override@JsonKey() Set<PropertyType> get types {
  if (_types is EqualUnmodifiableSetView) return _types;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_types);
}

@override@JsonKey() final  StayKind kind;
@override final  DateTime? checkIn;
@override final  DateTime? checkOut;
/// Calendar date of an hourly stay.
@override final  DateTime? date;
@override@JsonKey() final  int hours;
@override@JsonKey() final  int guests;
@override@JsonKey() final  int rooms;

/// Create a copy of StayFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StayFilterCopyWith<_StayFilter> get copyWith => __$StayFilterCopyWithImpl<_StayFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StayFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.destinationId, destinationId) || other.destinationId == destinationId)&&const DeepCollectionEquality().equals(other.types, _types)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.checkIn, checkIn) || other.checkIn == checkIn)&&(identical(other.checkOut, checkOut) || other.checkOut == checkOut)&&(identical(other.date, date) || other.date == date)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.rooms, rooms) || other.rooms == rooms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,destinationId,const DeepCollectionEquality().hash(_types),kind,checkIn,checkOut,date,hours,guests,rooms);
}

@override
String toString() {
    return 'StayFilter(query: $query, destinationId: $destinationId, types: $types, kind: $kind, checkIn: $checkIn, checkOut: $checkOut, date: $date, hours: $hours, guests: $guests, rooms: $rooms)';
}


}

/// @nodoc
abstract mixin class _$StayFilterCopyWith<$Res> implements $StayFilterCopyWith<$Res> {
  factory _$StayFilterCopyWith(_StayFilter value, $Res Function(_StayFilter) _then) = __$StayFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, String? destinationId, Set<PropertyType> types, StayKind kind, DateTime? checkIn, DateTime? checkOut, DateTime? date, int hours, int guests, int rooms
});




}
/// @nodoc
class __$StayFilterCopyWithImpl<$Res>
    implements _$StayFilterCopyWith<$Res> {
  __$StayFilterCopyWithImpl(this._self, this._then);

  final _StayFilter _self;
  final $Res Function(_StayFilter) _then;

/// Create a copy of StayFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? destinationId = freezed,Object? types = null,Object? kind = null,Object? checkIn = freezed,Object? checkOut = freezed,Object? date = freezed,Object? hours = null,Object? guests = null,Object? rooms = null,}) {
  return _then(_StayFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,destinationId: freezed == destinationId ? _self.destinationId : destinationId // ignore: cast_nullable_to_non_nullable
as String?,types: null == types ? _self._types : types // ignore: cast_nullable_to_non_nullable
as Set<PropertyType>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StayKind,checkIn: freezed == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime?,checkOut: freezed == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
