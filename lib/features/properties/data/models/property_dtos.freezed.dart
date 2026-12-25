// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PropertySummaryDto {

 String get id; String get name; String get type; String get city; String get country; String? get thumbnailUrl; Money? get pricePerNight; Money? get hourlyPriceFrom; double? get rating; int get reviewCount; double? get latitude; double? get longitude;
/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertySummaryDtoCopyWith<PropertySummaryDto> get copyWith => _$PropertySummaryDtoCopyWithImpl<PropertySummaryDto>(this as PropertySummaryDto, _$identity);

  /// Serializes this PropertySummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PropertySummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertySummaryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.pricePerNight, _this.pricePerNight) || other.pricePerNight == _this.pricePerNight)&&(identical(other.hourlyPriceFrom, _this.hourlyPriceFrom) || other.hourlyPriceFrom == _this.hourlyPriceFrom)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.reviewCount, _this.reviewCount) || other.reviewCount == _this.reviewCount)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PropertySummaryDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.city,_this.country,_this.thumbnailUrl,_this.pricePerNight,_this.hourlyPriceFrom,_this.rating,_this.reviewCount,_this.latitude,_this.longitude);
}

@override
String toString() {
  final _this = this as PropertySummaryDto;
  return 'PropertySummaryDto(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, city: ${_this.city}, country: ${_this.country}, thumbnailUrl: ${_this.thumbnailUrl}, pricePerNight: ${_this.pricePerNight}, hourlyPriceFrom: ${_this.hourlyPriceFrom}, rating: ${_this.rating}, reviewCount: ${_this.reviewCount}, latitude: ${_this.latitude}, longitude: ${_this.longitude})';
}


}

/// @nodoc
abstract mixin class $PropertySummaryDtoCopyWith<$Res>  {
  factory $PropertySummaryDtoCopyWith(PropertySummaryDto value, $Res Function(PropertySummaryDto) _then) = _$PropertySummaryDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, String city, String country, String? thumbnailUrl, Money? pricePerNight, Money? hourlyPriceFrom, double? rating, int reviewCount, double? latitude, double? longitude
});


$MoneyCopyWith<$Res>? get pricePerNight;$MoneyCopyWith<$Res>? get hourlyPriceFrom;

}
/// @nodoc
class _$PropertySummaryDtoCopyWithImpl<$Res>
    implements $PropertySummaryDtoCopyWith<$Res> {
  _$PropertySummaryDtoCopyWithImpl(this._self, this._then);

  final PropertySummaryDto _self;
  final $Res Function(PropertySummaryDto) _then;

/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? city = null,Object? country = null,Object? thumbnailUrl = freezed,Object? pricePerNight = freezed,Object? hourlyPriceFrom = freezed,Object? rating = freezed,Object? reviewCount = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(PropertySummaryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerNight: freezed == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money?,hourlyPriceFrom: freezed == hourlyPriceFrom ? _self.hourlyPriceFrom : hourlyPriceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get pricePerNight {
    if (_self.pricePerNight == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.pricePerNight!, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get hourlyPriceFrom {
    if (_self.hourlyPriceFrom == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.hourlyPriceFrom!, (value) {
    return _then(_self.copyWith(hourlyPriceFrom: value));
  });
}
}


/// Adds pattern-matching-related methods to [PropertySummaryDto].
extension PropertySummaryDtoPatterns on PropertySummaryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertySummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertySummaryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertySummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _PropertySummaryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertySummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _PropertySummaryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  double? latitude,  double? longitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertySummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  double? latitude,  double? longitude)  $default,) {final _that = this;
switch (_that) {
case _PropertySummaryDto():
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.latitude,_that.longitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  double? latitude,  double? longitude)?  $default,) {final _that = this;
switch (_that) {
case _PropertySummaryDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.latitude,_that.longitude);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertySummaryDto extends PropertySummaryDto {
  const _PropertySummaryDto({required this.id, required this.name, required this.type, required this.city, required this.country, this.thumbnailUrl, this.pricePerNight, this.hourlyPriceFrom, this.rating, this.reviewCount = 0, this.latitude, this.longitude}): super._();
  factory _PropertySummaryDto.fromJson(Map<String, dynamic> json) => _$PropertySummaryDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String type;
@override final  String city;
@override final  String country;
@override final  String? thumbnailUrl;
@override final  Money? pricePerNight;
@override final  Money? hourlyPriceFrom;
@override final  double? rating;
@override@JsonKey() final  int reviewCount;
@override final  double? latitude;
@override final  double? longitude;

/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertySummaryDtoCopyWith<_PropertySummaryDto> get copyWith => __$PropertySummaryDtoCopyWithImpl<_PropertySummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertySummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertySummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.pricePerNight, pricePerNight) || other.pricePerNight == pricePerNight)&&(identical(other.hourlyPriceFrom, hourlyPriceFrom) || other.hourlyPriceFrom == hourlyPriceFrom)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,city,country,thumbnailUrl,pricePerNight,hourlyPriceFrom,rating,reviewCount,latitude,longitude);
}

@override
String toString() {
    return 'PropertySummaryDto(id: $id, name: $name, type: $type, city: $city, country: $country, thumbnailUrl: $thumbnailUrl, pricePerNight: $pricePerNight, hourlyPriceFrom: $hourlyPriceFrom, rating: $rating, reviewCount: $reviewCount, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class _$PropertySummaryDtoCopyWith<$Res> implements $PropertySummaryDtoCopyWith<$Res> {
  factory _$PropertySummaryDtoCopyWith(_PropertySummaryDto value, $Res Function(_PropertySummaryDto) _then) = __$PropertySummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, String city, String country, String? thumbnailUrl, Money? pricePerNight, Money? hourlyPriceFrom, double? rating, int reviewCount, double? latitude, double? longitude
});


@override $MoneyCopyWith<$Res>? get pricePerNight;@override $MoneyCopyWith<$Res>? get hourlyPriceFrom;

}
/// @nodoc
class __$PropertySummaryDtoCopyWithImpl<$Res>
    implements _$PropertySummaryDtoCopyWith<$Res> {
  __$PropertySummaryDtoCopyWithImpl(this._self, this._then);

  final _PropertySummaryDto _self;
  final $Res Function(_PropertySummaryDto) _then;

/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? city = null,Object? country = null,Object? thumbnailUrl = freezed,Object? pricePerNight = freezed,Object? hourlyPriceFrom = freezed,Object? rating = freezed,Object? reviewCount = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(_PropertySummaryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerNight: freezed == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money?,hourlyPriceFrom: freezed == hourlyPriceFrom ? _self.hourlyPriceFrom : hourlyPriceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get pricePerNight {
    if (_self.pricePerNight == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.pricePerNight!, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}/// Create a copy of PropertySummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res>? get hourlyPriceFrom {
    if (_self.hourlyPriceFrom == null) {
    return null;
  }

  return $MoneyCopyWith<$Res>(_self.hourlyPriceFrom!, (value) {
    return _then(_self.copyWith(hourlyPriceFrom: value));
  });
}
}


/// @nodoc
mixin _$PropertyDetailsDto {

 PropertySummaryDto get summary; String get timezone; String get description; List<String> get photoUrls; List<String> get amenities; String? get address; String? get hostName; String? get videoUrl;
/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyDetailsDtoCopyWith<PropertyDetailsDto> get copyWith => _$PropertyDetailsDtoCopyWithImpl<PropertyDetailsDto>(this as PropertyDetailsDto, _$identity);

  /// Serializes this PropertyDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PropertyDetailsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyDetailsDto&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.photoUrls, _this.photoUrls)&&const DeepCollectionEquality().equals(other.amenities, _this.amenities)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.hostName, _this.hostName) || other.hostName == _this.hostName)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PropertyDetailsDto;
  return Object.hash(runtimeType,_this.summary,_this.timezone,_this.description,const DeepCollectionEquality().hash(_this.photoUrls),const DeepCollectionEquality().hash(_this.amenities),_this.address,_this.hostName,_this.videoUrl);
}

@override
String toString() {
  final _this = this as PropertyDetailsDto;
  return 'PropertyDetailsDto(summary: ${_this.summary}, timezone: ${_this.timezone}, description: ${_this.description}, photoUrls: ${_this.photoUrls}, amenities: ${_this.amenities}, address: ${_this.address}, hostName: ${_this.hostName}, videoUrl: ${_this.videoUrl})';
}


}

/// @nodoc
abstract mixin class $PropertyDetailsDtoCopyWith<$Res>  {
  factory $PropertyDetailsDtoCopyWith(PropertyDetailsDto value, $Res Function(PropertyDetailsDto) _then) = _$PropertyDetailsDtoCopyWithImpl;
@useResult
$Res call({
 PropertySummaryDto summary, String timezone, String description, List<String> photoUrls, List<String> amenities, String? address, String? hostName, String? videoUrl
});


$PropertySummaryDtoCopyWith<$Res> get summary;

}
/// @nodoc
class _$PropertyDetailsDtoCopyWithImpl<$Res>
    implements $PropertyDetailsDtoCopyWith<$Res> {
  _$PropertyDetailsDtoCopyWithImpl(this._self, this._then);

  final PropertyDetailsDto _self;
  final $Res Function(PropertyDetailsDto) _then;

/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? timezone = null,Object? description = null,Object? photoUrls = null,Object? amenities = null,Object? address = freezed,Object? hostName = freezed,Object? videoUrl = freezed,}) {
  return _then(PropertyDetailsDto(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PropertySummaryDto,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,hostName: freezed == hostName ? _self.hostName : hostName // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertySummaryDtoCopyWith<$Res> get summary {
  
  return $PropertySummaryDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [PropertyDetailsDto].
extension PropertyDetailsDtoPatterns on PropertyDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _PropertyDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PropertySummaryDto summary,  String timezone,  String description,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyDetailsDto() when $default != null:
return $default(_that.summary,_that.timezone,_that.description,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PropertySummaryDto summary,  String timezone,  String description,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)  $default,) {final _that = this;
switch (_that) {
case _PropertyDetailsDto():
return $default(_that.summary,_that.timezone,_that.description,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PropertySummaryDto summary,  String timezone,  String description,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)?  $default,) {final _that = this;
switch (_that) {
case _PropertyDetailsDto() when $default != null:
return $default(_that.summary,_that.timezone,_that.description,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PropertyDetailsDto extends PropertyDetailsDto {
  const _PropertyDetailsDto({required this.summary, required this.timezone, this.description = '',  List<String> photoUrls = const <String>[],  List<String> amenities = const <String>[], this.address, this.hostName, this.videoUrl}): _photoUrls = photoUrls,_amenities = amenities,super._();
  factory _PropertyDetailsDto.fromJson(Map<String, dynamic> json) => _$PropertyDetailsDtoFromJson(json);

@override final  PropertySummaryDto summary;
@override final  String timezone;
@override@JsonKey() final  String description;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}

 final  List<String> _amenities;
@override@JsonKey() List<String> get amenities {
  if (_amenities is EqualUnmodifiableListView) return _amenities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_amenities);
}

@override final  String? address;
@override final  String? hostName;
@override final  String? videoUrl;

/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyDetailsDtoCopyWith<_PropertyDetailsDto> get copyWith => __$PropertyDetailsDtoCopyWithImpl<_PropertyDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyDetailsDto&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.photoUrls, _photoUrls)&&const DeepCollectionEquality().equals(other.amenities, _amenities)&&(identical(other.address, address) || other.address == address)&&(identical(other.hostName, hostName) || other.hostName == hostName)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,summary,timezone,description,const DeepCollectionEquality().hash(_photoUrls),const DeepCollectionEquality().hash(_amenities),address,hostName,videoUrl);
}

@override
String toString() {
    return 'PropertyDetailsDto(summary: $summary, timezone: $timezone, description: $description, photoUrls: $photoUrls, amenities: $amenities, address: $address, hostName: $hostName, videoUrl: $videoUrl)';
}


}

/// @nodoc
abstract mixin class _$PropertyDetailsDtoCopyWith<$Res> implements $PropertyDetailsDtoCopyWith<$Res> {
  factory _$PropertyDetailsDtoCopyWith(_PropertyDetailsDto value, $Res Function(_PropertyDetailsDto) _then) = __$PropertyDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 PropertySummaryDto summary, String timezone, String description, List<String> photoUrls, List<String> amenities, String? address, String? hostName, String? videoUrl
});


@override $PropertySummaryDtoCopyWith<$Res> get summary;

}
/// @nodoc
class __$PropertyDetailsDtoCopyWithImpl<$Res>
    implements _$PropertyDetailsDtoCopyWith<$Res> {
  __$PropertyDetailsDtoCopyWithImpl(this._self, this._then);

  final _PropertyDetailsDto _self;
  final $Res Function(_PropertyDetailsDto) _then;

/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? timezone = null,Object? description = null,Object? photoUrls = null,Object? amenities = null,Object? address = freezed,Object? hostName = freezed,Object? videoUrl = freezed,}) {
  return _then(_PropertyDetailsDto(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PropertySummaryDto,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,hostName: freezed == hostName ? _self.hostName : hostName // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PropertyDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertySummaryDtoCopyWith<$Res> get summary {
  
  return $PropertySummaryDtoCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// @nodoc
mixin _$DirectionsDto {

 String get encodedPolyline;
/// Create a copy of DirectionsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DirectionsDtoCopyWith<DirectionsDto> get copyWith => _$DirectionsDtoCopyWithImpl<DirectionsDto>(this as DirectionsDto, _$identity);

  /// Serializes this DirectionsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DirectionsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DirectionsDto&&(identical(other.encodedPolyline, _this.encodedPolyline) || other.encodedPolyline == _this.encodedPolyline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DirectionsDto;
  return Object.hash(runtimeType,_this.encodedPolyline);
}

@override
String toString() {
  final _this = this as DirectionsDto;
  return 'DirectionsDto(encodedPolyline: ${_this.encodedPolyline})';
}


}

/// @nodoc
abstract mixin class $DirectionsDtoCopyWith<$Res>  {
  factory $DirectionsDtoCopyWith(DirectionsDto value, $Res Function(DirectionsDto) _then) = _$DirectionsDtoCopyWithImpl;
@useResult
$Res call({
 String encodedPolyline
});




}
/// @nodoc
class _$DirectionsDtoCopyWithImpl<$Res>
    implements $DirectionsDtoCopyWith<$Res> {
  _$DirectionsDtoCopyWithImpl(this._self, this._then);

  final DirectionsDto _self;
  final $Res Function(DirectionsDto) _then;

/// Create a copy of DirectionsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? encodedPolyline = null,}) {
  return _then(DirectionsDto(
encodedPolyline: null == encodedPolyline ? _self.encodedPolyline : encodedPolyline // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DirectionsDto].
extension DirectionsDtoPatterns on DirectionsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DirectionsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DirectionsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DirectionsDto value)  $default,){
final _that = this;
switch (_that) {
case _DirectionsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DirectionsDto value)?  $default,){
final _that = this;
switch (_that) {
case _DirectionsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String encodedPolyline)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DirectionsDto() when $default != null:
return $default(_that.encodedPolyline);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String encodedPolyline)  $default,) {final _that = this;
switch (_that) {
case _DirectionsDto():
return $default(_that.encodedPolyline);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String encodedPolyline)?  $default,) {final _that = this;
switch (_that) {
case _DirectionsDto() when $default != null:
return $default(_that.encodedPolyline);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DirectionsDto implements DirectionsDto {
  const _DirectionsDto({required this.encodedPolyline});
  factory _DirectionsDto.fromJson(Map<String, dynamic> json) => _$DirectionsDtoFromJson(json);

@override final  String encodedPolyline;

/// Create a copy of DirectionsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DirectionsDtoCopyWith<_DirectionsDto> get copyWith => __$DirectionsDtoCopyWithImpl<_DirectionsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DirectionsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DirectionsDto&&(identical(other.encodedPolyline, encodedPolyline) || other.encodedPolyline == encodedPolyline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,encodedPolyline);
}

@override
String toString() {
    return 'DirectionsDto(encodedPolyline: $encodedPolyline)';
}


}

/// @nodoc
abstract mixin class _$DirectionsDtoCopyWith<$Res> implements $DirectionsDtoCopyWith<$Res> {
  factory _$DirectionsDtoCopyWith(_DirectionsDto value, $Res Function(_DirectionsDto) _then) = __$DirectionsDtoCopyWithImpl;
@override @useResult
$Res call({
 String encodedPolyline
});




}
/// @nodoc
class __$DirectionsDtoCopyWithImpl<$Res>
    implements _$DirectionsDtoCopyWith<$Res> {
  __$DirectionsDtoCopyWithImpl(this._self, this._then);

  final _DirectionsDto _self;
  final $Res Function(_DirectionsDto) _then;

/// Create a copy of DirectionsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? encodedPolyline = null,}) {
  return _then(_DirectionsDto(
encodedPolyline: null == encodedPolyline ? _self.encodedPolyline : encodedPolyline // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
