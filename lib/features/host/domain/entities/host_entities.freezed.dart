// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'host_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HostDashboard {

 int get pendingRequests; int get upcomingStays; int get occupancyPercent; Money get monthEarnings;
/// Create a copy of HostDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostDashboardCopyWith<HostDashboard> get copyWith => _$HostDashboardCopyWithImpl<HostDashboard>(this as HostDashboard, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HostDashboard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostDashboard&&(identical(other.pendingRequests, _this.pendingRequests) || other.pendingRequests == _this.pendingRequests)&&(identical(other.upcomingStays, _this.upcomingStays) || other.upcomingStays == _this.upcomingStays)&&(identical(other.occupancyPercent, _this.occupancyPercent) || other.occupancyPercent == _this.occupancyPercent)&&(identical(other.monthEarnings, _this.monthEarnings) || other.monthEarnings == _this.monthEarnings));
}


@override
int get hashCode {
  final _this = this as HostDashboard;
  return Object.hash(runtimeType,_this.pendingRequests,_this.upcomingStays,_this.occupancyPercent,_this.monthEarnings);
}

@override
String toString() {
  final _this = this as HostDashboard;
  return 'HostDashboard(pendingRequests: ${_this.pendingRequests}, upcomingStays: ${_this.upcomingStays}, occupancyPercent: ${_this.occupancyPercent}, monthEarnings: ${_this.monthEarnings})';
}


}

/// @nodoc
abstract mixin class $HostDashboardCopyWith<$Res>  {
  factory $HostDashboardCopyWith(HostDashboard value, $Res Function(HostDashboard) _then) = _$HostDashboardCopyWithImpl;
@useResult
$Res call({
 int pendingRequests, int upcomingStays, int occupancyPercent, Money monthEarnings
});


$MoneyCopyWith<$Res> get monthEarnings;

}
/// @nodoc
class _$HostDashboardCopyWithImpl<$Res>
    implements $HostDashboardCopyWith<$Res> {
  _$HostDashboardCopyWithImpl(this._self, this._then);

  final HostDashboard _self;
  final $Res Function(HostDashboard) _then;

/// Create a copy of HostDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pendingRequests = null,Object? upcomingStays = null,Object? occupancyPercent = null,Object? monthEarnings = null,}) {
  return _then(HostDashboard(
pendingRequests: null == pendingRequests ? _self.pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as int,upcomingStays: null == upcomingStays ? _self.upcomingStays : upcomingStays // ignore: cast_nullable_to_non_nullable
as int,occupancyPercent: null == occupancyPercent ? _self.occupancyPercent : occupancyPercent // ignore: cast_nullable_to_non_nullable
as int,monthEarnings: null == monthEarnings ? _self.monthEarnings : monthEarnings // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of HostDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get monthEarnings {
  
  return $MoneyCopyWith<$Res>(_self.monthEarnings, (value) {
    return _then(_self.copyWith(monthEarnings: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostDashboard].
extension HostDashboardPatterns on HostDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostDashboard value)  $default,){
final _that = this;
switch (_that) {
case _HostDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _HostDashboard() when $default != null:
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
case _HostDashboard() when $default != null:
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
case _HostDashboard():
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
case _HostDashboard() when $default != null:
return $default(_that.pendingRequests,_that.upcomingStays,_that.occupancyPercent,_that.monthEarnings);case _:
  return null;

}
}

}

/// @nodoc


class _HostDashboard implements HostDashboard {
  const _HostDashboard({required this.pendingRequests, required this.upcomingStays, required this.occupancyPercent, required this.monthEarnings});
  

@override final  int pendingRequests;
@override final  int upcomingStays;
@override final  int occupancyPercent;
@override final  Money monthEarnings;

/// Create a copy of HostDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostDashboardCopyWith<_HostDashboard> get copyWith => __$HostDashboardCopyWithImpl<_HostDashboard>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostDashboard&&(identical(other.pendingRequests, pendingRequests) || other.pendingRequests == pendingRequests)&&(identical(other.upcomingStays, upcomingStays) || other.upcomingStays == upcomingStays)&&(identical(other.occupancyPercent, occupancyPercent) || other.occupancyPercent == occupancyPercent)&&(identical(other.monthEarnings, monthEarnings) || other.monthEarnings == monthEarnings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pendingRequests,upcomingStays,occupancyPercent,monthEarnings);
}

@override
String toString() {
    return 'HostDashboard(pendingRequests: $pendingRequests, upcomingStays: $upcomingStays, occupancyPercent: $occupancyPercent, monthEarnings: $monthEarnings)';
}


}

/// @nodoc
abstract mixin class _$HostDashboardCopyWith<$Res> implements $HostDashboardCopyWith<$Res> {
  factory _$HostDashboardCopyWith(_HostDashboard value, $Res Function(_HostDashboard) _then) = __$HostDashboardCopyWithImpl;
@override @useResult
$Res call({
 int pendingRequests, int upcomingStays, int occupancyPercent, Money monthEarnings
});


@override $MoneyCopyWith<$Res> get monthEarnings;

}
/// @nodoc
class __$HostDashboardCopyWithImpl<$Res>
    implements _$HostDashboardCopyWith<$Res> {
  __$HostDashboardCopyWithImpl(this._self, this._then);

  final _HostDashboard _self;
  final $Res Function(_HostDashboard) _then;

/// Create a copy of HostDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pendingRequests = null,Object? upcomingStays = null,Object? occupancyPercent = null,Object? monthEarnings = null,}) {
  return _then(_HostDashboard(
pendingRequests: null == pendingRequests ? _self.pendingRequests : pendingRequests // ignore: cast_nullable_to_non_nullable
as int,upcomingStays: null == upcomingStays ? _self.upcomingStays : upcomingStays // ignore: cast_nullable_to_non_nullable
as int,occupancyPercent: null == occupancyPercent ? _self.occupancyPercent : occupancyPercent // ignore: cast_nullable_to_non_nullable
as int,monthEarnings: null == monthEarnings ? _self.monthEarnings : monthEarnings // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of HostDashboard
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
mixin _$HostProperty {

 String get id; String get name; PropertyType get type; String get description; String get address; String get city; String get country; ListingStatus get status; List<String> get photoUrls;
/// Create a copy of HostProperty
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostPropertyCopyWith<HostProperty> get copyWith => _$HostPropertyCopyWithImpl<HostProperty>(this as HostProperty, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HostProperty;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostProperty&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.country, _this.country) || other.country == _this.country)&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.photoUrls, _this.photoUrls));
}


@override
int get hashCode {
  final _this = this as HostProperty;
  return Object.hash(runtimeType,_this.id,_this.name,_this.type,_this.description,_this.address,_this.city,_this.country,_this.status,const DeepCollectionEquality().hash(_this.photoUrls));
}

@override
String toString() {
  final _this = this as HostProperty;
  return 'HostProperty(id: ${_this.id}, name: ${_this.name}, type: ${_this.type}, description: ${_this.description}, address: ${_this.address}, city: ${_this.city}, country: ${_this.country}, status: ${_this.status}, photoUrls: ${_this.photoUrls})';
}


}

/// @nodoc
abstract mixin class $HostPropertyCopyWith<$Res>  {
  factory $HostPropertyCopyWith(HostProperty value, $Res Function(HostProperty) _then) = _$HostPropertyCopyWithImpl;
@useResult
$Res call({
 String id, String name, PropertyType type, String description, String address, String city, String country, ListingStatus status, List<String> photoUrls
});




}
/// @nodoc
class _$HostPropertyCopyWithImpl<$Res>
    implements $HostPropertyCopyWith<$Res> {
  _$HostPropertyCopyWithImpl(this._self, this._then);

  final HostProperty _self;
  final $Res Function(HostProperty) _then;

/// Create a copy of HostProperty
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? description = null,Object? address = null,Object? city = null,Object? country = null,Object? status = null,Object? photoUrls = null,}) {
  return _then(HostProperty(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ListingStatus,photoUrls: null == photoUrls ? _self.photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [HostProperty].
extension HostPropertyPatterns on HostProperty {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostProperty value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostProperty() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostProperty value)  $default,){
final _that = this;
switch (_that) {
case _HostProperty():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostProperty value)?  $default,){
final _that = this;
switch (_that) {
case _HostProperty() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  PropertyType type,  String description,  String address,  String city,  String country,  ListingStatus status,  List<String> photoUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostProperty() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.description,_that.address,_that.city,_that.country,_that.status,_that.photoUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  PropertyType type,  String description,  String address,  String city,  String country,  ListingStatus status,  List<String> photoUrls)  $default,) {final _that = this;
switch (_that) {
case _HostProperty():
return $default(_that.id,_that.name,_that.type,_that.description,_that.address,_that.city,_that.country,_that.status,_that.photoUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  PropertyType type,  String description,  String address,  String city,  String country,  ListingStatus status,  List<String> photoUrls)?  $default,) {final _that = this;
switch (_that) {
case _HostProperty() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.description,_that.address,_that.city,_that.country,_that.status,_that.photoUrls);case _:
  return null;

}
}

}

/// @nodoc


class _HostProperty implements HostProperty {
  const _HostProperty({required this.id, required this.name, required this.type, required this.description, required this.address, required this.city, required this.country, required this.status,  List<String> photoUrls = const <String>[]}): _photoUrls = photoUrls;
  

@override final  String id;
@override final  String name;
@override final  PropertyType type;
@override final  String description;
@override final  String address;
@override final  String city;
@override final  String country;
@override final  ListingStatus status;
 final  List<String> _photoUrls;
@override@JsonKey() List<String> get photoUrls {
  if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photoUrls);
}


/// Create a copy of HostProperty
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostPropertyCopyWith<_HostProperty> get copyWith => __$HostPropertyCopyWithImpl<_HostProperty>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.photoUrls, _photoUrls));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,type,description,address,city,country,status,const DeepCollectionEquality().hash(_photoUrls));
}

@override
String toString() {
    return 'HostProperty(id: $id, name: $name, type: $type, description: $description, address: $address, city: $city, country: $country, status: $status, photoUrls: $photoUrls)';
}


}

/// @nodoc
abstract mixin class _$HostPropertyCopyWith<$Res> implements $HostPropertyCopyWith<$Res> {
  factory _$HostPropertyCopyWith(_HostProperty value, $Res Function(_HostProperty) _then) = __$HostPropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, PropertyType type, String description, String address, String city, String country, ListingStatus status, List<String> photoUrls
});




}
/// @nodoc
class __$HostPropertyCopyWithImpl<$Res>
    implements _$HostPropertyCopyWith<$Res> {
  __$HostPropertyCopyWithImpl(this._self, this._then);

  final _HostProperty _self;
  final $Res Function(_HostProperty) _then;

/// Create a copy of HostProperty
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? description = null,Object? address = null,Object? city = null,Object? country = null,Object? status = null,Object? photoUrls = null,}) {
  return _then(_HostProperty(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ListingStatus,photoUrls: null == photoUrls ? _self._photoUrls : photoUrls // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$PropertyInput {

 String get name; PropertyType get type; String get description; String get address; String get city; String get country;
/// Create a copy of PropertyInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyInputCopyWith<PropertyInput> get copyWith => _$PropertyInputCopyWithImpl<PropertyInput>(this as PropertyInput, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PropertyInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.country, _this.country) || other.country == _this.country));
}


@override
int get hashCode {
  final _this = this as PropertyInput;
  return Object.hash(runtimeType,_this.name,_this.type,_this.description,_this.address,_this.city,_this.country);
}

@override
String toString() {
  final _this = this as PropertyInput;
  return 'PropertyInput(name: ${_this.name}, type: ${_this.type}, description: ${_this.description}, address: ${_this.address}, city: ${_this.city}, country: ${_this.country})';
}


}

/// @nodoc
abstract mixin class $PropertyInputCopyWith<$Res>  {
  factory $PropertyInputCopyWith(PropertyInput value, $Res Function(PropertyInput) _then) = _$PropertyInputCopyWithImpl;
@useResult
$Res call({
 String name, PropertyType type, String description, String address, String city, String country
});




}
/// @nodoc
class _$PropertyInputCopyWithImpl<$Res>
    implements $PropertyInputCopyWith<$Res> {
  _$PropertyInputCopyWithImpl(this._self, this._then);

  final PropertyInput _self;
  final $Res Function(PropertyInput) _then;

/// Create a copy of PropertyInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? type = null,Object? description = null,Object? address = null,Object? city = null,Object? country = null,}) {
  return _then(PropertyInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PropertyInput].
extension PropertyInputPatterns on PropertyInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PropertyInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PropertyInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PropertyInput value)  $default,){
final _that = this;
switch (_that) {
case _PropertyInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PropertyInput value)?  $default,){
final _that = this;
switch (_that) {
case _PropertyInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  PropertyType type,  String description,  String address,  String city,  String country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PropertyInput() when $default != null:
return $default(_that.name,_that.type,_that.description,_that.address,_that.city,_that.country);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  PropertyType type,  String description,  String address,  String city,  String country)  $default,) {final _that = this;
switch (_that) {
case _PropertyInput():
return $default(_that.name,_that.type,_that.description,_that.address,_that.city,_that.country);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  PropertyType type,  String description,  String address,  String city,  String country)?  $default,) {final _that = this;
switch (_that) {
case _PropertyInput() when $default != null:
return $default(_that.name,_that.type,_that.description,_that.address,_that.city,_that.country);case _:
  return null;

}
}

}

/// @nodoc


class _PropertyInput implements PropertyInput {
  const _PropertyInput({required this.name, required this.type, required this.description, required this.address, required this.city, required this.country});
  

@override final  String name;
@override final  PropertyType type;
@override final  String description;
@override final  String address;
@override final  String city;
@override final  String country;

/// Create a copy of PropertyInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyInputCopyWith<_PropertyInput> get copyWith => __$PropertyInputCopyWithImpl<_PropertyInput>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyInput&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,type,description,address,city,country);
}

@override
String toString() {
    return 'PropertyInput(name: $name, type: $type, description: $description, address: $address, city: $city, country: $country)';
}


}

/// @nodoc
abstract mixin class _$PropertyInputCopyWith<$Res> implements $PropertyInputCopyWith<$Res> {
  factory _$PropertyInputCopyWith(_PropertyInput value, $Res Function(_PropertyInput) _then) = __$PropertyInputCopyWithImpl;
@override @useResult
$Res call({
 String name, PropertyType type, String description, String address, String city, String country
});




}
/// @nodoc
class __$PropertyInputCopyWithImpl<$Res>
    implements _$PropertyInputCopyWith<$Res> {
  __$PropertyInputCopyWithImpl(this._self, this._then);

  final _PropertyInput _self;
  final $Res Function(_PropertyInput) _then;

/// Create a copy of PropertyInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? type = null,Object? description = null,Object? address = null,Object? city = null,Object? country = null,}) {
  return _then(_PropertyInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HostRoom {

 String get id; String get name; int get maxGuests;/// Number of identical units.
 int get units; Money get pricePerNight;
/// Create a copy of HostRoom
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostRoomCopyWith<HostRoom> get copyWith => _$HostRoomCopyWithImpl<HostRoom>(this as HostRoom, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HostRoom;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostRoom&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.maxGuests, _this.maxGuests) || other.maxGuests == _this.maxGuests)&&(identical(other.units, _this.units) || other.units == _this.units)&&(identical(other.pricePerNight, _this.pricePerNight) || other.pricePerNight == _this.pricePerNight));
}


@override
int get hashCode {
  final _this = this as HostRoom;
  return Object.hash(runtimeType,_this.id,_this.name,_this.maxGuests,_this.units,_this.pricePerNight);
}

@override
String toString() {
  final _this = this as HostRoom;
  return 'HostRoom(id: ${_this.id}, name: ${_this.name}, maxGuests: ${_this.maxGuests}, units: ${_this.units}, pricePerNight: ${_this.pricePerNight})';
}


}

/// @nodoc
abstract mixin class $HostRoomCopyWith<$Res>  {
  factory $HostRoomCopyWith(HostRoom value, $Res Function(HostRoom) _then) = _$HostRoomCopyWithImpl;
@useResult
$Res call({
 String id, String name, int maxGuests, int units, Money pricePerNight
});


$MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class _$HostRoomCopyWithImpl<$Res>
    implements $HostRoomCopyWith<$Res> {
  _$HostRoomCopyWithImpl(this._self, this._then);

  final HostRoom _self;
  final $Res Function(HostRoom) _then;

/// Create a copy of HostRoom
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? units = null,Object? pricePerNight = null,}) {
  return _then(HostRoom(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of HostRoom
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pricePerNight {
  
  return $MoneyCopyWith<$Res>(_self.pricePerNight, (value) {
    return _then(_self.copyWith(pricePerNight: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostRoom].
extension HostRoomPatterns on HostRoom {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostRoom value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostRoom() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostRoom value)  $default,){
final _that = this;
switch (_that) {
case _HostRoom():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostRoom value)?  $default,){
final _that = this;
switch (_that) {
case _HostRoom() when $default != null:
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
case _HostRoom() when $default != null:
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
case _HostRoom():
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
case _HostRoom() when $default != null:
return $default(_that.id,_that.name,_that.maxGuests,_that.units,_that.pricePerNight);case _:
  return null;

}
}

}

/// @nodoc


class _HostRoom implements HostRoom {
  const _HostRoom({required this.id, required this.name, required this.maxGuests, required this.units, required this.pricePerNight});
  

@override final  String id;
@override final  String name;
@override final  int maxGuests;
/// Number of identical units.
@override final  int units;
@override final  Money pricePerNight;

/// Create a copy of HostRoom
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostRoomCopyWith<_HostRoom> get copyWith => __$HostRoomCopyWithImpl<_HostRoom>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostRoom&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.maxGuests, maxGuests) || other.maxGuests == maxGuests)&&(identical(other.units, units) || other.units == units)&&(identical(other.pricePerNight, pricePerNight) || other.pricePerNight == pricePerNight));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,maxGuests,units,pricePerNight);
}

@override
String toString() {
    return 'HostRoom(id: $id, name: $name, maxGuests: $maxGuests, units: $units, pricePerNight: $pricePerNight)';
}


}

/// @nodoc
abstract mixin class _$HostRoomCopyWith<$Res> implements $HostRoomCopyWith<$Res> {
  factory _$HostRoomCopyWith(_HostRoom value, $Res Function(_HostRoom) _then) = __$HostRoomCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, int maxGuests, int units, Money pricePerNight
});


@override $MoneyCopyWith<$Res> get pricePerNight;

}
/// @nodoc
class __$HostRoomCopyWithImpl<$Res>
    implements _$HostRoomCopyWith<$Res> {
  __$HostRoomCopyWithImpl(this._self, this._then);

  final _HostRoom _self;
  final $Res Function(_HostRoom) _then;

/// Create a copy of HostRoom
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? maxGuests = null,Object? units = null,Object? pricePerNight = null,}) {
  return _then(_HostRoom(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,maxGuests: null == maxGuests ? _self.maxGuests : maxGuests // ignore: cast_nullable_to_non_nullable
as int,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as int,pricePerNight: null == pricePerNight ? _self.pricePerNight : pricePerNight // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of HostRoom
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
mixin _$CalendarDay {

 DateTime get date; int get booked; int get available; Money get price; bool get closed;
/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarDayCopyWith<CalendarDay> get copyWith => _$CalendarDayCopyWithImpl<CalendarDay>(this as CalendarDay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CalendarDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.booked, _this.booked) || other.booked == _this.booked)&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.closed, _this.closed) || other.closed == _this.closed));
}


@override
int get hashCode {
  final _this = this as CalendarDay;
  return Object.hash(runtimeType,_this.date,_this.booked,_this.available,_this.price,_this.closed);
}

@override
String toString() {
  final _this = this as CalendarDay;
  return 'CalendarDay(date: ${_this.date}, booked: ${_this.booked}, available: ${_this.available}, price: ${_this.price}, closed: ${_this.closed})';
}


}

/// @nodoc
abstract mixin class $CalendarDayCopyWith<$Res>  {
  factory $CalendarDayCopyWith(CalendarDay value, $Res Function(CalendarDay) _then) = _$CalendarDayCopyWithImpl;
@useResult
$Res call({
 DateTime date, int booked, int available, Money price, bool closed
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$CalendarDayCopyWithImpl<$Res>
    implements $CalendarDayCopyWith<$Res> {
  _$CalendarDayCopyWithImpl(this._self, this._then);

  final CalendarDay _self;
  final $Res Function(CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? booked = null,Object? available = null,Object? price = null,Object? closed = null,}) {
  return _then(CalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [CalendarDay].
extension CalendarDayPatterns on CalendarDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CalendarDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CalendarDay value)  $default,){
final _that = this;
switch (_that) {
case _CalendarDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CalendarDay value)?  $default,){
final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int booked,  int available,  Money price,  bool closed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int booked,  int available,  Money price,  bool closed)  $default,) {final _that = this;
switch (_that) {
case _CalendarDay():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int booked,  int available,  Money price,  bool closed)?  $default,) {final _that = this;
switch (_that) {
case _CalendarDay() when $default != null:
return $default(_that.date,_that.booked,_that.available,_that.price,_that.closed);case _:
  return null;

}
}

}

/// @nodoc


class _CalendarDay implements CalendarDay {
  const _CalendarDay({required this.date, required this.booked, required this.available, required this.price, this.closed = false});
  

@override final  DateTime date;
@override final  int booked;
@override final  int available;
@override final  Money price;
@override@JsonKey() final  bool closed;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CalendarDayCopyWith<_CalendarDay> get copyWith => __$CalendarDayCopyWithImpl<_CalendarDay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CalendarDay&&(identical(other.date, date) || other.date == date)&&(identical(other.booked, booked) || other.booked == booked)&&(identical(other.available, available) || other.available == available)&&(identical(other.price, price) || other.price == price)&&(identical(other.closed, closed) || other.closed == closed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,date,booked,available,price,closed);
}

@override
String toString() {
    return 'CalendarDay(date: $date, booked: $booked, available: $available, price: $price, closed: $closed)';
}


}

/// @nodoc
abstract mixin class _$CalendarDayCopyWith<$Res> implements $CalendarDayCopyWith<$Res> {
  factory _$CalendarDayCopyWith(_CalendarDay value, $Res Function(_CalendarDay) _then) = __$CalendarDayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int booked, int available, Money price, bool closed
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$CalendarDayCopyWithImpl<$Res>
    implements _$CalendarDayCopyWith<$Res> {
  __$CalendarDayCopyWithImpl(this._self, this._then);

  final _CalendarDay _self;
  final $Res Function(_CalendarDay) _then;

/// Create a copy of CalendarDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? booked = null,Object? available = null,Object? price = null,Object? closed = null,}) {
  return _then(_CalendarDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,booked: null == booked ? _self.booked : booked // ignore: cast_nullable_to_non_nullable
as int,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CalendarDay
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
mixin _$HostSlot {

 String get id;/// Minutes after midnight at the property.
 int get startMinute; int get hours; Money get price; bool get active;
/// Create a copy of HostSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostSlotCopyWith<HostSlot> get copyWith => _$HostSlotCopyWithImpl<HostSlot>(this as HostSlot, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HostSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostSlot&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.startMinute, _this.startMinute) || other.startMinute == _this.startMinute)&&(identical(other.hours, _this.hours) || other.hours == _this.hours)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.active, _this.active) || other.active == _this.active));
}


@override
int get hashCode {
  final _this = this as HostSlot;
  return Object.hash(runtimeType,_this.id,_this.startMinute,_this.hours,_this.price,_this.active);
}

@override
String toString() {
  final _this = this as HostSlot;
  return 'HostSlot(id: ${_this.id}, startMinute: ${_this.startMinute}, hours: ${_this.hours}, price: ${_this.price}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $HostSlotCopyWith<$Res>  {
  factory $HostSlotCopyWith(HostSlot value, $Res Function(HostSlot) _then) = _$HostSlotCopyWithImpl;
@useResult
$Res call({
 String id, int startMinute, int hours, Money price, bool active
});


$MoneyCopyWith<$Res> get price;

}
/// @nodoc
class _$HostSlotCopyWithImpl<$Res>
    implements $HostSlotCopyWith<$Res> {
  _$HostSlotCopyWithImpl(this._self, this._then);

  final HostSlot _self;
  final $Res Function(HostSlot) _then;

/// Create a copy of HostSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? startMinute = null,Object? hours = null,Object? price = null,Object? active = null,}) {
  return _then(HostSlot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startMinute: null == startMinute ? _self.startMinute : startMinute // ignore: cast_nullable_to_non_nullable
as int,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HostSlot
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get price {
  
  return $MoneyCopyWith<$Res>(_self.price, (value) {
    return _then(_self.copyWith(price: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostSlot].
extension HostSlotPatterns on HostSlot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostSlot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostSlot value)  $default,){
final _that = this;
switch (_that) {
case _HostSlot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostSlot value)?  $default,){
final _that = this;
switch (_that) {
case _HostSlot() when $default != null:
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
case _HostSlot() when $default != null:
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
case _HostSlot():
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
case _HostSlot() when $default != null:
return $default(_that.id,_that.startMinute,_that.hours,_that.price,_that.active);case _:
  return null;

}
}

}

/// @nodoc


class _HostSlot implements HostSlot {
  const _HostSlot({required this.id, required this.startMinute, required this.hours, required this.price, required this.active});
  

@override final  String id;
/// Minutes after midnight at the property.
@override final  int startMinute;
@override final  int hours;
@override final  Money price;
@override final  bool active;

/// Create a copy of HostSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostSlotCopyWith<_HostSlot> get copyWith => __$HostSlotCopyWithImpl<_HostSlot>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostSlot&&(identical(other.id, id) || other.id == id)&&(identical(other.startMinute, startMinute) || other.startMinute == startMinute)&&(identical(other.hours, hours) || other.hours == hours)&&(identical(other.price, price) || other.price == price)&&(identical(other.active, active) || other.active == active));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,startMinute,hours,price,active);
}

@override
String toString() {
    return 'HostSlot(id: $id, startMinute: $startMinute, hours: $hours, price: $price, active: $active)';
}


}

/// @nodoc
abstract mixin class _$HostSlotCopyWith<$Res> implements $HostSlotCopyWith<$Res> {
  factory _$HostSlotCopyWith(_HostSlot value, $Res Function(_HostSlot) _then) = __$HostSlotCopyWithImpl;
@override @useResult
$Res call({
 String id, int startMinute, int hours, Money price, bool active
});


@override $MoneyCopyWith<$Res> get price;

}
/// @nodoc
class __$HostSlotCopyWithImpl<$Res>
    implements _$HostSlotCopyWith<$Res> {
  __$HostSlotCopyWithImpl(this._self, this._then);

  final _HostSlot _self;
  final $Res Function(_HostSlot) _then;

/// Create a copy of HostSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? startMinute = null,Object? hours = null,Object? price = null,Object? active = null,}) {
  return _then(_HostSlot(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,startMinute: null == startMinute ? _self.startMinute : startMinute // ignore: cast_nullable_to_non_nullable
as int,hours: null == hours ? _self.hours : hours // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as Money,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HostSlot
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
mixin _$HostEarnings {

 Money get available; Money get pending; List<Payout> get payouts;/// Masked by the backend. Bank details are never held by the app.
 String? get payoutAccountLabel;
/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HostEarningsCopyWith<HostEarnings> get copyWith => _$HostEarningsCopyWithImpl<HostEarnings>(this as HostEarnings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HostEarnings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HostEarnings&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&const DeepCollectionEquality().equals(other.payouts, _this.payouts)&&(identical(other.payoutAccountLabel, _this.payoutAccountLabel) || other.payoutAccountLabel == _this.payoutAccountLabel));
}


@override
int get hashCode {
  final _this = this as HostEarnings;
  return Object.hash(runtimeType,_this.available,_this.pending,const DeepCollectionEquality().hash(_this.payouts),_this.payoutAccountLabel);
}

@override
String toString() {
  final _this = this as HostEarnings;
  return 'HostEarnings(available: ${_this.available}, pending: ${_this.pending}, payouts: ${_this.payouts}, payoutAccountLabel: ${_this.payoutAccountLabel})';
}


}

/// @nodoc
abstract mixin class $HostEarningsCopyWith<$Res>  {
  factory $HostEarningsCopyWith(HostEarnings value, $Res Function(HostEarnings) _then) = _$HostEarningsCopyWithImpl;
@useResult
$Res call({
 Money available, Money pending, List<Payout> payouts, String? payoutAccountLabel
});


$MoneyCopyWith<$Res> get available;$MoneyCopyWith<$Res> get pending;

}
/// @nodoc
class _$HostEarningsCopyWithImpl<$Res>
    implements $HostEarningsCopyWith<$Res> {
  _$HostEarningsCopyWithImpl(this._self, this._then);

  final HostEarnings _self;
  final $Res Function(HostEarnings) _then;

/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? pending = null,Object? payouts = null,Object? payoutAccountLabel = freezed,}) {
  return _then(HostEarnings(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as Money,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,payouts: null == payouts ? _self.payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<Payout>,payoutAccountLabel: freezed == payoutAccountLabel ? _self.payoutAccountLabel : payoutAccountLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get available {
  
  return $MoneyCopyWith<$Res>(_self.available, (value) {
    return _then(_self.copyWith(available: value));
  });
}/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get pending {
  
  return $MoneyCopyWith<$Res>(_self.pending, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// Adds pattern-matching-related methods to [HostEarnings].
extension HostEarningsPatterns on HostEarnings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HostEarnings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HostEarnings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HostEarnings value)  $default,){
final _that = this;
switch (_that) {
case _HostEarnings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HostEarnings value)?  $default,){
final _that = this;
switch (_that) {
case _HostEarnings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money available,  Money pending,  List<Payout> payouts,  String? payoutAccountLabel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HostEarnings() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money available,  Money pending,  List<Payout> payouts,  String? payoutAccountLabel)  $default,) {final _that = this;
switch (_that) {
case _HostEarnings():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money available,  Money pending,  List<Payout> payouts,  String? payoutAccountLabel)?  $default,) {final _that = this;
switch (_that) {
case _HostEarnings() when $default != null:
return $default(_that.available,_that.pending,_that.payouts,_that.payoutAccountLabel);case _:
  return null;

}
}

}

/// @nodoc


class _HostEarnings implements HostEarnings {
  const _HostEarnings({required this.available, required this.pending, required  List<Payout> payouts, this.payoutAccountLabel}): _payouts = payouts;
  

@override final  Money available;
@override final  Money pending;
 final  List<Payout> _payouts;
@override List<Payout> get payouts {
  if (_payouts is EqualUnmodifiableListView) return _payouts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_payouts);
}

/// Masked by the backend. Bank details are never held by the app.
@override final  String? payoutAccountLabel;

/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HostEarningsCopyWith<_HostEarnings> get copyWith => __$HostEarningsCopyWithImpl<_HostEarnings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HostEarnings&&(identical(other.available, available) || other.available == available)&&(identical(other.pending, pending) || other.pending == pending)&&const DeepCollectionEquality().equals(other.payouts, _payouts)&&(identical(other.payoutAccountLabel, payoutAccountLabel) || other.payoutAccountLabel == payoutAccountLabel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,available,pending,const DeepCollectionEquality().hash(_payouts),payoutAccountLabel);
}

@override
String toString() {
    return 'HostEarnings(available: $available, pending: $pending, payouts: $payouts, payoutAccountLabel: $payoutAccountLabel)';
}


}

/// @nodoc
abstract mixin class _$HostEarningsCopyWith<$Res> implements $HostEarningsCopyWith<$Res> {
  factory _$HostEarningsCopyWith(_HostEarnings value, $Res Function(_HostEarnings) _then) = __$HostEarningsCopyWithImpl;
@override @useResult
$Res call({
 Money available, Money pending, List<Payout> payouts, String? payoutAccountLabel
});


@override $MoneyCopyWith<$Res> get available;@override $MoneyCopyWith<$Res> get pending;

}
/// @nodoc
class __$HostEarningsCopyWithImpl<$Res>
    implements _$HostEarningsCopyWith<$Res> {
  __$HostEarningsCopyWithImpl(this._self, this._then);

  final _HostEarnings _self;
  final $Res Function(_HostEarnings) _then;

/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? pending = null,Object? payouts = null,Object? payoutAccountLabel = freezed,}) {
  return _then(_HostEarnings(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as Money,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as Money,payouts: null == payouts ? _self._payouts : payouts // ignore: cast_nullable_to_non_nullable
as List<Payout>,payoutAccountLabel: freezed == payoutAccountLabel ? _self.payoutAccountLabel : payoutAccountLabel // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of HostEarnings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get available {
  
  return $MoneyCopyWith<$Res>(_self.available, (value) {
    return _then(_self.copyWith(available: value));
  });
}/// Create a copy of HostEarnings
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
