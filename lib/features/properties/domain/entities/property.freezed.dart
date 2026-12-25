// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'property.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PropertySummary {

 String get id; String get name; PropertyType get type; String get city; String get country;/// Card-sized image. The full-resolution photos are only in the details.
 String? get thumbnailUrl; Money? get pricePerNight;/// Lowest price of an hourly slot; `null` when not offered.
 Money? get hourlyPriceFrom; double? get rating; int get reviewCount; GeoPoint? get location;
/// Create a copy of PropertySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertySummaryCopyWith<PropertySummary> get copyWith => _$PropertySummaryCopyWithImpl<PropertySummary>(this as PropertySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PropertySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertySummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.pricePerNight, _this.pricePerNight) || other.pricePerNight == _this.pricePerNight)&&(identical(other.hourlyPriceFrom, _this.hourlyPriceFrom) || other.hourlyPriceFrom == _this.hourlyPriceFrom)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.reviewCount, _this.reviewCount) || other.reviewCount == _this.reviewCount)&&(identical(other.location, _this.location) || other.location == _this.location));
}


@override
int get hashCode {
  final _this = this as PropertySummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.city,_this.country,_this.thumbnailUrl,_this.pricePerNight,_this.hourlyPriceFrom,_this.rating,_this.reviewCount,_this.location);
}

@override
String toString() {
  final _this = this as PropertySummary;
  return 'PropertySummary(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, city: ${_this.city}, country: ${_this.country}, thumbnailUrl: ${_this.thumbnailUrl}, pricePerNight: ${_this.pricePerNight}, hourlyPriceFrom: ${_this.hourlyPriceFrom}, rating: ${_this.rating}, reviewCount: ${_this.reviewCount}, location: ${_this.location})';
}


}

/// @nodoc
abstract mixin class $PropertySummaryCopyWith<$Res>  {
  factory $PropertySummaryCopyWith(PropertySummary value, $Res Function(PropertySummary) _then) = _$PropertySummaryCopyWithImpl;
@useResult
$Res call({
 String id, String name, PropertyType type, String city, String country, String? thumbnailUrl, Money? pricePerNight, Money? hourlyPriceFrom, double? rating, int reviewCount, GeoPoint? location
});


$MoneyCopyWith<$Res>? get pricePerNight;$MoneyCopyWith<$Res>? get hourlyPriceFrom;

}
/// @nodoc
class _$PropertySummaryCopyWithImpl<$Res>
    implements $PropertySummaryCopyWith<$Res> {
  _$PropertySummaryCopyWithImpl(this._self, this._then);

  final PropertySummary _self;
  final $Res Function(PropertySummary) _then;

/// Create a copy of PropertySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? city = null,Object? country = null,Object? thumbnailUrl = freezed,Object? pricePerNight = freezed,Object? hourlyPriceFrom = freezed,Object? rating = freezed,Object? reviewCount = null,Object? location = freezed,}) {
  return _then(PropertySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerNight: freezed == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money?,hourlyPriceFrom: freezed == hourlyPriceFrom ? _self.hourlyPriceFrom : hourlyPriceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint?,
  ));
}
/// Create a copy of PropertySummary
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
}/// Create a copy of PropertySummary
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


/// Adds pattern-matching-related methods to [PropertySummary].
extension PropertySummaryPatterns on PropertySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertySummary value)  $default,){
final _that = this;
switch (_that) {
case _PropertySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertySummary value)?  $default,){
final _that = this;
switch (_that) {
case _PropertySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  PropertyType type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  GeoPoint? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertySummary() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.location);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  PropertyType type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  GeoPoint? location)  $default,) {final _that = this;
switch (_that) {
case _PropertySummary():
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.location);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  PropertyType type,  String city,  String country,  String? thumbnailUrl,  Money? pricePerNight,  Money? hourlyPriceFrom,  double? rating,  int reviewCount,  GeoPoint? location)?  $default,) {final _that = this;
switch (_that) {
case _PropertySummary() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.city,_that.country,_that.thumbnailUrl,_that.pricePerNight,_that.hourlyPriceFrom,_that.rating,_that.reviewCount,_that.location);case _:
  return null;

}
}

}

/// @nodoc


class _PropertySummary implements PropertySummary {
  const _PropertySummary({required this.id, required this.name, required this.type, required this.city, required this.country, this.thumbnailUrl, this.pricePerNight, this.hourlyPriceFrom, this.rating, this.reviewCount = 0, this.location});
  

@override final  String id;
@override final  String name;
@override final  PropertyType type;
@override final  String city;
@override final  String country;
/// Card-sized image. The full-resolution photos are only in the details.
@override final  String? thumbnailUrl;
@override final  Money? pricePerNight;
/// Lowest price of an hourly slot; `null` when not offered.
@override final  Money? hourlyPriceFrom;
@override final  double? rating;
@override@JsonKey() final  int reviewCount;
@override final  GeoPoint? location;

/// Create a copy of PropertySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertySummaryCopyWith<_PropertySummary> get copyWith => __$PropertySummaryCopyWithImpl<_PropertySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertySummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.pricePerNight, pricePerNight) || other.pricePerNight == pricePerNight)&&(identical(other.hourlyPriceFrom, hourlyPriceFrom) || other.hourlyPriceFrom == hourlyPriceFrom)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.reviewCount, reviewCount) || other.reviewCount == reviewCount)&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,city,country,thumbnailUrl,pricePerNight,hourlyPriceFrom,rating,reviewCount,location);
}

@override
String toString() {
    return 'PropertySummary(id: $id, name: $name, type: $type, city: $city, country: $country, thumbnailUrl: $thumbnailUrl, pricePerNight: $pricePerNight, hourlyPriceFrom: $hourlyPriceFrom, rating: $rating, reviewCount: $reviewCount, location: $location)';
}


}

/// @nodoc
abstract mixin class _$PropertySummaryCopyWith<$Res> implements $PropertySummaryCopyWith<$Res> {
  factory _$PropertySummaryCopyWith(_PropertySummary value, $Res Function(_PropertySummary) _then) = __$PropertySummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, PropertyType type, String city, String country, String? thumbnailUrl, Money? pricePerNight, Money? hourlyPriceFrom, double? rating, int reviewCount, GeoPoint? location
});


@override $MoneyCopyWith<$Res>? get pricePerNight;@override $MoneyCopyWith<$Res>? get hourlyPriceFrom;

}
/// @nodoc
class __$PropertySummaryCopyWithImpl<$Res>
    implements _$PropertySummaryCopyWith<$Res> {
  __$PropertySummaryCopyWithImpl(this._self, this._then);

  final _PropertySummary _self;
  final $Res Function(_PropertySummary) _then;

/// Create a copy of PropertySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? city = null,Object? country = null,Object? thumbnailUrl = freezed,Object? pricePerNight = freezed,Object? hourlyPriceFrom = freezed,Object? rating = freezed,Object? reviewCount = null,Object? location = freezed,}) {
  return _then(_PropertySummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,pricePerNight: freezed == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money?,hourlyPriceFrom: freezed == hourlyPriceFrom ? _self.hourlyPriceFrom : hourlyPriceFrom // ignore: cast_nullable_to_non_nullable
as Money?,rating: freezed == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double?,reviewCount: null == reviewCount ? _self.reviewCount : reviewCount // ignore: cast_nullable_to_non_nullable
as int,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as GeoPoint?,
  ));
}

/// Create a copy of PropertySummary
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
}/// Create a copy of PropertySummary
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
mixin _$PropertyDetails {

 PropertySummary get summary; String get description;/// IANA zone of the property. All stay times are shown in it.
 String get timezone; List<String> get photoUrls; List<String> get amenities; String? get address; String? get hostName; String? get videoUrl;
/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyDetailsCopyWith<PropertyDetails> get copyWith => _$PropertyDetailsCopyWithImpl<PropertyDetails>(this as PropertyDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PropertyDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyDetails&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&const DeepCollectionEquality().equals(other.photoUrls, _this.photoUrls)&&const DeepCollectionEquality().equals(other.amenities, _this.amenities)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.hostName, _this.hostName) || other.hostName == _this.hostName)&&(identical(other.videoUrl, _this.videoUrl) || other.videoUrl == _this.videoUrl));
}


@override
int get hashCode {
  final _this = this as PropertyDetails;
  return Object.hash(runtimeType,_this.summary,_this.description,_this.timezone,const DeepCollectionEquality().hash(_this.photoUrls),const DeepCollectionEquality().hash(_this.amenities),_this.address,_this.hostName,_this.videoUrl);
}

@override
String toString() {
  final _this = this as PropertyDetails;
  return 'PropertyDetails(summary: ${_this.summary}, description: ${_this.description}, timezone: ${_this.timezone}, photoUrls: ${_this.photoUrls}, amenities: ${_this.amenities}, address: ${_this.address}, hostName: ${_this.hostName}, videoUrl: ${_this.videoUrl})';
}


}

/// @nodoc
abstract mixin class $PropertyDetailsCopyWith<$Res>  {
  factory $PropertyDetailsCopyWith(PropertyDetails value, $Res Function(PropertyDetails) _then) = _$PropertyDetailsCopyWithImpl;
@useResult
$Res call({
 PropertySummary summary, String description, String timezone, List<String> photoUrls, List<String> amenities, String? address, String? hostName, String? videoUrl
});


$PropertySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$PropertyDetailsCopyWithImpl<$Res>
    implements $PropertyDetailsCopyWith<$Res> {
  _$PropertyDetailsCopyWithImpl(this._self, this._then);

  final PropertyDetails _self;
  final $Res Function(PropertyDetails) _then;

/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? description = null,Object? timezone = null,Object? photoUrls = null,Object? amenities = null,Object? address = freezed,Object? hostName = freezed,Object? videoUrl = freezed,}) {
  return _then(PropertyDetails(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PropertySummary,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self.amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,hostName: freezed == hostName ? _self.hostName : hostName // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertySummaryCopyWith<$Res> get summary {
  
  return $PropertySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [PropertyDetails].
extension PropertyDetailsPatterns on PropertyDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyDetails value)  $default,){
final _that = this;
switch (_that) {
case _PropertyDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyDetails value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PropertySummary summary,  String description,  String timezone,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyDetails() when $default != null:
return $default(_that.summary,_that.description,_that.timezone,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PropertySummary summary,  String description,  String timezone,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)  $default,) {final _that = this;
switch (_that) {
case _PropertyDetails():
return $default(_that.summary,_that.description,_that.timezone,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PropertySummary summary,  String description,  String timezone,  List<String> photoUrls,  List<String> amenities,  String? address,  String? hostName,  String? videoUrl)?  $default,) {final _that = this;
switch (_that) {
case _PropertyDetails() when $default != null:
return $default(_that.summary,_that.description,_that.timezone,_that.photoUrls,_that.amenities,_that.address,_that.hostName,_that.videoUrl);case _:
  return null;

}
}

}

/// @nodoc


class _PropertyDetails extends PropertyDetails {
  const _PropertyDetails({required this.summary, required this.description, required this.timezone,  List<String> photoUrls = const <String>[],  List<String> amenities = const <String>[], this.address, this.hostName, this.videoUrl}): _photoUrls = photoUrls,_amenities = amenities,super._();
  

@override final  PropertySummary summary;
@override final  String description;
/// IANA zone of the property. All stay times are shown in it.
@override final  String timezone;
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

/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyDetailsCopyWith<_PropertyDetails> get copyWith => __$PropertyDetailsCopyWithImpl<_PropertyDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyDetails&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.description, description) || other.description == description)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.photoUrls, _photoUrls)&&const DeepCollectionEquality().equals(other.amenities, _amenities)&&(identical(other.address, address) || other.address == address)&&(identical(other.hostName, hostName) || other.hostName == hostName)&&(identical(other.videoUrl, videoUrl) || other.videoUrl == videoUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,description,timezone,const DeepCollectionEquality().hash(_photoUrls),const DeepCollectionEquality().hash(_amenities),address,hostName,videoUrl);
}

@override
String toString() {
    return 'PropertyDetails(summary: $summary, description: $description, timezone: $timezone, photoUrls: $photoUrls, amenities: $amenities, address: $address, hostName: $hostName, videoUrl: $videoUrl)';
}


}

/// @nodoc
abstract mixin class _$PropertyDetailsCopyWith<$Res> implements $PropertyDetailsCopyWith<$Res> {
  factory _$PropertyDetailsCopyWith(_PropertyDetails value, $Res Function(_PropertyDetails) _then) = __$PropertyDetailsCopyWithImpl;
@override @useResult
$Res call({
 PropertySummary summary, String description, String timezone, List<String> photoUrls, List<String> amenities, String? address, String? hostName, String? videoUrl
});


@override $PropertySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class __$PropertyDetailsCopyWithImpl<$Res>
    implements _$PropertyDetailsCopyWith<$Res> {
  __$PropertyDetailsCopyWithImpl(this._self, this._then);

  final _PropertyDetails _self;
  final $Res Function(_PropertyDetails) _then;

/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? description = null,Object? timezone = null,Object? photoUrls = null,Object? amenities = null,Object? address = freezed,Object? hostName = freezed,Object? videoUrl = freezed,}) {
  return _then(_PropertyDetails(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as PropertySummary,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,amenities: null == amenities ? _self._amenities : amenities // ignore: cast_nullable_to_non_nullable
as List<String>,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,hostName: freezed == hostName ? _self.hostName : hostName // ignore: cast_nullable_to_non_nullable
as String?,videoUrl: freezed == videoUrl ? _self.videoUrl : videoUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PropertyDetails
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertySummaryCopyWith<$Res> get summary {
  
  return $PropertySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
