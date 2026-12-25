// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'destination_repository.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DestinationDto {

 String get id; String get name; String get country; String? get imageUrl; int? get stayCount;
/// Create a copy of DestinationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DestinationDtoCopyWith<DestinationDto> get copyWith => _$DestinationDtoCopyWithImpl<DestinationDto>(this as DestinationDto, _$identity);

  /// Serializes this DestinationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DestinationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DestinationDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.stayCount, _this.stayCount) || other.stayCount == _this.stayCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DestinationDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.country,_this.imageUrl,_this.stayCount);
}

@override
String toString() {
  final _this = this as DestinationDto;
  return 'DestinationDto(id: ${_this.id}, name: ${_this.name}, country: ${_this.country}, imageUrl: ${_this.imageUrl}, stayCount: ${_this.stayCount})';
}


}

/// @nodoc
abstract mixin class $DestinationDtoCopyWith<$Res>  {
  factory $DestinationDtoCopyWith(DestinationDto value, $Res Function(DestinationDto) _then) = _$DestinationDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String country, String? imageUrl, int? stayCount
});




}
/// @nodoc
class _$DestinationDtoCopyWithImpl<$Res>
    implements $DestinationDtoCopyWith<$Res> {
  _$DestinationDtoCopyWithImpl(this._self, this._then);

  final DestinationDto _self;
  final $Res Function(DestinationDto) _then;

/// Create a copy of DestinationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? country = null,Object? imageUrl = freezed,Object? stayCount = freezed,}) {
  return _then(DestinationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,stayCount: freezed == stayCount ? _self.stayCount : stayCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DestinationDto].
extension DestinationDtoPatterns on DestinationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DestinationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DestinationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DestinationDto value)  $default,){
final _that = this;
switch (_that) {
case _DestinationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DestinationDto value)?  $default,){
final _that = this;
switch (_that) {
case _DestinationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String country,  String? imageUrl,  int? stayCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DestinationDto() when $default != null:
return $default(_that.id,_that.name,_that.country,_that.imageUrl,_that.stayCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String country,  String? imageUrl,  int? stayCount)  $default,) {final _that = this;
switch (_that) {
case _DestinationDto():
return $default(_that.id,_that.name,_that.country,_that.imageUrl,_that.stayCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String country,  String? imageUrl,  int? stayCount)?  $default,) {final _that = this;
switch (_that) {
case _DestinationDto() when $default != null:
return $default(_that.id,_that.name,_that.country,_that.imageUrl,_that.stayCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DestinationDto extends DestinationDto {
  const _DestinationDto({required this.id, required this.name, required this.country, this.imageUrl, this.stayCount}): super._();
  factory _DestinationDto.fromJson(Map<String, dynamic> json) => _$DestinationDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String country;
@override final  String? imageUrl;
@override final  int? stayCount;

/// Create a copy of DestinationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DestinationDtoCopyWith<_DestinationDto> get copyWith => __$DestinationDtoCopyWithImpl<_DestinationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DestinationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DestinationDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.country, country) || other.country == country)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.stayCount, stayCount) || other.stayCount == stayCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,country,imageUrl,stayCount);
}

@override
String toString() {
    return 'DestinationDto(id: $id, name: $name, country: $country, imageUrl: $imageUrl, stayCount: $stayCount)';
}


}

/// @nodoc
abstract mixin class _$DestinationDtoCopyWith<$Res> implements $DestinationDtoCopyWith<$Res> {
  factory _$DestinationDtoCopyWith(_DestinationDto value, $Res Function(_DestinationDto) _then) = __$DestinationDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String country, String? imageUrl, int? stayCount
});




}
/// @nodoc
class __$DestinationDtoCopyWithImpl<$Res>
    implements _$DestinationDtoCopyWith<$Res> {
  __$DestinationDtoCopyWithImpl(this._self, this._then);

  final _DestinationDto _self;
  final $Res Function(_DestinationDto) _then;

/// Create a copy of DestinationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? country = null,Object? imageUrl = freezed,Object? stayCount = freezed,}) {
  return _then(_DestinationDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,stayCount: freezed == stayCount ? _self.stayCount : stayCount // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
