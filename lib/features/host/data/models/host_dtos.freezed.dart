// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'host_dtos.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HostDashboardDto {

 int get pendingRequests; int get upcomingStays; int get occupancyPercent; Money get monthEarnings;
/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostDashboardDtoCopyWith<HostDashboardDto> get copyWith => _$HostDashboardDtoCopyWithImpl<HostDashboardDto>(this as HostDashboardDto, _$identity);

  /// Serializes this HostDashboardDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostDashboardDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostDashboardDto&&(identical(other.pendingRequests, _this.pendingRequests) || other.pendingRequests == _this.pendingRequests)&&(identical(other.upcomingStays, _this.upcomingStays) || other.upcomingStays == _this.upcomingStays)&&(identical(other.occupancyPercent, _this.occupancyPercent) || other.occupancyPercent == _this.occupancyPercent)&&(identical(other.monthEarnings, _this.monthEarnings) || other.monthEarnings == _this.monthEarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostDashboardDto;
  return Object.hash(runtimeType,_this.pendingRequests,_this.upcomingStays,_this.occupancyPercent,_this.monthEarnings);
}

@override
String toString() {
  final _this = this as HostDashboardDto;
  return 'HostDashboardDto(pendingRequests: ${_this.pendingRequests}, upcomingStays: ${_this.upcomingStays}, occupancyPercent: ${_this.occupancyPercent}, monthEarnings: ${_this.monthEarnings})';
}


}

/// @nodoc
abstract mixin class $HostDashboardDtoCopyWith<$Res>  {
  factory $HostDashboardDtoCopyWith(HostDashboardDto value, $Res Function(HostDashboardDto) _then) = _$HostDashboardDtoCopyWithImpl;
@useResult
$Res call({
 int pendingRequests, int upcomingStays, int occupancyPercent, Money monthEarnings
});


$MoneyCopyWith<$Res> get monthEarnings;

}
/// @nodoc
class _$HostDashboardDtoCopyWithImpl<$Res>
    implements $HostDashboardDtoCopyWith<$Res> {
  _$HostDashboardDtoCopyWithImpl(this._self, this._then);

  final HostDashboardDto _self;
  final $Res Function(HostDashboardDto) _then;

/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingRequests = null,Object? upcomingStays = null,Object? occupancyPercent = null,Object? monthEarnings = null,}) {
  return _then(HostDashboardDto(
pendingRequests: null == pendingRequests ? _self.pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as int,upcomingStays: null == upcomingStays ? _self.upcomingStays : upcomingStays // ignore: cast_nullable_to_non_nullable
as int,occupancyPercent: null == occupancyPercent ? _self.occupancyPercent : occupancyPercent // ignore: cast_nullable_to_non_nullable
as int,monthEarnings: null == monthEarnings ? _self.monthEarnings : monthEarnings // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get monthEarnings {
  
  return $MoneyCopyWith<$Res>(_self.monthEarnings, (value) {
    return _then(_self.copyWith(monthEarnings: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostDashboardDto].
extension HostDashboardDtoPatterns on HostDashboardDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostDashboardDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostDashboardDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostDashboardDto value)  $default,){
final _that = this;
switch (_that) {
case _HostDashboardDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostDashboardDto value)?  $default,){
final _that = this;
switch (_that) {
case _HostDashboardDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int pendingRequests,  int upcomingStays,  int occupancyPercent,  Money monthEarnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostDashboardDto() when $default != null:
return $default(_that.pendingRequests,_that.upcomingStays,_that.occupancyPercent,_that.monthEarnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int pendingRequests,  int upcomingStays,  int occupancyPercent,  Money monthEarnings)  $default,) {final _that = this;
switch (_that) {
case _HostDashboardDto():
return $default(_that.pendingRequests,_that.upcomingStays,_that.occupancyPercent,_that.monthEarnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int pendingRequests,  int upcomingStays,  int occupancyPercent,  Money monthEarnings)?  $default,) {final _that = this;
switch (_that) {
case _HostDashboardDto() when $default != null:
return $default(_that.pendingRequests,_that.upcomingStays,_that.occupancyPercent,_that.monthEarnings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostDashboardDto extends HostDashboardDto {
  const _HostDashboardDto({required this.pendingRequests, required this.upcomingStays, required this.occupancyPercent, required this.monthEarnings}): super._();
  factory _HostDashboardDto.fromJson(Map<String, dynamic> json) => _$HostDashboardDtoFromJson(json);

@override final  int pendingRequests;
@override final  int upcomingStays;
@override final  int occupancyPercent;
@override final  Money monthEarnings;

/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostDashboardDtoCopyWith<_HostDashboardDto> get copyWith => __$HostDashboardDtoCopyWithImpl<_HostDashboardDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostDashboardDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostDashboardDto&&(identical(other.pendingRequests, pendingRequests) || other.pendingRequests == pendingRequests)&&(identical(other.upcomingStays, upcomingStays) || other.upcomingStays == upcomingStays)&&(identical(other.occupancyPercent, occupancyPercent) || other.occupancyPercent == occupancyPercent)&&(identical(other.monthEarnings, monthEarnings) || other.monthEarnings == monthEarnings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,pendingRequests,upcomingStays,occupancyPercent,monthEarnings);
}

@override
String toString() {
    return 'HostDashboardDto(pendingRequests: $pendingRequests, upcomingStays: $upcomingStays, occupancyPercent: $occupancyPercent, monthEarnings: $monthEarnings)';
}


}

/// @nodoc
abstract mixin class _$HostDashboardDtoCopyWith<$Res> implements $HostDashboardDtoCopyWith<$Res> {
  factory _$HostDashboardDtoCopyWith(_HostDashboardDto value, $Res Function(_HostDashboardDto) _then) = __$HostDashboardDtoCopyWithImpl;
@override @useResult
$Res call({
 int pendingRequests, int upcomingStays, int occupancyPercent, Money monthEarnings
});


@override $MoneyCopyWith<$Res> get monthEarnings;

}
/// @nodoc
class __$HostDashboardDtoCopyWithImpl<$Res>
    implements _$HostDashboardDtoCopyWith<$Res> {
  __$HostDashboardDtoCopyWithImpl(this._self, this._then);

  final _HostDashboardDto _self;
  final $Res Function(_HostDashboardDto) _then;

/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingRequests = null,Object? upcomingStays = null,Object? occupancyPercent = null,Object? monthEarnings = null,}) {
  return _then(_HostDashboardDto(
pendingRequests: null == pendingRequests ? _self.pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as int,upcomingStays: null == upcomingStays ? _self.upcomingStays : upcomingStays // ignore: cast_nullable_to_non_nullable
as int,occupancyPercent: null == occupancyPercent ? _self.occupancyPercent : occupancyPercent // ignore: cast_nullable_to_non_nullable
as int,monthEarnings: null == monthEarnings ? _self.monthEarnings : monthEarnings // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of HostDashboardDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get monthEarnings {
  
  return $MoneyCopyWith<$Res>(_self.monthEarnings, (value) {
    return _then(_self.copyWith(monthEarnings: value));
  });
}
}


/// @nodoc
mixin _$HostPropertyDto {

 String get id; String get name; String get type; String get address; String get city; String get country; String get status; String get description; List<String> get photoUrls;
/// Create a copy of HostPropertyDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostPropertyDtoCopyWith<HostPropertyDto> get copyWith => _$HostPropertyDtoCopyWithImpl<HostPropertyDto>(this as HostPropertyDto, _$identity);

  /// Serializes this HostPropertyDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostPropertyDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostPropertyDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.photoUrls, _this.photoUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostPropertyDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.address,_this.city,_this.country,_this.status,_this.description,const DeepCollectionEquality().hash(_this.photoUrls));
}

@override
String toString() {
  final _this = this as HostPropertyDto;
  return 'HostPropertyDto(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, address: ${_this.address}, city: ${_this.city}, country: ${_this.country}, status: ${_this.status}, description: ${_this.description}, photoUrls: ${_this.photoUrls})';
}


}

/// @nodoc
abstract mixin class $HostPropertyDtoCopyWith<$Res>  {
  factory $HostPropertyDtoCopyWith(HostPropertyDto value, $Res Function(HostPropertyDto) _then) = _$HostPropertyDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, String address, String city, String country, String status, String description, List<String> photoUrls
});




}
/// @nodoc
class _$HostPropertyDtoCopyWithImpl<$Res>
    implements $HostPropertyDtoCopyWith<$Res> {
  _$HostPropertyDtoCopyWithImpl(this._self, this._then);

  final HostPropertyDto _self;
  final $Res Function(HostPropertyDto) _then;

/// Create a copy of HostPropertyDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? address = null,Object? city = null,Object? country = null,Object? status = null,Object? description = null,Object? photoUrls = null,}) {
  return _then(HostPropertyDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [HostPropertyDto].
extension HostPropertyDtoPatterns on HostPropertyDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostPropertyDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostPropertyDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostPropertyDto value)  $default,){
final _that = this;
switch (_that) {
case _HostPropertyDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostPropertyDto value)?  $default,){
final _that = this;
switch (_that) {
case _HostPropertyDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String address,  String city,  String country,  String status,  String description,  List<String> photoUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostPropertyDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.address,_that.city,_that.country,_that.status,_that.description,_that.photoUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String type,  String address,  String city,  String country,  String status,  String description,  List<String> photoUrls)  $default,) {final _that = this;
switch (_that) {
case _HostPropertyDto():
return $default(_that.id,_that.name,_that.type,_that.address,_that.city,_that.country,_that.status,_that.description,_that.photoUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String type,  String address,  String city,  String country,  String status,  String description,  List<String> photoUrls)?  $default,) {final _that = this;
switch (_that) {
case _HostPropertyDto() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.address,_that.city,_that.country,_that.status,_that.description,_that.photoUrls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostPropertyDto extends HostPropertyDto {
  const _HostPropertyDto({required this.id, required this.name, required this.type, required this.address, required this.city, required this.country, required this.status, this.description = '',  List<String> photoUrls = const <String>[]}): _photoUrls = photoUrls,super._();
  factory _HostPropertyDto.fromJson(Map<String, dynamic> json) => _$HostPropertyDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String type;
@override final  String address;
@override final  String city;
@override final  String country;
@override final  String status;
@override@JsonKey() final  String description;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}


/// Create a copy of HostPropertyDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostPropertyDtoCopyWith<_HostPropertyDto> get copyWith => __$HostPropertyDtoCopyWithImpl<_HostPropertyDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostPropertyDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostPropertyDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.photoUrls, _photoUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,address,city,country,status,description,const DeepCollectionEquality().hash(_photoUrls));
}

@override
String toString() {
    return 'HostPropertyDto(id: $id, name: $name, type: $type, address: $address, city: $city, country: $country, status: $status, description: $description, photoUrls: $photoUrls)';
}


}

/// @nodoc
abstract mixin class _$HostPropertyDtoCopyWith<$Res> implements $HostPropertyDtoCopyWith<$Res> {
  factory _$HostPropertyDtoCopyWith(_HostPropertyDto value, $Res Function(_HostPropertyDto) _then) = __$HostPropertyDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, String address, String city, String country, String status, String description, List<String> photoUrls
});




}
/// @nodoc
class __$HostPropertyDtoCopyWithImpl<$Res>
    implements _$HostPropertyDtoCopyWith<$Res> {
  __$HostPropertyDtoCopyWithImpl(this._self, this._then);

  final _HostPropertyDto _self;
  final $Res Function(_HostPropertyDto) _then;

/// Create a copy of HostPropertyDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? address = null,Object? city = null,Object? country = null,Object? status = null,Object? description = null,Object? photoUrls = null,}) {
  return _then(_HostPropertyDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$HostRoomDto {

 String get id; String get name; int get maxGuests; int get units; Money get pricePerNight;
/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostRoomDtoCopyWith<HostRoomDto> get copyWith => _$HostRoomDtoCopyWithImpl<HostRoomDto>(this as HostRoomDto, _$identity);

  /// Serializes this HostRoomDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostRoomDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostRoomDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.maxGuests, _this.maxGuests) || other.maxGuests == _this.maxGuests)&&(identical(other.units, _this.units) || other.units == _this.units)&&(identical(other.pricePerNight, _this.pricePerNight) || other.pricePerNight == _this.pricePerNight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostRoomDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.maxGuests,_this.units,_this.pricePerNight);
}

@override
String toString() {
  final _this = this as HostRoomDto;
  return 'HostRoomDto(id: ${_this.id}, name: ${_this.name}, maxGuests: ${_this.maxGuests}, units: ${_this.units}, pricePerNight: ${_this.pricePerNight})';
}


}

/// @nodoc
abstract mixin class $HostRoomDtoCopyWith<$Res>  {
  factory $HostRoomDtoCopyWith(HostRoomDto value, $Res Function(HostRoomDto) _then) = _$HostRoomDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, int maxGuests, int units, Money pricePerNight
});


$MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class _$HostRoomDtoCopyWithImpl<$Res>
    implements $HostRoomDtoCopyWith<$Res> {
  _$HostRoomDtoCopyWithImpl(this._self, this._then);

  final HostRoomDto _self;
  final $Res Function(HostRoomDto) _then;

/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? units = null,Object? pricePerNight = null,}) {
  return _then(HostRoomDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pricePerNight {
  
  return $MoneyCopyWith<$Res>(_self.pricePerNight, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostRoomDto].
extension HostRoomDtoPatterns on HostRoomDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostRoomDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostRoomDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostRoomDto value)  $default,){
final _that = this;
switch (_that) {
case _HostRoomDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostRoomDto value)?  $default,){
final _that = this;
switch (_that) {
case _HostRoomDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  int maxGuests,  int units,  Money pricePerNight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostRoomDto() when $default != null:
return $default(_that.id,_that.name,_that.maxGuests,_that.units,_that.pricePerNight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  int maxGuests,  int units,  Money pricePerNight)  $default,) {final _that = this;
switch (_that) {
case _HostRoomDto():
return $default(_that.id,_that.name,_that.maxGuests,_that.units,_that.pricePerNight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  int maxGuests,  int units,  Money pricePerNight)?  $default,) {final _that = this;
switch (_that) {
case _HostRoomDto() when $default != null:
return $default(_that.id,_that.name,_that.maxGuests,_that.units,_that.pricePerNight);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostRoomDto extends HostRoomDto {
  const _HostRoomDto({required this.id, required this.name, required this.maxGuests, required this.units, required this.pricePerNight}): super._();
  factory _HostRoomDto.fromJson(Map<String, dynamic> json) => _$HostRoomDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  int maxGuests;
@override final  int units;
@override final  Money pricePerNight;

/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostRoomDtoCopyWith<_HostRoomDto> get copyWith => __$HostRoomDtoCopyWithImpl<_HostRoomDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostRoomDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostRoomDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&(identical(other.units, units) || other.units == units)&&(identical(other.pricePerNight, pricePerNight) || other.pricePerNight == pricePerNight));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,maxGuests,units,pricePerNight);
}

@override
String toString() {
    return 'HostRoomDto(id: $id, name: $name, maxGuests: $maxGuests, units: $units, pricePerNight: $pricePerNight)';
}


}

/// @nodoc
abstract mixin class _$HostRoomDtoCopyWith<$Res> implements $HostRoomDtoCopyWith<$Res> {
  factory _$HostRoomDtoCopyWith(_HostRoomDto value, $Res Function(_HostRoomDto) _then) = __$HostRoomDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int maxGuests, int units, Money pricePerNight
});


@override $MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class __$HostRoomDtoCopyWithImpl<$Res>
    implements _$HostRoomDtoCopyWith<$Res> {
  __$HostRoomDtoCopyWithImpl(this._self, this._then);

  final _HostRoomDto _self;
  final $Res Function(_HostRoomDto) _then;

/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? units = null,Object? pricePerNight = null,}) {
  return _then(_HostRoomDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of HostRoomDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pricePerNight {
  
  return $MoneyCopyWith<$Res>(_self.pricePerNight, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}
}


/// @nodoc
mixin _$CalendarDayDto {

@DateOnlyConverter() DateTime get date; int get booked; int get available; Money get price; bool get closed;
/// Create a copy of CalendarDayDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDayDtoCopyWith<CalendarDayDto> get copyWith => _$CalendarDayDtoCopyWithImpl<CalendarDayDto>(this as CalendarDayDto, _$identity);

  /// Serializes this CalendarDayDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CalendarDayDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDayDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.booked, _this.booked) || other.booked == _this.booked)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.closed, _this.closed) || other.closed == _this.closed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CalendarDayDto;
  return Object.hash(runtimeType,_this.date,_this.booked,_this.available,_this.price,_this.closed);
}

@override
String toString() {
  final _this = this as CalendarDayDto;
  return 'CalendarDayDto(date: ${_this.date}, booked: ${_this.booked}, available: ${_this.available}, price: ${_this.price}, closed: ${_this.closed})';
}


}

/// @nodoc
abstract mixin class $CalendarDayDtoCopyWith<$Res>  {
  factory $CalendarDayDtoCopyWith(CalendarDayDto value, $Res Function(CalendarDayDto) _then) = _$CalendarDayDtoCopyWithImpl;
@useResult
$Res call({
@DateOnlyConverter() DateTime date, int booked, int available, Money price, bool closed
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$CalendarDayDtoCopyWithImpl<$Res>
    implements $CalendarDayDtoCopyWith<$Res> {
  _$CalendarDayDtoCopyWithImpl(this._self, this._then);

  final CalendarDayDto _self;
  final $Res Function(CalendarDayDto) _then;

/// Create a copy of CalendarDayDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? booked = null,Object? available = null,Object? price = null,Object? closed = null,}) {
  return _then(CalendarDayDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CalendarDayDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarDayDto].
extension CalendarDayDtoPatterns on CalendarDayDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarDayDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarDayDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarDayDto value)  $default,){
final _that = this;
switch (_that) {
case _CalendarDayDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarDayDto value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarDayDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DateOnlyConverter()  DateTime date,  int booked,  int available,  Money price,  bool closed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarDayDto() when $default != null:
return $default(_that.date,_that.booked,_that.available,_that.price,_that.closed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DateOnlyConverter()  DateTime date,  int booked,  int available,  Money price,  bool closed)  $default,) {final _that = this;
switch (_that) {
case _CalendarDayDto():
return $default(_that.date,_that.booked,_that.available,_that.price,_that.closed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DateOnlyConverter()  DateTime date,  int booked,  int available,  Money price,  bool closed)?  $default,) {final _that = this;
switch (_that) {
case _CalendarDayDto() when $default != null:
return $default(_that.date,_that.booked,_that.available,_that.price,_that.closed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CalendarDayDto extends CalendarDayDto {
  const _CalendarDayDto({@DateOnlyConverter() required this.date, required this.booked, required this.available, required this.price, this.closed = false}): super._();
  factory _CalendarDayDto.fromJson(Map<String, dynamic> json) => _$CalendarDayDtoFromJson(json);

@override@DateOnlyConverter() final  DateTime date;
@override final  int booked;
@override final  int available;
@override final  Money price;
@override@JsonKey() final  bool closed;

/// Create a copy of CalendarDayDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarDayDtoCopyWith<_CalendarDayDto> get copyWith => __$CalendarDayDtoCopyWithImpl<_CalendarDayDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarDayDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarDayDto&&(identical(other.date, date) || other.date == date)&&(identical(other.booked, booked) || other.booked == booked)&&(identical(other.available, available) || other.available == available)&&(identical(other.price, price) || other.price == price)&&(identical(other.closed, closed) || other.closed == closed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,booked,available,price,closed);
}

@override
String toString() {
    return 'CalendarDayDto(date: $date, booked: $booked, available: $available, price: $price, closed: $closed)';
}


}

/// @nodoc
abstract mixin class _$CalendarDayDtoCopyWith<$Res> implements $CalendarDayDtoCopyWith<$Res> {
  factory _$CalendarDayDtoCopyWith(_CalendarDayDto value, $Res Function(_CalendarDayDto) _then) = __$CalendarDayDtoCopyWithImpl;
@override @useResult
$Res call({
@DateOnlyConverter() DateTime date, int booked, int available, Money price, bool closed
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$CalendarDayDtoCopyWithImpl<$Res>
    implements _$CalendarDayDtoCopyWith<$Res> {
  __$CalendarDayDtoCopyWithImpl(this._self, this._then);

  final _CalendarDayDto _self;
  final $Res Function(_CalendarDayDto) _then;

/// Create a copy of CalendarDayDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? booked = null,Object? available = null,Object? price = null,Object? closed = null,}) {
  return _then(_CalendarDayDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CalendarDayDto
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
mixin _$HostSlotDto {

 String get id; int get startMinute; int get hours; Money get price; bool get active;
/// Create a copy of HostSlotDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostSlotDtoCopyWith<HostSlotDto> get copyWith => _$HostSlotDtoCopyWithImpl<HostSlotDto>(this as HostSlotDto, _$identity);

  /// Serializes this HostSlotDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostSlotDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostSlotDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startMinute, _this.startMinute) || other.startMinute == _this.startMinute)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostSlotDto;
  return Object.hash(runtimeType,_this.id,_this.startMinute,_this.hours,_this.price,_this.active);
}

@override
String toString() {
  final _this = this as HostSlotDto;
  return 'HostSlotDto(id: ${_this.id}, startMinute: ${_this.startMinute}, hours: ${_this.hours}, price: ${_this.price}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $HostSlotDtoCopyWith<$Res>  {
  factory $HostSlotDtoCopyWith(HostSlotDto value, $Res Function(HostSlotDto) _then) = _$HostSlotDtoCopyWithImpl;
@useResult
$Res call({
 String id, int startMinute, int hours, Money price, bool active
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$HostSlotDtoCopyWithImpl<$Res>
    implements $HostSlotDtoCopyWith<$Res> {
  _$HostSlotDtoCopyWithImpl(this._self, this._then);

  final HostSlotDto _self;
  final $Res Function(HostSlotDto) _then;

/// Create a copy of HostSlotDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startMinute = null,Object? hours = null,Object? price = null,Object? active = null,}) {
  return _then(HostSlotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startMinute: null == startMinute ? _self.startMinute : startMinute // ignore: cast_nullable_to_non_nullable
as int,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HostSlotDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostSlotDto].
extension HostSlotDtoPatterns on HostSlotDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostSlotDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostSlotDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostSlotDto value)  $default,){
final _that = this;
switch (_that) {
case _HostSlotDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostSlotDto value)?  $default,){
final _that = this;
switch (_that) {
case _HostSlotDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int startMinute,  int hours,  Money price,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostSlotDto() when $default != null:
return $default(_that.id,_that.startMinute,_that.hours,_that.price,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int startMinute,  int hours,  Money price,  bool active)  $default,) {final _that = this;
switch (_that) {
case _HostSlotDto():
return $default(_that.id,_that.startMinute,_that.hours,_that.price,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int startMinute,  int hours,  Money price,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _HostSlotDto() when $default != null:
return $default(_that.id,_that.startMinute,_that.hours,_that.price,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostSlotDto extends HostSlotDto {
  const _HostSlotDto({required this.id, required this.startMinute, required this.hours, required this.price, this.active = true}): super._();
  factory _HostSlotDto.fromJson(Map<String, dynamic> json) => _$HostSlotDtoFromJson(json);

@override final  String id;
@override final  int startMinute;
@override final  int hours;
@override final  Money price;
@override@JsonKey() final  bool active;

/// Create a copy of HostSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostSlotDtoCopyWith<_HostSlotDto> get copyWith => __$HostSlotDtoCopyWithImpl<_HostSlotDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostSlotDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostSlotDto&&(identical(other.id, id) || other.id == id)&&(identical(other.startMinute, startMinute) || other.startMinute == startMinute)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.price, price) || other.price == price)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,startMinute,hours,price,active);
}

@override
String toString() {
    return 'HostSlotDto(id: $id, startMinute: $startMinute, hours: $hours, price: $price, active: $active)';
}


}

/// @nodoc
abstract mixin class _$HostSlotDtoCopyWith<$Res> implements $HostSlotDtoCopyWith<$Res> {
  factory _$HostSlotDtoCopyWith(_HostSlotDto value, $Res Function(_HostSlotDto) _then) = __$HostSlotDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, int startMinute, int hours, Money price, bool active
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$HostSlotDtoCopyWithImpl<$Res>
    implements _$HostSlotDtoCopyWith<$Res> {
  __$HostSlotDtoCopyWithImpl(this._self, this._then);

  final _HostSlotDto _self;
  final $Res Function(_HostSlotDto) _then;

/// Create a copy of HostSlotDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startMinute = null,Object? hours = null,Object? price = null,Object? active = null,}) {
  return _then(_HostSlotDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startMinute: null == startMinute ? _self.startMinute : startMinute // ignore: cast_nullable_to_non_nullable
as int,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HostSlotDto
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
mixin _$PayoutDto {

@DateOnlyConverter() DateTime get date; Money get amount; String get status;
/// Create a copy of PayoutDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PayoutDtoCopyWith<PayoutDto> get copyWith => _$PayoutDtoCopyWithImpl<PayoutDto>(this as PayoutDto, _$identity);

  /// Serializes this PayoutDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PayoutDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PayoutDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.status, _this.status) || other.status == _this.status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PayoutDto;
  return Object.hash(runtimeType,_this.date,_this.amount,_this.status);
}

@override
String toString() {
  final _this = this as PayoutDto;
  return 'PayoutDto(date: ${_this.date}, amount: ${_this.amount}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $PayoutDtoCopyWith<$Res>  {
  factory $PayoutDtoCopyWith(PayoutDto value, $Res Function(PayoutDto) _then) = _$PayoutDtoCopyWithImpl;
@useResult
$Res call({
@DateOnlyConverter() DateTime date, Money amount, String status
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$PayoutDtoCopyWithImpl<$Res>
    implements $PayoutDtoCopyWith<$Res> {
  _$PayoutDtoCopyWithImpl(this._self, this._then);

  final PayoutDto _self;
  final $Res Function(PayoutDto) _then;

/// Create a copy of PayoutDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? amount = null,Object? status = null,}) {
  return _then(PayoutDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of PayoutDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [PayoutDto].
extension PayoutDtoPatterns on PayoutDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PayoutDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PayoutDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PayoutDto value)  $default,){
final _that = this;
switch (_that) {
case _PayoutDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PayoutDto value)?  $default,){
final _that = this;
switch (_that) {
case _PayoutDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@DateOnlyConverter()  DateTime date,  Money amount,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PayoutDto() when $default != null:
return $default(_that.date,_that.amount,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@DateOnlyConverter()  DateTime date,  Money amount,  String status)  $default,) {final _that = this;
switch (_that) {
case _PayoutDto():
return $default(_that.date,_that.amount,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@DateOnlyConverter()  DateTime date,  Money amount,  String status)?  $default,) {final _that = this;
switch (_that) {
case _PayoutDto() when $default != null:
return $default(_that.date,_that.amount,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PayoutDto implements PayoutDto {
  const _PayoutDto({@DateOnlyConverter() required this.date, required this.amount, required this.status});
  factory _PayoutDto.fromJson(Map<String, dynamic> json) => _$PayoutDtoFromJson(json);

@override@DateOnlyConverter() final  DateTime date;
@override final  Money amount;
@override final  String status;

/// Create a copy of PayoutDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayoutDtoCopyWith<_PayoutDto> get copyWith => __$PayoutDtoCopyWithImpl<_PayoutDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PayoutDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayoutDto&&(identical(other.date, date) || other.date == date)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,amount,status);
}

@override
String toString() {
    return 'PayoutDto(date: $date, amount: $amount, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PayoutDtoCopyWith<$Res> implements $PayoutDtoCopyWith<$Res> {
  factory _$PayoutDtoCopyWith(_PayoutDto value, $Res Function(_PayoutDto) _then) = __$PayoutDtoCopyWithImpl;
@override @useResult
$Res call({
@DateOnlyConverter() DateTime date, Money amount, String status
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$PayoutDtoCopyWithImpl<$Res>
    implements _$PayoutDtoCopyWith<$Res> {
  __$PayoutDtoCopyWithImpl(this._self, this._then);

  final _PayoutDto _self;
  final $Res Function(_PayoutDto) _then;

/// Create a copy of PayoutDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? amount = null,Object? status = null,}) {
  return _then(_PayoutDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of PayoutDto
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
mixin _$HostEarningsDto {

 Money get available; Money get pending; List<PayoutDto> get payouts; String? get payoutAccountLabel;
/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostEarningsDtoCopyWith<HostEarningsDto> get copyWith => _$HostEarningsDtoCopyWithImpl<HostEarningsDto>(this as HostEarningsDto, _$identity);

  /// Serializes this HostEarningsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as HostEarningsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostEarningsDto&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&const DeepCollectionEquality().equals(other.payouts, _this.payouts)&&(identical(other.payoutAccountLabel, _this.payoutAccountLabel) || other.payoutAccountLabel == _this.payoutAccountLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as HostEarningsDto;
  return Object.hash(runtimeType,_this.available,_this.pending,const DeepCollectionEquality().hash(_this.payouts),_this.payoutAccountLabel);
}

@override
String toString() {
  final _this = this as HostEarningsDto;
  return 'HostEarningsDto(available: ${_this.available}, pending: ${_this.pending}, payouts: ${_this.payouts}, payoutAccountLabel: ${_this.payoutAccountLabel})';
}


}

/// @nodoc
abstract mixin class $HostEarningsDtoCopyWith<$Res>  {
  factory $HostEarningsDtoCopyWith(HostEarningsDto value, $Res Function(HostEarningsDto) _then) = _$HostEarningsDtoCopyWithImpl;
@useResult
$Res call({
 Money available, Money pending, List<PayoutDto> payouts, String? payoutAccountLabel
});


$MoneyCopyWith<$Res> get available;$MoneyCopyWith<$Res> get pending;

}
/// @nodoc
class _$HostEarningsDtoCopyWithImpl<$Res>
    implements $HostEarningsDtoCopyWith<$Res> {
  _$HostEarningsDtoCopyWithImpl(this._self, this._then);

  final HostEarningsDto _self;
  final $Res Function(HostEarningsDto) _then;

/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? pending = null,Object? payouts = null,Object? payoutAccountLabel = freezed,}) {
  return _then(HostEarningsDto(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as Money,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,payouts: null == payouts ? _self.payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<PayoutDto>,payoutAccountLabel: freezed == payoutAccountLabel ? _self.payoutAccountLabel : payoutAccountLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get available {
  
  return $MoneyCopyWith<$Res>(_self.available, (value) {
    return _then(_self.copyWith(available: value));
  });
}/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pending {
  
  return $MoneyCopyWith<$Res>(_self.pending, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostEarningsDto].
extension HostEarningsDtoPatterns on HostEarningsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostEarningsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostEarningsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostEarningsDto value)  $default,){
final _that = this;
switch (_that) {
case _HostEarningsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostEarningsDto value)?  $default,){
final _that = this;
switch (_that) {
case _HostEarningsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money available,  Money pending,  List<PayoutDto> payouts,  String? payoutAccountLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostEarningsDto() when $default != null:
return $default(_that.available,_that.pending,_that.payouts,_that.payoutAccountLabel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money available,  Money pending,  List<PayoutDto> payouts,  String? payoutAccountLabel)  $default,) {final _that = this;
switch (_that) {
case _HostEarningsDto():
return $default(_that.available,_that.pending,_that.payouts,_that.payoutAccountLabel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money available,  Money pending,  List<PayoutDto> payouts,  String? payoutAccountLabel)?  $default,) {final _that = this;
switch (_that) {
case _HostEarningsDto() when $default != null:
return $default(_that.available,_that.pending,_that.payouts,_that.payoutAccountLabel);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HostEarningsDto extends HostEarningsDto {
  const _HostEarningsDto({required this.available, required this.pending,  List<PayoutDto> payouts = const <PayoutDto>[], this.payoutAccountLabel}): _payouts = payouts,super._();
  factory _HostEarningsDto.fromJson(Map<String, dynamic> json) => _$HostEarningsDtoFromJson(json);

@override final  Money available;
@override final  Money pending;
 final  List<PayoutDto> _payouts;
@override@JsonKey() List<PayoutDto> get payouts {
  if (_payouts is EqualUnmodifiableListView) return _payouts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payouts);
}

@override final  String? payoutAccountLabel;

/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostEarningsDtoCopyWith<_HostEarningsDto> get copyWith => __$HostEarningsDtoCopyWithImpl<_HostEarningsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HostEarningsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostEarningsDto&&(identical(other.available, available) || other.available == available)&&(identical(other.pending, pending) || other.pending == pending)&&const DeepCollectionEquality().equals(other.payouts, _payouts)&&(identical(other.payoutAccountLabel, payoutAccountLabel) || other.payoutAccountLabel == payoutAccountLabel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,available,pending,const DeepCollectionEquality().hash(_payouts),payoutAccountLabel);
}

@override
String toString() {
    return 'HostEarningsDto(available: $available, pending: $pending, payouts: $payouts, payoutAccountLabel: $payoutAccountLabel)';
}


}

/// @nodoc
abstract mixin class _$HostEarningsDtoCopyWith<$Res> implements $HostEarningsDtoCopyWith<$Res> {
  factory _$HostEarningsDtoCopyWith(_HostEarningsDto value, $Res Function(_HostEarningsDto) _then) = __$HostEarningsDtoCopyWithImpl;
@override @useResult
$Res call({
 Money available, Money pending, List<PayoutDto> payouts, String? payoutAccountLabel
});


@override $MoneyCopyWith<$Res> get available;@override $MoneyCopyWith<$Res> get pending;

}
/// @nodoc
class __$HostEarningsDtoCopyWithImpl<$Res>
    implements _$HostEarningsDtoCopyWith<$Res> {
  __$HostEarningsDtoCopyWithImpl(this._self, this._then);

  final _HostEarningsDto _self;
  final $Res Function(_HostEarningsDto) _then;

/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? pending = null,Object? payouts = null,Object? payoutAccountLabel = freezed,}) {
  return _then(_HostEarningsDto(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as Money,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,payouts: null == payouts ? _self._payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<PayoutDto>,payoutAccountLabel: freezed == payoutAccountLabel ? _self.payoutAccountLabel : payoutAccountLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get available {
  
  return $MoneyCopyWith<$Res>(_self.available, (value) {
    return _then(_self.copyWith(available: value));
  });
}/// Create a copy of HostEarningsDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pending {
  
  return $MoneyCopyWith<$Res>(_self.pending, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}

// dart format on
