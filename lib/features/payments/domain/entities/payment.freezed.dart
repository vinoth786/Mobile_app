// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Payment {

 String get id; String get bookingId; PaymentStatus get status;/// Id of the gateway that has to handle this payment.
 String get provider; String get providerOrderId;/// Publishable key. Provider secrets never reach the app.
 String get publicKey; Money get amount;
/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaymentCopyWith<Payment> get copyWith => _$PaymentCopyWithImpl<Payment>(this as Payment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Payment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Payment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.bookingId, _this.bookingId) || other.bookingId == _this.bookingId)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.provider, _this.provider) || other.provider == _this.provider)&&(identical(other.providerOrderId, _this.providerOrderId) || other.providerOrderId == _this.providerOrderId)&&(identical(other.publicKey, _this.publicKey) || other.publicKey == _this.publicKey)&&(identical(other.amount, _this.amount) || other.amount == _this.amount));
}


@override
int get hashCode {
  final _this = this as Payment;
  return Object.hash(runtimeType,_this.id,_this.bookingId,_this.status,_this.provider,_this.providerOrderId,_this.publicKey,_this.amount);
}

@override
String toString() {
  final _this = this as Payment;
  return 'Payment(id: ${_this.id}, bookingId: ${_this.bookingId}, status: ${_this.status}, provider: ${_this.provider}, providerOrderId: ${_this.providerOrderId}, publicKey: ${_this.publicKey}, amount: ${_this.amount})';
}


}

/// @nodoc
abstract mixin class $PaymentCopyWith<$Res>  {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) _then) = _$PaymentCopyWithImpl;
@useResult
$Res call({
 String id, String bookingId, PaymentStatus status, String provider, String providerOrderId, String publicKey, Money amount
});


$MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class _$PaymentCopyWithImpl<$Res>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._self, this._then);

  final Payment _self;
  final $Res Function(Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? status = null,Object? provider = null,Object? providerOrderId = null,Object? publicKey = null,Object? amount = null,}) {
  return _then(Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,providerOrderId: null == providerOrderId ? _self.providerOrderId : providerOrderId // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}
/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get amount {
  
  return $MoneyCopyWith<$Res>(_self.amount, (value) {
    return _then(_self.copyWith(amount: value));
  });
}
}


/// Adds pattern-matching-related methods to [Payment].
extension PaymentPatterns on Payment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Payment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Payment value)  $default,){
final _that = this;
switch (_that) {
case _Payment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Payment value)?  $default,){
final _that = this;
switch (_that) {
case _Payment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String bookingId,  PaymentStatus status,  String provider,  String providerOrderId,  String publicKey,  Money amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.bookingId,_that.status,_that.provider,_that.providerOrderId,_that.publicKey,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String bookingId,  PaymentStatus status,  String provider,  String providerOrderId,  String publicKey,  Money amount)  $default,) {final _that = this;
switch (_that) {
case _Payment():
return $default(_that.id,_that.bookingId,_that.status,_that.provider,_that.providerOrderId,_that.publicKey,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String bookingId,  PaymentStatus status,  String provider,  String providerOrderId,  String publicKey,  Money amount)?  $default,) {final _that = this;
switch (_that) {
case _Payment() when $default != null:
return $default(_that.id,_that.bookingId,_that.status,_that.provider,_that.providerOrderId,_that.publicKey,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class _Payment implements Payment {
  const _Payment({required this.id, required this.bookingId, required this.status, required this.provider, required this.providerOrderId, required this.publicKey, required this.amount});
  

@override final  String id;
@override final  String bookingId;
@override final  PaymentStatus status;
/// Id of the gateway that has to handle this payment.
@override final  String provider;
@override final  String providerOrderId;
/// Publishable key. Provider secrets never reach the app.
@override final  String publicKey;
@override final  Money amount;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentCopyWith<_Payment> get copyWith => __$PaymentCopyWithImpl<_Payment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Payment&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.status, status) || other.status == status)&&(identical(other.provider, provider) || other.provider == provider)&&(identical(other.providerOrderId, providerOrderId) || other.providerOrderId == providerOrderId)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,bookingId,status,provider,providerOrderId,publicKey,amount);
}

@override
String toString() {
    return 'Payment(id: $id, bookingId: $bookingId, status: $status, provider: $provider, providerOrderId: $providerOrderId, publicKey: $publicKey, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$PaymentCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$PaymentCopyWith(_Payment value, $Res Function(_Payment) _then) = __$PaymentCopyWithImpl;
@override @useResult
$Res call({
 String id, String bookingId, PaymentStatus status, String provider, String providerOrderId, String publicKey, Money amount
});


@override $MoneyCopyWith<$Res> get amount;

}
/// @nodoc
class __$PaymentCopyWithImpl<$Res>
    implements _$PaymentCopyWith<$Res> {
  __$PaymentCopyWithImpl(this._self, this._then);

  final _Payment _self;
  final $Res Function(_Payment) _then;

/// Create a copy of Payment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? status = null,Object? provider = null,Object? providerOrderId = null,Object? publicKey = null,Object? amount = null,}) {
  return _then(_Payment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PaymentStatus,provider: null == provider ? _self.provider : provider // ignore: cast_nullable_to_non_nullable
as String,providerOrderId: null == providerOrderId ? _self.providerOrderId : providerOrderId // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as Money,
  ));
}

/// Create a copy of Payment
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
mixin _$GatewayResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GatewayResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GatewayResult()';
}


}

/// @nodoc
class $GatewayResultCopyWith<$Res>  {
$GatewayResultCopyWith(GatewayResult _, $Res Function(GatewayResult) __);
}


/// Adds pattern-matching-related methods to [GatewayResult].
extension GatewayResultPatterns on GatewayResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GatewaySubmitted value)?  submitted,TResult Function( GatewayCancelled value)?  cancelled,TResult Function( GatewayFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GatewaySubmitted() when submitted != null:
return submitted(_that);case GatewayCancelled() when cancelled != null:
return cancelled(_that);case GatewayFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GatewaySubmitted value)  submitted,required TResult Function( GatewayCancelled value)  cancelled,required TResult Function( GatewayFailed value)  failed,}){
final _that = this;
switch (_that) {
case GatewaySubmitted():
return submitted(_that);case GatewayCancelled():
return cancelled(_that);case GatewayFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GatewaySubmitted value)?  submitted,TResult? Function( GatewayCancelled value)?  cancelled,TResult? Function( GatewayFailed value)?  failed,}){
final _that = this;
switch (_that) {
case GatewaySubmitted() when submitted != null:
return submitted(_that);case GatewayCancelled() when cancelled != null:
return cancelled(_that);case GatewayFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Map<String, String> payload)?  submitted,TResult Function()?  cancelled,TResult Function( String code)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GatewaySubmitted() when submitted != null:
return submitted(_that.payload);case GatewayCancelled() when cancelled != null:
return cancelled();case GatewayFailed() when failed != null:
return failed(_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Map<String, String> payload)  submitted,required TResult Function()  cancelled,required TResult Function( String code)  failed,}) {final _that = this;
switch (_that) {
case GatewaySubmitted():
return submitted(_that.payload);case GatewayCancelled():
return cancelled();case GatewayFailed():
return failed(_that.code);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Map<String, String> payload)?  submitted,TResult? Function()?  cancelled,TResult? Function( String code)?  failed,}) {final _that = this;
switch (_that) {
case GatewaySubmitted() when submitted != null:
return submitted(_that.payload);case GatewayCancelled() when cancelled != null:
return cancelled();case GatewayFailed() when failed != null:
return failed(_that.code);case _:
  return null;

}
}

}

/// @nodoc


class GatewaySubmitted implements GatewayResult {
  const GatewaySubmitted( Map<String, String> payload): _payload = payload;
  

 final  Map<String, String> _payload;
 Map<String, String> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}


/// Create a copy of GatewayResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GatewaySubmittedCopyWith<GatewaySubmitted> get copyWith => _$GatewaySubmittedCopyWithImpl<GatewaySubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GatewaySubmitted&&const DeepCollectionEquality().equals(other.payload, _payload));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_payload));
}

@override
String toString() {
    return 'GatewayResult.submitted(payload: $payload)';
}


}

/// @nodoc
abstract mixin class $GatewaySubmittedCopyWith<$Res> implements $GatewayResultCopyWith<$Res> {
  factory $GatewaySubmittedCopyWith(GatewaySubmitted value, $Res Function(GatewaySubmitted) _then) = _$GatewaySubmittedCopyWithImpl;
@useResult
$Res call({
 Map<String, String> payload
});




}
/// @nodoc
class _$GatewaySubmittedCopyWithImpl<$Res>
    implements $GatewaySubmittedCopyWith<$Res> {
  _$GatewaySubmittedCopyWithImpl(this._self, this._then);

  final GatewaySubmitted _self;
  final $Res Function(GatewaySubmitted) _then;

/// Create a copy of GatewayResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = null,}) {
  return _then(GatewaySubmitted(
null == payload ? _self._payload : payload // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc


class GatewayCancelled implements GatewayResult {
  const GatewayCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GatewayCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'GatewayResult.cancelled()';
}


}




/// @nodoc


class GatewayFailed implements GatewayResult {
  const GatewayFailed(this.code);
  

 final  String code;

/// Create a copy of GatewayResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GatewayFailedCopyWith<GatewayFailed> get copyWith => _$GatewayFailedCopyWithImpl<GatewayFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is GatewayFailed&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'GatewayResult.failed(code: $code)';
}


}

/// @nodoc
abstract mixin class $GatewayFailedCopyWith<$Res> implements $GatewayResultCopyWith<$Res> {
  factory $GatewayFailedCopyWith(GatewayFailed value, $Res Function(GatewayFailed) _then) = _$GatewayFailedCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$GatewayFailedCopyWithImpl<$Res>
    implements $GatewayFailedCopyWith<$Res> {
  _$GatewayFailedCopyWithImpl(this._self, this._then);

  final GatewayFailed _self;
  final $Res Function(GatewayFailed) _then;

/// Create a copy of GatewayResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(GatewayFailed(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
