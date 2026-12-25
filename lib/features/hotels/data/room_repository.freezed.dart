// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'room_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RoomDto {

 String get id; String get name; int get maxGuests; int get available; Money get pricePerNight; String? get thumbnailUrl;
/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomDtoCopyWith<RoomDto> get copyWith => _$RoomDtoCopyWithImpl<RoomDto>(this as RoomDto, _$identity);

  /// Serializes this RoomDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoomDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.maxGuests, _this.maxGuests) || other.maxGuests == _this.maxGuests)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.pricePerNight, _this.pricePerNight) || other.pricePerNight == _this.pricePerNight)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoomDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.maxGuests,_this.available,_this.pricePerNight,_this.thumbnailUrl);
}

@override
String toString() {
  final _this = this as RoomDto;
  return 'RoomDto(id: ${_this.id}, name: ${_this.name}, maxGuests: ${_this.maxGuests}, available: ${_this.available}, pricePerNight: ${_this.pricePerNight}, thumbnailUrl: ${_this.thumbnailUrl})';
}


}

/// @nodoc
abstract mixin class $RoomDtoCopyWith<$Res>  {
  factory $RoomDtoCopyWith(RoomDto value, $Res Function(RoomDto) _then) = _$RoomDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int maxGuests, int available, Money pricePerNight, String? thumbnailUrl
});


$MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class _$RoomDtoCopyWithImpl<$Res>
    implements $RoomDtoCopyWith<$Res> {
  _$RoomDtoCopyWithImpl(this._self, this._then);

  final RoomDto _self;
  final $Res Function(RoomDto) _then;

/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? available = null,Object? pricePerNight = null,Object? thumbnailUrl = freezed,}) {
  return _then(RoomDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pricePerNight {
  
  return $MoneyCopyWith<$Res>(_self.pricePerNight, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}
}


/// Adds pattern-matching-related methods to [RoomDto].
extension RoomDtoPatterns on RoomDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomDto value)  $default,){
final _that = this;
switch (_that) {
case _RoomDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomDto value)?  $default,){
final _that = this;
switch (_that) {
case _RoomDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int maxGuests,  int available,  Money pricePerNight,  String? thumbnailUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomDto() when $default != null:
return $default(_that.id,_that.name,_that.maxGuests,_that.available,_that.pricePerNight,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int maxGuests,  int available,  Money pricePerNight,  String? thumbnailUrl)  $default,) {final _that = this;
switch (_that) {
case _RoomDto():
return $default(_that.id,_that.name,_that.maxGuests,_that.available,_that.pricePerNight,_that.thumbnailUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int maxGuests,  int available,  Money pricePerNight,  String? thumbnailUrl)?  $default,) {final _that = this;
switch (_that) {
case _RoomDto() when $default != null:
return $default(_that.id,_that.name,_that.maxGuests,_that.available,_that.pricePerNight,_that.thumbnailUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomDto extends RoomDto {
  const _RoomDto({required this.id, required this.name, required this.maxGuests, required this.available, required this.pricePerNight, this.thumbnailUrl}): super._();
  factory _RoomDto.fromJson(Map<String, dynamic> json) => _$RoomDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int maxGuests;
@override final  int available;
@override final  Money pricePerNight;
@override final  String? thumbnailUrl;

/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomDtoCopyWith<_RoomDto> get copyWith => __$RoomDtoCopyWithImpl<_RoomDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&(identical(other.available, available) || other.available == available)&&(identical(other.pricePerNight, pricePerNight) || other.pricePerNight == pricePerNight)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,maxGuests,available,pricePerNight,thumbnailUrl);
}

@override
String toString() {
    return 'RoomDto(id: $id, name: $name, maxGuests: $maxGuests, available: $available, pricePerNight: $pricePerNight, thumbnailUrl: $thumbnailUrl)';
}


}

/// @nodoc
abstract mixin class _$RoomDtoCopyWith<$Res> implements $RoomDtoCopyWith<$Res> {
  factory _$RoomDtoCopyWith(_RoomDto value, $Res Function(_RoomDto) _then) = __$RoomDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int maxGuests, int available, Money pricePerNight, String? thumbnailUrl
});


@override $MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class __$RoomDtoCopyWithImpl<$Res>
    implements _$RoomDtoCopyWith<$Res> {
  __$RoomDtoCopyWithImpl(this._self, this._then);

  final _RoomDto _self;
  final $Res Function(_RoomDto) _then;

/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? available = null,Object? pricePerNight = null,Object? thumbnailUrl = freezed,}) {
  return _then(_RoomDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RoomDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pricePerNight {
  
  return $MoneyCopyWith<$Res>(_self.pricePerNight, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}
}

// dart format on
