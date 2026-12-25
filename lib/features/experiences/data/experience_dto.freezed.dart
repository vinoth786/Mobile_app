// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'experience_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExperienceDto {

 String get id; String get title; String get city; String? get imageUrl; int? get imageWidth; int? get imageHeight; Money? get priceFrom; double? get rating; int? get durationMinutes;
/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExperienceDtoCopyWith<ExperienceDto> get copyWith => _$ExperienceDtoCopyWithImpl<ExperienceDto>(this as ExperienceDto, _$identity);

  /// Serializes this ExperienceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExperienceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExperienceDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.imageWidth, _this.imageWidth) || other.imageWidth == _this.imageWidth)&&(identical(other.imageHeight, _this.imageHeight) || other.imageHeight == _this.imageHeight)&&(identical(other.priceFrom, _this.priceFrom) || other.priceFrom == _this.priceFrom)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.durationMinutes, _this.durationMinutes) || other.durationMinutes == _this.durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExperienceDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.city,_this.imageUrl,_this.imageWidth,_this.imageHeight,_this.priceFrom,_this.rating,_this.durationMinutes);
}

@override
String toString() {
  final _this = this as ExperienceDto;
  return 'ExperienceDto(id: ${_this.id}, title: ${_this.title}, city: ${_this.city}, imageUrl: ${_this.imageUrl}, imageWidth: ${_this.imageWidth}, imageHeight: ${_this.imageHeight}, priceFrom: ${_this.priceFrom}, rating: ${_this.rating}, durationMinutes: ${_this.durationMinutes})';
}


}

/// @nodoc
abstract mixin class $ExperienceDtoCopyWith<$Res>  {
  factory $ExperienceDtoCopyWith(ExperienceDto value, $Res Function(ExperienceDto) _then) = _$ExperienceDtoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String city, String? imageUrl, int? imageWidth, int? imageHeight, Money? priceFrom, double? rating, int? durationMinutes
});


$MoneyCopyWith<$Res>? get priceFrom;

}
/// @nodoc
class _$ExperienceDtoCopyWithImpl<$Res>
    implements $ExperienceDtoCopyWith<$Res> {
  _$ExperienceDtoCopyWithImpl(this._self, this._then);

  final ExperienceDto _self;
  final $Res Function(ExperienceDto) _then;

/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? city = null,Object? imageUrl = freezed,Object? imageWidth = freezed,Object? imageHeight = freezed,Object? priceFrom = freezed,Object? rating = freezed,Object? durationMinutes = freezed,}) {
  return _then(ExperienceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageWidth: freezed == imageWidth ? _self.imageWidth : imageWidth // ignore: cast_nullable_to_non_nullable
as int?,imageHeight: freezed == imageHeight ? _self.imageHeight : imageHeight // ignore: cast_nullable_to_non_nullable
as int?,priceFrom: freezed == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get priceFrom {
    if (_self.priceFrom == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.priceFrom!, (value) {
    return _then(_self.copyWith(priceFrom: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExperienceDto].
extension ExperienceDtoPatterns on ExperienceDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExperienceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExperienceDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExperienceDto value)  $default,){
final _that = this;
switch (_that) {
case _ExperienceDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExperienceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ExperienceDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String city,  String? imageUrl,  int? imageWidth,  int? imageHeight,  Money? priceFrom,  double? rating,  int? durationMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExperienceDto() when $default != null:
return $default(_that.id,_that.title,_that.city,_that.imageUrl,_that.imageWidth,_that.imageHeight,_that.priceFrom,_that.rating,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String city,  String? imageUrl,  int? imageWidth,  int? imageHeight,  Money? priceFrom,  double? rating,  int? durationMinutes)  $default,) {final _that = this;
switch (_that) {
case _ExperienceDto():
return $default(_that.id,_that.title,_that.city,_that.imageUrl,_that.imageWidth,_that.imageHeight,_that.priceFrom,_that.rating,_that.durationMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String city,  String? imageUrl,  int? imageWidth,  int? imageHeight,  Money? priceFrom,  double? rating,  int? durationMinutes)?  $default,) {final _that = this;
switch (_that) {
case _ExperienceDto() when $default != null:
return $default(_that.id,_that.title,_that.city,_that.imageUrl,_that.imageWidth,_that.imageHeight,_that.priceFrom,_that.rating,_that.durationMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExperienceDto extends ExperienceDto {
  const _ExperienceDto({required this.id, required this.title, required this.city, this.imageUrl, this.imageWidth, this.imageHeight, this.priceFrom, this.rating, this.durationMinutes}): super._();
  factory _ExperienceDto.fromJson(Map<String, dynamic> json) => _$ExperienceDtoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String city;
@override final  String? imageUrl;
@override final  int? imageWidth;
@override final  int? imageHeight;
@override final  Money? priceFrom;
@override final  double? rating;
@override final  int? durationMinutes;

/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExperienceDtoCopyWith<_ExperienceDto> get copyWith => __$ExperienceDtoCopyWithImpl<_ExperienceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExperienceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExperienceDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.city, city) || other.city == city)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.imageWidth, imageWidth) || other.imageWidth == imageWidth)&&(identical(other.imageHeight, imageHeight) || other.imageHeight == imageHeight)&&(identical(other.priceFrom, priceFrom) || other.priceFrom == priceFrom)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.durationMinutes, durationMinutes) || other.durationMinutes == durationMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,city,imageUrl,imageWidth,imageHeight,priceFrom,rating,durationMinutes);
}

@override
String toString() {
    return 'ExperienceDto(id: $id, title: $title, city: $city, imageUrl: $imageUrl, imageWidth: $imageWidth, imageHeight: $imageHeight, priceFrom: $priceFrom, rating: $rating, durationMinutes: $durationMinutes)';
}


}

/// @nodoc
abstract mixin class _$ExperienceDtoCopyWith<$Res> implements $ExperienceDtoCopyWith<$Res> {
  factory _$ExperienceDtoCopyWith(_ExperienceDto value, $Res Function(_ExperienceDto) _then) = __$ExperienceDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String city, String? imageUrl, int? imageWidth, int? imageHeight, Money? priceFrom, double? rating, int? durationMinutes
});


@override $MoneyCopyWith<$Res>? get priceFrom;

}
/// @nodoc
class __$ExperienceDtoCopyWithImpl<$Res>
    implements _$ExperienceDtoCopyWith<$Res> {
  __$ExperienceDtoCopyWithImpl(this._self, this._then);

  final _ExperienceDto _self;
  final $Res Function(_ExperienceDto) _then;

/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? city = null,Object? imageUrl = freezed,Object? imageWidth = freezed,Object? imageHeight = freezed,Object? priceFrom = freezed,Object? rating = freezed,Object? durationMinutes = freezed,}) {
  return _then(_ExperienceDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,imageWidth: freezed == imageWidth ? _self.imageWidth : imageWidth // ignore: cast_nullable_to_non_nullable
as int?,imageHeight: freezed == imageHeight ? _self.imageHeight : imageHeight // ignore: cast_nullable_to_non_nullable
as int?,priceFrom: freezed == priceFrom ? _self.priceFrom : priceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,durationMinutes: freezed == durationMinutes ? _self.durationMinutes : durationMinutes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ExperienceDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get priceFrom {
    if (_self.priceFrom == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.priceFrom!, (value) {
    return _then(_self.copyWith(priceFrom: value));
  });
}
}

// dart format on
