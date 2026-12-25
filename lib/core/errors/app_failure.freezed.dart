// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppFailure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AppFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure()';
}


}

/// @nodoc
class $AppFailureCopyWith<$Res>  {
$AppFailureCopyWith(AppFailure _, $Res Function(AppFailure) __);
}


/// Adds pattern-matching-related methods to [AppFailure].
extension AppFailurePatterns on AppFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OfflineFailure value)?  offline,TResult Function( TimeoutFailure value)?  timeout,TResult Function( CancelledFailure value)?  cancelled,TResult Function( UnauthorizedFailure value)?  unauthorized,TResult Function( ForbiddenFailure value)?  forbidden,TResult Function( NotFoundFailure value)?  notFound,TResult Function( ConflictFailure value)?  conflict,TResult Function( ValidationFailure value)?  validation,TResult Function( ServerFailure value)?  server,TResult Function( PermissionDeniedFailure value)?  permissionDenied,TResult Function( LocationDisabledFailure value)?  locationDisabled,TResult Function( UnsupportedFileFailure value)?  unsupportedFile,TResult Function( FileTooLargeFailure value)?  fileTooLarge,TResult Function( UnexpectedFailure value)?  unexpected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OfflineFailure() when offline != null:
return offline(_that);case TimeoutFailure() when timeout != null:
return timeout(_that);case CancelledFailure() when cancelled != null:
return cancelled(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case ForbiddenFailure() when forbidden != null:
return forbidden(_that);case NotFoundFailure() when notFound != null:
return notFound(_that);case ConflictFailure() when conflict != null:
return conflict(_that);case ValidationFailure() when validation != null:
return validation(_that);case ServerFailure() when server != null:
return server(_that);case PermissionDeniedFailure() when permissionDenied != null:
return permissionDenied(_that);case LocationDisabledFailure() when locationDisabled != null:
return locationDisabled(_that);case UnsupportedFileFailure() when unsupportedFile != null:
return unsupportedFile(_that);case FileTooLargeFailure() when fileTooLarge != null:
return fileTooLarge(_that);case UnexpectedFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OfflineFailure value)  offline,required TResult Function( TimeoutFailure value)  timeout,required TResult Function( CancelledFailure value)  cancelled,required TResult Function( UnauthorizedFailure value)  unauthorized,required TResult Function( ForbiddenFailure value)  forbidden,required TResult Function( NotFoundFailure value)  notFound,required TResult Function( ConflictFailure value)  conflict,required TResult Function( ValidationFailure value)  validation,required TResult Function( ServerFailure value)  server,required TResult Function( PermissionDeniedFailure value)  permissionDenied,required TResult Function( LocationDisabledFailure value)  locationDisabled,required TResult Function( UnsupportedFileFailure value)  unsupportedFile,required TResult Function( FileTooLargeFailure value)  fileTooLarge,required TResult Function( UnexpectedFailure value)  unexpected,}){
final _that = this;
switch (_that) {
case OfflineFailure():
return offline(_that);case TimeoutFailure():
return timeout(_that);case CancelledFailure():
return cancelled(_that);case UnauthorizedFailure():
return unauthorized(_that);case ForbiddenFailure():
return forbidden(_that);case NotFoundFailure():
return notFound(_that);case ConflictFailure():
return conflict(_that);case ValidationFailure():
return validation(_that);case ServerFailure():
return server(_that);case PermissionDeniedFailure():
return permissionDenied(_that);case LocationDisabledFailure():
return locationDisabled(_that);case UnsupportedFileFailure():
return unsupportedFile(_that);case FileTooLargeFailure():
return fileTooLarge(_that);case UnexpectedFailure():
return unexpected(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OfflineFailure value)?  offline,TResult? Function( TimeoutFailure value)?  timeout,TResult? Function( CancelledFailure value)?  cancelled,TResult? Function( UnauthorizedFailure value)?  unauthorized,TResult? Function( ForbiddenFailure value)?  forbidden,TResult? Function( NotFoundFailure value)?  notFound,TResult? Function( ConflictFailure value)?  conflict,TResult? Function( ValidationFailure value)?  validation,TResult? Function( ServerFailure value)?  server,TResult? Function( PermissionDeniedFailure value)?  permissionDenied,TResult? Function( LocationDisabledFailure value)?  locationDisabled,TResult? Function( UnsupportedFileFailure value)?  unsupportedFile,TResult? Function( FileTooLargeFailure value)?  fileTooLarge,TResult? Function( UnexpectedFailure value)?  unexpected,}){
final _that = this;
switch (_that) {
case OfflineFailure() when offline != null:
return offline(_that);case TimeoutFailure() when timeout != null:
return timeout(_that);case CancelledFailure() when cancelled != null:
return cancelled(_that);case UnauthorizedFailure() when unauthorized != null:
return unauthorized(_that);case ForbiddenFailure() when forbidden != null:
return forbidden(_that);case NotFoundFailure() when notFound != null:
return notFound(_that);case ConflictFailure() when conflict != null:
return conflict(_that);case ValidationFailure() when validation != null:
return validation(_that);case ServerFailure() when server != null:
return server(_that);case PermissionDeniedFailure() when permissionDenied != null:
return permissionDenied(_that);case LocationDisabledFailure() when locationDisabled != null:
return locationDisabled(_that);case UnsupportedFileFailure() when unsupportedFile != null:
return unsupportedFile(_that);case FileTooLargeFailure() when fileTooLarge != null:
return fileTooLarge(_that);case UnexpectedFailure() when unexpected != null:
return unexpected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  offline,TResult Function()?  timeout,TResult Function()?  cancelled,TResult Function()?  unauthorized,TResult Function()?  forbidden,TResult Function()?  notFound,TResult Function( String? code)?  conflict,TResult Function( String? code,  Map<String, String> fields)?  validation,TResult Function( int? status,  String? requestId)?  server,TResult Function( bool permanent)?  permissionDenied,TResult Function()?  locationDisabled,TResult Function()?  unsupportedFile,TResult Function( int maxBytes)?  fileTooLarge,TResult Function( Object? cause)?  unexpected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OfflineFailure() when offline != null:
return offline();case TimeoutFailure() when timeout != null:
return timeout();case CancelledFailure() when cancelled != null:
return cancelled();case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case ForbiddenFailure() when forbidden != null:
return forbidden();case NotFoundFailure() when notFound != null:
return notFound();case ConflictFailure() when conflict != null:
return conflict(_that.code);case ValidationFailure() when validation != null:
return validation(_that.code,_that.fields);case ServerFailure() when server != null:
return server(_that.status,_that.requestId);case PermissionDeniedFailure() when permissionDenied != null:
return permissionDenied(_that.permanent);case LocationDisabledFailure() when locationDisabled != null:
return locationDisabled();case UnsupportedFileFailure() when unsupportedFile != null:
return unsupportedFile();case FileTooLargeFailure() when fileTooLarge != null:
return fileTooLarge(_that.maxBytes);case UnexpectedFailure() when unexpected != null:
return unexpected(_that.cause);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  offline,required TResult Function()  timeout,required TResult Function()  cancelled,required TResult Function()  unauthorized,required TResult Function()  forbidden,required TResult Function()  notFound,required TResult Function( String? code)  conflict,required TResult Function( String? code,  Map<String, String> fields)  validation,required TResult Function( int? status,  String? requestId)  server,required TResult Function( bool permanent)  permissionDenied,required TResult Function()  locationDisabled,required TResult Function()  unsupportedFile,required TResult Function( int maxBytes)  fileTooLarge,required TResult Function( Object? cause)  unexpected,}) {final _that = this;
switch (_that) {
case OfflineFailure():
return offline();case TimeoutFailure():
return timeout();case CancelledFailure():
return cancelled();case UnauthorizedFailure():
return unauthorized();case ForbiddenFailure():
return forbidden();case NotFoundFailure():
return notFound();case ConflictFailure():
return conflict(_that.code);case ValidationFailure():
return validation(_that.code,_that.fields);case ServerFailure():
return server(_that.status,_that.requestId);case PermissionDeniedFailure():
return permissionDenied(_that.permanent);case LocationDisabledFailure():
return locationDisabled();case UnsupportedFileFailure():
return unsupportedFile();case FileTooLargeFailure():
return fileTooLarge(_that.maxBytes);case UnexpectedFailure():
return unexpected(_that.cause);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  offline,TResult? Function()?  timeout,TResult? Function()?  cancelled,TResult? Function()?  unauthorized,TResult? Function()?  forbidden,TResult? Function()?  notFound,TResult? Function( String? code)?  conflict,TResult? Function( String? code,  Map<String, String> fields)?  validation,TResult? Function( int? status,  String? requestId)?  server,TResult? Function( bool permanent)?  permissionDenied,TResult? Function()?  locationDisabled,TResult? Function()?  unsupportedFile,TResult? Function( int maxBytes)?  fileTooLarge,TResult? Function( Object? cause)?  unexpected,}) {final _that = this;
switch (_that) {
case OfflineFailure() when offline != null:
return offline();case TimeoutFailure() when timeout != null:
return timeout();case CancelledFailure() when cancelled != null:
return cancelled();case UnauthorizedFailure() when unauthorized != null:
return unauthorized();case ForbiddenFailure() when forbidden != null:
return forbidden();case NotFoundFailure() when notFound != null:
return notFound();case ConflictFailure() when conflict != null:
return conflict(_that.code);case ValidationFailure() when validation != null:
return validation(_that.code,_that.fields);case ServerFailure() when server != null:
return server(_that.status,_that.requestId);case PermissionDeniedFailure() when permissionDenied != null:
return permissionDenied(_that.permanent);case LocationDisabledFailure() when locationDisabled != null:
return locationDisabled();case UnsupportedFileFailure() when unsupportedFile != null:
return unsupportedFile();case FileTooLargeFailure() when fileTooLarge != null:
return fileTooLarge(_that.maxBytes);case UnexpectedFailure() when unexpected != null:
return unexpected(_that.cause);case _:
  return null;

}
}

}

/// @nodoc


class OfflineFailure implements AppFailure {
  const OfflineFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.offline()';
}


}




/// @nodoc


class TimeoutFailure implements AppFailure {
  const TimeoutFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeoutFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.timeout()';
}


}




/// @nodoc


class CancelledFailure implements AppFailure {
  const CancelledFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.cancelled()';
}


}




/// @nodoc


class UnauthorizedFailure implements AppFailure {
  const UnauthorizedFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnauthorizedFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.unauthorized()';
}


}




/// @nodoc


class ForbiddenFailure implements AppFailure {
  const ForbiddenFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ForbiddenFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.forbidden()';
}


}




/// @nodoc


class NotFoundFailure implements AppFailure {
  const NotFoundFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotFoundFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.notFound()';
}


}




/// @nodoc


class ConflictFailure implements AppFailure {
  const ConflictFailure({this.code});
  

 final  String? code;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConflictFailureCopyWith<ConflictFailure> get copyWith => _$ConflictFailureCopyWithImpl<ConflictFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConflictFailure&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'AppFailure.conflict(code: $code)';
}


}

/// @nodoc
abstract mixin class $ConflictFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $ConflictFailureCopyWith(ConflictFailure value, $Res Function(ConflictFailure) _then) = _$ConflictFailureCopyWithImpl;
@useResult
$Res call({
 String? code
});




}
/// @nodoc
class _$ConflictFailureCopyWithImpl<$Res>
    implements $ConflictFailureCopyWith<$Res> {
  _$ConflictFailureCopyWithImpl(this._self, this._then);

  final ConflictFailure _self;
  final $Res Function(ConflictFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = freezed,}) {
  return _then(ConflictFailure(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ValidationFailure implements AppFailure {
  const ValidationFailure({this.code,  Map<String, String> fields = const <String, String>{}}): _fields = fields;
  

 final  String? code;
 final  Map<String, String> _fields;
@JsonKey() Map<String, String> get fields {
  if (_fields is EqualUnmodifiableMapView) return _fields;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fields);
}


/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValidationFailureCopyWith<ValidationFailure> get copyWith => _$ValidationFailureCopyWithImpl<ValidationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidationFailure&&(identical(other.code, code) || other.code == code)&&const DeepCollectionEquality().equals(other.fields, _fields));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,const DeepCollectionEquality().hash(_fields));
}

@override
String toString() {
    return 'AppFailure.validation(code: $code, fields: $fields)';
}


}

/// @nodoc
abstract mixin class $ValidationFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $ValidationFailureCopyWith(ValidationFailure value, $Res Function(ValidationFailure) _then) = _$ValidationFailureCopyWithImpl;
@useResult
$Res call({
 String? code, Map<String, String> fields
});




}
/// @nodoc
class _$ValidationFailureCopyWithImpl<$Res>
    implements $ValidationFailureCopyWith<$Res> {
  _$ValidationFailureCopyWithImpl(this._self, this._then);

  final ValidationFailure _self;
  final $Res Function(ValidationFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = freezed,Object? fields = null,}) {
  return _then(ValidationFailure(
code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,fields: null == fields ? _self._fields : fields // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class ServerFailure implements AppFailure {
  const ServerFailure({this.status, this.requestId});
  

 final  int? status;
 final  String? requestId;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerFailureCopyWith<ServerFailure> get copyWith => _$ServerFailureCopyWithImpl<ServerFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFailure&&(identical(other.status, status) || other.status == status)&&(identical(other.requestId, requestId) || other.requestId == requestId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,requestId);
}

@override
String toString() {
    return 'AppFailure.server(status: $status, requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class $ServerFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $ServerFailureCopyWith(ServerFailure value, $Res Function(ServerFailure) _then) = _$ServerFailureCopyWithImpl;
@useResult
$Res call({
 int? status, String? requestId
});




}
/// @nodoc
class _$ServerFailureCopyWithImpl<$Res>
    implements $ServerFailureCopyWith<$Res> {
  _$ServerFailureCopyWithImpl(this._self, this._then);

  final ServerFailure _self;
  final $Res Function(ServerFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,Object? requestId = freezed,}) {
  return _then(ServerFailure(
status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class PermissionDeniedFailure implements AppFailure {
  const PermissionDeniedFailure({this.permanent = false});
  

@JsonKey() final  bool permanent;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PermissionDeniedFailureCopyWith<PermissionDeniedFailure> get copyWith => _$PermissionDeniedFailureCopyWithImpl<PermissionDeniedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionDeniedFailure&&(identical(other.permanent, permanent) || other.permanent == permanent));
}


@override
int get hashCode {
    return Object.hash(runtimeType,permanent);
}

@override
String toString() {
    return 'AppFailure.permissionDenied(permanent: $permanent)';
}


}

/// @nodoc
abstract mixin class $PermissionDeniedFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $PermissionDeniedFailureCopyWith(PermissionDeniedFailure value, $Res Function(PermissionDeniedFailure) _then) = _$PermissionDeniedFailureCopyWithImpl;
@useResult
$Res call({
 bool permanent
});




}
/// @nodoc
class _$PermissionDeniedFailureCopyWithImpl<$Res>
    implements $PermissionDeniedFailureCopyWith<$Res> {
  _$PermissionDeniedFailureCopyWithImpl(this._self, this._then);

  final PermissionDeniedFailure _self;
  final $Res Function(PermissionDeniedFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? permanent = null,}) {
  return _then(PermissionDeniedFailure(
permanent: null == permanent ? _self.permanent : permanent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LocationDisabledFailure implements AppFailure {
  const LocationDisabledFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationDisabledFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.locationDisabled()';
}


}




/// @nodoc


class UnsupportedFileFailure implements AppFailure {
  const UnsupportedFileFailure();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnsupportedFileFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AppFailure.unsupportedFile()';
}


}




/// @nodoc


class FileTooLargeFailure implements AppFailure {
  const FileTooLargeFailure({required this.maxBytes});
  

 final  int maxBytes;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileTooLargeFailureCopyWith<FileTooLargeFailure> get copyWith => _$FileTooLargeFailureCopyWithImpl<FileTooLargeFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FileTooLargeFailure&&(identical(other.maxBytes, maxBytes) || other.maxBytes == maxBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxBytes);
}

@override
String toString() {
    return 'AppFailure.fileTooLarge(maxBytes: $maxBytes)';
}


}

/// @nodoc
abstract mixin class $FileTooLargeFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $FileTooLargeFailureCopyWith(FileTooLargeFailure value, $Res Function(FileTooLargeFailure) _then) = _$FileTooLargeFailureCopyWithImpl;
@useResult
$Res call({
 int maxBytes
});




}
/// @nodoc
class _$FileTooLargeFailureCopyWithImpl<$Res>
    implements $FileTooLargeFailureCopyWith<$Res> {
  _$FileTooLargeFailureCopyWithImpl(this._self, this._then);

  final FileTooLargeFailure _self;
  final $Res Function(FileTooLargeFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxBytes = null,}) {
  return _then(FileTooLargeFailure(
maxBytes: null == maxBytes ? _self.maxBytes : maxBytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class UnexpectedFailure implements AppFailure {
  const UnexpectedFailure([this.cause]);
  

 final  Object? cause;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnexpectedFailureCopyWith<UnexpectedFailure> get copyWith => _$UnexpectedFailureCopyWithImpl<UnexpectedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnexpectedFailure&&const DeepCollectionEquality().equals(other.cause, cause));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(cause));
}

@override
String toString() {
    return 'AppFailure.unexpected(cause: $cause)';
}


}

/// @nodoc
abstract mixin class $UnexpectedFailureCopyWith<$Res> implements $AppFailureCopyWith<$Res> {
  factory $UnexpectedFailureCopyWith(UnexpectedFailure value, $Res Function(UnexpectedFailure) _then) = _$UnexpectedFailureCopyWithImpl;
@useResult
$Res call({
 Object? cause
});




}
/// @nodoc
class _$UnexpectedFailureCopyWithImpl<$Res>
    implements $UnexpectedFailureCopyWith<$Res> {
  _$UnexpectedFailureCopyWithImpl(this._self, this._then);

  final UnexpectedFailure _self;
  final $Res Function(UnexpectedFailure) _then;

/// Create a copy of AppFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cause = freezed,}) {
  return _then(UnexpectedFailure(
freezed == cause ? _self.cause : cause ,
  ));
}


}

// dart format on
