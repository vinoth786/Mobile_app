// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cancellation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CancellationQuote {

 Money get refundAmount; Money get fee;
/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationQuoteCopyWith<CancellationQuote> get copyWith => _$CancellationQuoteCopyWithImpl<CancellationQuote>(this as CancellationQuote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CancellationQuote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationQuote&&(identical(other.refundAmount, _this.refundAmount) || other.refundAmount == _this.refundAmount)&&(identical(other.fee, _this.fee) || other.fee == _this.fee));
}


@override
int get hashCode {
  final _this = this as CancellationQuote;
  return Object.hash(runtimeType,_this.refundAmount,_this.fee);
}

@override
String toString() {
  final _this = this as CancellationQuote;
  return 'CancellationQuote(refundAmount: ${_this.refundAmount}, fee: ${_this.fee})';
}


}

/// @nodoc
abstract mixin class $CancellationQuoteCopyWith<$Res>  {
  factory $CancellationQuoteCopyWith(CancellationQuote value, $Res Function(CancellationQuote) _then) = _$CancellationQuoteCopyWithImpl;
@useResult
$Res call({
 Money refundAmount, Money fee
});


$MoneyCopyWith<$Res> get refundAmount;$MoneyCopyWith<$Res> get fee;

}
/// @nodoc
class _$CancellationQuoteCopyWithImpl<$Res>
    implements $CancellationQuoteCopyWith<$Res> {
  _$CancellationQuoteCopyWithImpl(this._self, this._then);

  final CancellationQuote _self;
  final $Res Function(CancellationQuote) _then;

/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? refundAmount = null,Object? fee = null,}) {
  return _then(CancellationQuote(
refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as Money,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get refundAmount {
  
  return $MoneyCopyWith<$Res>(_self.refundAmount, (value) {
    return _then(_self.copyWith(refundAmount: value));
  });
}/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get fee {
  
  return $MoneyCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}
}


/// Adds pattern-matching-related methods to [CancellationQuote].
extension CancellationQuotePatterns on CancellationQuote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationQuote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationQuote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationQuote value)  $default,){
final _that = this;
switch (_that) {
case _CancellationQuote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationQuote value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationQuote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money refundAmount,  Money fee)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationQuote() when $default != null:
return $default(_that.refundAmount,_that.fee);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money refundAmount,  Money fee)  $default,) {final _that = this;
switch (_that) {
case _CancellationQuote():
return $default(_that.refundAmount,_that.fee);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money refundAmount,  Money fee)?  $default,) {final _that = this;
switch (_that) {
case _CancellationQuote() when $default != null:
return $default(_that.refundAmount,_that.fee);case _:
  return null;

}
}

}

/// @nodoc


class _CancellationQuote implements CancellationQuote {
  const _CancellationQuote({required this.refundAmount, required this.fee});
  

@override final  Money refundAmount;
@override final  Money fee;

/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationQuoteCopyWith<_CancellationQuote> get copyWith => __$CancellationQuoteCopyWithImpl<_CancellationQuote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationQuote&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.fee, fee) || other.fee == fee));
}


@override
int get hashCode {
    return Object.hash(runtimeType,refundAmount,fee);
}

@override
String toString() {
    return 'CancellationQuote(refundAmount: $refundAmount, fee: $fee)';
}


}

/// @nodoc
abstract mixin class _$CancellationQuoteCopyWith<$Res> implements $CancellationQuoteCopyWith<$Res> {
  factory _$CancellationQuoteCopyWith(_CancellationQuote value, $Res Function(_CancellationQuote) _then) = __$CancellationQuoteCopyWithImpl;
@override @useResult
$Res call({
 Money refundAmount, Money fee
});


@override $MoneyCopyWith<$Res> get refundAmount;@override $MoneyCopyWith<$Res> get fee;

}
/// @nodoc
class __$CancellationQuoteCopyWithImpl<$Res>
    implements _$CancellationQuoteCopyWith<$Res> {
  __$CancellationQuoteCopyWithImpl(this._self, this._then);

  final _CancellationQuote _self;
  final $Res Function(_CancellationQuote) _then;

/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? refundAmount = null,Object? fee = null,}) {
  return _then(_CancellationQuote(
refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as Money,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get refundAmount {
  
  return $MoneyCopyWith<$Res>(_self.refundAmount, (value) {
    return _then(_self.copyWith(refundAmount: value));
  });
}/// Create a copy of CancellationQuote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get fee {
  
  return $MoneyCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}
}


/// @nodoc
mixin _$CancellationQuoteDto {

 Money get refundAmount; Money get fee;
/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CancellationQuoteDtoCopyWith<CancellationQuoteDto> get copyWith => _$CancellationQuoteDtoCopyWithImpl<CancellationQuoteDto>(this as CancellationQuoteDto, _$identity);

  /// Serializes this CancellationQuoteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CancellationQuoteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancellationQuoteDto&&(identical(other.refundAmount, _this.refundAmount) || other.refundAmount == _this.refundAmount)&&(identical(other.fee, _this.fee) || other.fee == _this.fee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CancellationQuoteDto;
  return Object.hash(runtimeType,_this.refundAmount,_this.fee);
}

@override
String toString() {
  final _this = this as CancellationQuoteDto;
  return 'CancellationQuoteDto(refundAmount: ${_this.refundAmount}, fee: ${_this.fee})';
}


}

/// @nodoc
abstract mixin class $CancellationQuoteDtoCopyWith<$Res>  {
  factory $CancellationQuoteDtoCopyWith(CancellationQuoteDto value, $Res Function(CancellationQuoteDto) _then) = _$CancellationQuoteDtoCopyWithImpl;
@useResult
$Res call({
 Money refundAmount, Money fee
});


$MoneyCopyWith<$Res> get refundAmount;$MoneyCopyWith<$Res> get fee;

}
/// @nodoc
class _$CancellationQuoteDtoCopyWithImpl<$Res>
    implements $CancellationQuoteDtoCopyWith<$Res> {
  _$CancellationQuoteDtoCopyWithImpl(this._self, this._then);

  final CancellationQuoteDto _self;
  final $Res Function(CancellationQuoteDto) _then;

/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? refundAmount = null,Object? fee = null,}) {
  return _then(CancellationQuoteDto(
refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as Money,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get refundAmount {
  
  return $MoneyCopyWith<$Res>(_self.refundAmount, (value) {
    return _then(_self.copyWith(refundAmount: value));
  });
}/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get fee {
  
  return $MoneyCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}
}


/// Adds pattern-matching-related methods to [CancellationQuoteDto].
extension CancellationQuoteDtoPatterns on CancellationQuoteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CancellationQuoteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CancellationQuoteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CancellationQuoteDto value)  $default,){
final _that = this;
switch (_that) {
case _CancellationQuoteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CancellationQuoteDto value)?  $default,){
final _that = this;
switch (_that) {
case _CancellationQuoteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Money refundAmount,  Money fee)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CancellationQuoteDto() when $default != null:
return $default(_that.refundAmount,_that.fee);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Money refundAmount,  Money fee)  $default,) {final _that = this;
switch (_that) {
case _CancellationQuoteDto():
return $default(_that.refundAmount,_that.fee);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Money refundAmount,  Money fee)?  $default,) {final _that = this;
switch (_that) {
case _CancellationQuoteDto() when $default != null:
return $default(_that.refundAmount,_that.fee);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CancellationQuoteDto extends CancellationQuoteDto {
  const _CancellationQuoteDto({required this.refundAmount, required this.fee}): super._();
  factory _CancellationQuoteDto.fromJson(Map<String, dynamic> json) => _$CancellationQuoteDtoFromJson(json);

@override final  Money refundAmount;
@override final  Money fee;

/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CancellationQuoteDtoCopyWith<_CancellationQuoteDto> get copyWith => __$CancellationQuoteDtoCopyWithImpl<_CancellationQuoteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CancellationQuoteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancellationQuoteDto&&(identical(other.refundAmount, refundAmount) || other.refundAmount == refundAmount)&&(identical(other.fee, fee) || other.fee == fee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,refundAmount,fee);
}

@override
String toString() {
    return 'CancellationQuoteDto(refundAmount: $refundAmount, fee: $fee)';
}


}

/// @nodoc
abstract mixin class _$CancellationQuoteDtoCopyWith<$Res> implements $CancellationQuoteDtoCopyWith<$Res> {
  factory _$CancellationQuoteDtoCopyWith(_CancellationQuoteDto value, $Res Function(_CancellationQuoteDto) _then) = __$CancellationQuoteDtoCopyWithImpl;
@override @useResult
$Res call({
 Money refundAmount, Money fee
});


@override $MoneyCopyWith<$Res> get refundAmount;@override $MoneyCopyWith<$Res> get fee;

}
/// @nodoc
class __$CancellationQuoteDtoCopyWithImpl<$Res>
    implements _$CancellationQuoteDtoCopyWith<$Res> {
  __$CancellationQuoteDtoCopyWithImpl(this._self, this._then);

  final _CancellationQuoteDto _self;
  final $Res Function(_CancellationQuoteDto) _then;

/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? refundAmount = null,Object? fee = null,}) {
  return _then(_CancellationQuoteDto(
refundAmount: null == refundAmount ? _self.refundAmount : refundAmount // ignore: cast_nullable_to_non_nullable
as Money,fee: null == fee ? _self.fee : fee // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get refundAmount {
  
  return $MoneyCopyWith<$Res>(_self.refundAmount, (value) {
    return _then(_self.copyWith(refundAmount: value));
  });
}/// Create a copy of CancellationQuoteDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get fee {
  
  return $MoneyCopyWith<$Res>(_self.fee, (value) {
    return _then(_self.copyWith(fee: value));
  });
}
}

// dart format on
