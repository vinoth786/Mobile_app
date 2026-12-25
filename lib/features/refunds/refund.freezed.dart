// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'refund.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Refund {

 Money get amount; RefundStatus get status; DateTime? get expectedBy;
/// Create a copy of Refund
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefundCopyWith<Refund> get copyWith => _$RefundCopyWithImpl<Refund>(this as Refund, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Refund;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Refund&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expectedBy, _this.expectedBy) || other.expectedBy == _this.expectedBy));
}


@override
int get hashCode {
  final _this = this as Refund;
  return Object.hash(runtimeType,_this.amount,_this.status,_this.expectedBy);
}

@override
String toString() {
  final _this = this as Refund;
  return 'Refund(amount: ${_this.amount}, status: ${_this.status}, expectedBy: ${_this.expectedBy})';
}


}

/// @nodoc
abstract mixin class $RefundCopyWith<$Res>  {
  factory $RefundCopyWith(Refund value, $Res Function(Refund) _then) = _$RefundCopyWithImpl;
@useResult
$Res call({
 Money amount, RefundStatus status, DateTime? expectedBy
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$RefundCopyWithImpl<$Res>
    implements $RefundCopyWith<$Res> {
  _$RefundCopyWithImpl(this._self, this._then);

  final Refund _self;
  final $Res Function(Refund) _then;

/// Create a copy of Refund
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? status = null,Object? expectedBy = freezed,}) {
  return _then(Refund(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,expectedBy: freezed == expectedBy ? _self.expectedBy : expectedBy // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Refund
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [Refund].
extension RefundPatterns on Refund {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Refund value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Refund() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Refund value)  $default,){
final _that = this;
switch (_that) {
case _Refund():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Refund value)?  $default,){
final _that = this;
switch (_that) {
case _Refund() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money amount,  RefundStatus status,  DateTime? expectedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Refund() when $default != null:
return $default(_that.amount,_that.status,_that.expectedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money amount,  RefundStatus status,  DateTime? expectedBy)  $default,) {final _that = this;
switch (_that) {
case _Refund():
return $default(_that.amount,_that.status,_that.expectedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money amount,  RefundStatus status,  DateTime? expectedBy)?  $default,) {final _that = this;
switch (_that) {
case _Refund() when $default != null:
return $default(_that.amount,_that.status,_that.expectedBy);case _:
  return null;

}
}

}

/// @nodoc


class _Refund implements Refund {
  const _Refund({required this.amount, required this.status, this.expectedBy});
  

@override final  Money amount;
@override final  RefundStatus status;
@override final  DateTime? expectedBy;

/// Create a copy of Refund
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefundCopyWith<_Refund> get copyWith => __$RefundCopyWithImpl<_Refund>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refund&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.expectedBy, expectedBy) || other.expectedBy == expectedBy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,amount,status,expectedBy);
}

@override
String toString() {
    return 'Refund(amount: $amount, status: $status, expectedBy: $expectedBy)';
}


}

/// @nodoc
abstract mixin class _$RefundCopyWith<$Res> implements $RefundCopyWith<$Res> {
  factory _$RefundCopyWith(_Refund value, $Res Function(_Refund) _then) = __$RefundCopyWithImpl;
@override @useResult
$Res call({
 Money amount, RefundStatus status, DateTime? expectedBy
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$RefundCopyWithImpl<$Res>
    implements _$RefundCopyWith<$Res> {
  __$RefundCopyWithImpl(this._self, this._then);

  final _Refund _self;
  final $Res Function(_Refund) _then;

/// Create a copy of Refund
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? status = null,Object? expectedBy = freezed,}) {
  return _then(_Refund(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RefundStatus,expectedBy: freezed == expectedBy ? _self.expectedBy : expectedBy // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Refund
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
mixin _$RefundDto {

 Money get amount; String get status;@DateOnlyConverter() DateTime? get expectedBy;
/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefundDtoCopyWith<RefundDto> get copyWith => _$RefundDtoCopyWithImpl<RefundDto>(this as RefundDto, _$identity);

  /// Serializes this RefundDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RefundDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefundDto&&(identical(other.amount, _this.amount) || other.amount == _this.amount)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.expectedBy, _this.expectedBy) || other.expectedBy == _this.expectedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RefundDto;
  return Object.hash(runtimeType,_this.amount,_this.status,_this.expectedBy);
}

@override
String toString() {
  final _this = this as RefundDto;
  return 'RefundDto(amount: ${_this.amount}, status: ${_this.status}, expectedBy: ${_this.expectedBy})';
}


}

/// @nodoc
abstract mixin class $RefundDtoCopyWith<$Res>  {
  factory $RefundDtoCopyWith(RefundDto value, $Res Function(RefundDto) _then) = _$RefundDtoCopyWithImpl;
@useResult
$Res call({
 Money amount, String status,@DateOnlyConverter() DateTime? expectedBy
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$RefundDtoCopyWithImpl<$Res>
    implements $RefundDtoCopyWith<$Res> {
  _$RefundDtoCopyWithImpl(this._self, this._then);

  final RefundDto _self;
  final $Res Function(RefundDto) _then;

/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? amount = null,Object? status = null,Object? expectedBy = freezed,}) {
  return _then(RefundDto(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expectedBy: freezed == expectedBy ? _self.expectedBy : expectedBy // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [RefundDto].
extension RefundDtoPatterns on RefundDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RefundDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefundDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RefundDto value)  $default,){
final _that = this;
switch (_that) {
case _RefundDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RefundDto value)?  $default,){
final _that = this;
switch (_that) {
case _RefundDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money amount,  String status, @DateOnlyConverter()  DateTime? expectedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefundDto() when $default != null:
return $default(_that.amount,_that.status,_that.expectedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money amount,  String status, @DateOnlyConverter()  DateTime? expectedBy)  $default,) {final _that = this;
switch (_that) {
case _RefundDto():
return $default(_that.amount,_that.status,_that.expectedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money amount,  String status, @DateOnlyConverter()  DateTime? expectedBy)?  $default,) {final _that = this;
switch (_that) {
case _RefundDto() when $default != null:
return $default(_that.amount,_that.status,_that.expectedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RefundDto extends RefundDto {
  const _RefundDto({required this.amount, required this.status, @DateOnlyConverter() this.expectedBy}): super._();
  factory _RefundDto.fromJson(Map<String, dynamic> json) => _$RefundDtoFromJson(json);

@override final  Money amount;
@override final  String status;
@override@DateOnlyConverter() final  DateTime? expectedBy;

/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefundDtoCopyWith<_RefundDto> get copyWith => __$RefundDtoCopyWithImpl<_RefundDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RefundDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefundDto&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.expectedBy, expectedBy) || other.expectedBy == expectedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,amount,status,expectedBy);
}

@override
String toString() {
    return 'RefundDto(amount: $amount, status: $status, expectedBy: $expectedBy)';
}


}

/// @nodoc
abstract mixin class _$RefundDtoCopyWith<$Res> implements $RefundDtoCopyWith<$Res> {
  factory _$RefundDtoCopyWith(_RefundDto value, $Res Function(_RefundDto) _then) = __$RefundDtoCopyWithImpl;
@override @useResult
$Res call({
 Money amount, String status,@DateOnlyConverter() DateTime? expectedBy
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$RefundDtoCopyWithImpl<$Res>
    implements _$RefundDtoCopyWith<$Res> {
  __$RefundDtoCopyWithImpl(this._self, this._then);

  final _RefundDto _self;
  final $Res Function(_RefundDto) _then;

/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? status = null,Object? expectedBy = freezed,}) {
  return _then(_RefundDto(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,expectedBy: freezed == expectedBy ? _self.expectedBy : expectedBy // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of RefundDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}

// dart format on
