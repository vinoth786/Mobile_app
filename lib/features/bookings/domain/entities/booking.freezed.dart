// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StayPeriod {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StayPeriod);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'StayPeriod()';
}


}

/// @nodoc
class $StayPeriodCopyWith<$Res>  {
$StayPeriodCopyWith(StayPeriod _, $Res Function(StayPeriod) __);
}


/// Adds pattern-matching-related methods to [StayPeriod].
extension StayPeriodPatterns on StayPeriod {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( OvernightStay value)?  overnight,TResult Function( HourlyStay value)?  hourly,required TResult orElse(),}){
final _that = this;
switch (_that) {
case OvernightStay() when overnight != null:
return overnight(_that);case HourlyStay() when hourly != null:
return hourly(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( OvernightStay value)  overnight,required TResult Function( HourlyStay value)  hourly,}){
final _that = this;
switch (_that) {
case OvernightStay():
return overnight(_that);case HourlyStay():
return hourly(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( OvernightStay value)?  overnight,TResult? Function( HourlyStay value)?  hourly,}){
final _that = this;
switch (_that) {
case OvernightStay() when overnight != null:
return overnight(_that);case HourlyStay() when hourly != null:
return hourly(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime checkIn,  DateTime checkOut)?  overnight,TResult Function( String slotId,  DateTime start,  DateTime end)?  hourly,required TResult orElse(),}) {final _that = this;
switch (_that) {
case OvernightStay() when overnight != null:
return overnight(_that.checkIn,_that.checkOut);case HourlyStay() when hourly != null:
return hourly(_that.slotId,_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime checkIn,  DateTime checkOut)  overnight,required TResult Function( String slotId,  DateTime start,  DateTime end)  hourly,}) {final _that = this;
switch (_that) {
case OvernightStay():
return overnight(_that.checkIn,_that.checkOut);case HourlyStay():
return hourly(_that.slotId,_that.start,_that.end);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime checkIn,  DateTime checkOut)?  overnight,TResult? Function( String slotId,  DateTime start,  DateTime end)?  hourly,}) {final _that = this;
switch (_that) {
case OvernightStay() when overnight != null:
return overnight(_that.checkIn,_that.checkOut);case HourlyStay() when hourly != null:
return hourly(_that.slotId,_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class OvernightStay implements StayPeriod {
  const OvernightStay({required this.checkIn, required this.checkOut});
  

 final  DateTime checkIn;
 final  DateTime checkOut;

/// Create a copy of StayPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OvernightStayCopyWith<OvernightStay> get copyWith => _$OvernightStayCopyWithImpl<OvernightStay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OvernightStay&&(identical(other.checkIn, checkIn) || other.checkIn == checkIn)&&(identical(other.checkOut, checkOut) || other.checkOut == checkOut));
}


@override
int get hashCode {
    return Object.hash(runtimeType,checkIn,checkOut);
}

@override
String toString() {
    return 'StayPeriod.overnight(checkIn: $checkIn, checkOut: $checkOut)';
}


}

/// @nodoc
abstract mixin class $OvernightStayCopyWith<$Res> implements $StayPeriodCopyWith<$Res> {
  factory $OvernightStayCopyWith(OvernightStay value, $Res Function(OvernightStay) _then) = _$OvernightStayCopyWithImpl;
@useResult
$Res call({
 DateTime checkIn, DateTime checkOut
});




}
/// @nodoc
class _$OvernightStayCopyWithImpl<$Res>
    implements $OvernightStayCopyWith<$Res> {
  _$OvernightStayCopyWithImpl(this._self, this._then);

  final OvernightStay _self;
  final $Res Function(OvernightStay) _then;

/// Create a copy of StayPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? checkIn = null,Object? checkOut = null,}) {
  return _then(OvernightStay(
checkIn: null == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime,checkOut: null == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class HourlyStay implements StayPeriod {
  const HourlyStay({required this.slotId, required this.start, required this.end});
  

 final  String slotId;
 final  DateTime start;
 final  DateTime end;

/// Create a copy of StayPeriod
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HourlyStayCopyWith<HourlyStay> get copyWith => _$HourlyStayCopyWithImpl<HourlyStay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HourlyStay&&(identical(other.slotId, slotId) || other.slotId == slotId)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode {
    return Object.hash(runtimeType,slotId,start,end);
}

@override
String toString() {
    return 'StayPeriod.hourly(slotId: $slotId, start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $HourlyStayCopyWith<$Res> implements $StayPeriodCopyWith<$Res> {
  factory $HourlyStayCopyWith(HourlyStay value, $Res Function(HourlyStay) _then) = _$HourlyStayCopyWithImpl;
@useResult
$Res call({
 String slotId, DateTime start, DateTime end
});




}
/// @nodoc
class _$HourlyStayCopyWithImpl<$Res>
    implements $HourlyStayCopyWith<$Res> {
  _$HourlyStayCopyWithImpl(this._self, this._then);

  final HourlyStay _self;
  final $Res Function(HourlyStay) _then;

/// Create a copy of StayPeriod
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slotId = null,Object? start = null,Object? end = null,}) {
  return _then(HourlyStay(
slotId: null == slotId ? _self.slotId : slotId // ignore: cast_nullable_to_non_nullable
as String,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$BookingDraft {

 String get propertyId; String get roomId; StayPeriod get stay; int get guests; int get rooms;
/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingDraftCopyWith<BookingDraft> get copyWith => _$BookingDraftCopyWithImpl<BookingDraft>(this as BookingDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingDraft&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.roomId, _this.roomId) || other.roomId == _this.roomId)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&(identical(other.guests, _this.guests) || other.guests == _this.guests)&&(identical(other.rooms, _this.rooms) || other.rooms == _this.rooms));
}


@override
int get hashCode {
  final _this = this as BookingDraft;
  return Object.hash(runtimeType,_this.propertyId,_this.roomId,_this.stay,_this.guests,_this.rooms);
}

@override
String toString() {
  final _this = this as BookingDraft;
  return 'BookingDraft(propertyId: ${_this.propertyId}, roomId: ${_this.roomId}, stay: ${_this.stay}, guests: ${_this.guests}, rooms: ${_this.rooms})';
}


}

/// @nodoc
abstract mixin class $BookingDraftCopyWith<$Res>  {
  factory $BookingDraftCopyWith(BookingDraft value, $Res Function(BookingDraft) _then) = _$BookingDraftCopyWithImpl;
@useResult
$Res call({
 String propertyId, String roomId, StayPeriod stay, int guests, int rooms
});


$StayPeriodCopyWith<$Res> get stay;

}
/// @nodoc
class _$BookingDraftCopyWithImpl<$Res>
    implements $BookingDraftCopyWith<$Res> {
  _$BookingDraftCopyWithImpl(this._self, this._then);

  final BookingDraft _self;
  final $Res Function(BookingDraft) _then;

/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? propertyId = null,Object? roomId = null,Object? stay = null,Object? guests = null,Object? rooms = null,}) {
  return _then(BookingDraft(
propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriod,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodCopyWith<$Res> get stay {
  
  return $StayPeriodCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingDraft].
extension BookingDraftPatterns on BookingDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingDraft value)  $default,){
final _that = this;
switch (_that) {
case _BookingDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingDraft value)?  $default,){
final _that = this;
switch (_that) {
case _BookingDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String propertyId,  String roomId,  StayPeriod stay,  int guests,  int rooms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingDraft() when $default != null:
return $default(_that.propertyId,_that.roomId,_that.stay,_that.guests,_that.rooms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String propertyId,  String roomId,  StayPeriod stay,  int guests,  int rooms)  $default,) {final _that = this;
switch (_that) {
case _BookingDraft():
return $default(_that.propertyId,_that.roomId,_that.stay,_that.guests,_that.rooms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String propertyId,  String roomId,  StayPeriod stay,  int guests,  int rooms)?  $default,) {final _that = this;
switch (_that) {
case _BookingDraft() when $default != null:
return $default(_that.propertyId,_that.roomId,_that.stay,_that.guests,_that.rooms);case _:
  return null;

}
}

}

/// @nodoc


class _BookingDraft extends BookingDraft {
  const _BookingDraft({required this.propertyId, required this.roomId, required this.stay, this.guests = 1, this.rooms = 1}): super._();
  

@override final  String propertyId;
@override final  String roomId;
@override final  StayPeriod stay;
@override@JsonKey() final  int guests;
@override@JsonKey() final  int rooms;

/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingDraftCopyWith<_BookingDraft> get copyWith => __$BookingDraftCopyWithImpl<_BookingDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingDraft&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.roomId, roomId) || other.roomId == roomId)&&(identical(other.stay, stay) || other.stay == stay)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.rooms, rooms) || other.rooms == rooms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,propertyId,roomId,stay,guests,rooms);
}

@override
String toString() {
    return 'BookingDraft(propertyId: $propertyId, roomId: $roomId, stay: $stay, guests: $guests, rooms: $rooms)';
}


}

/// @nodoc
abstract mixin class _$BookingDraftCopyWith<$Res> implements $BookingDraftCopyWith<$Res> {
  factory _$BookingDraftCopyWith(_BookingDraft value, $Res Function(_BookingDraft) _then) = __$BookingDraftCopyWithImpl;
@override @useResult
$Res call({
 String propertyId, String roomId, StayPeriod stay, int guests, int rooms
});


@override $StayPeriodCopyWith<$Res> get stay;

}
/// @nodoc
class __$BookingDraftCopyWithImpl<$Res>
    implements _$BookingDraftCopyWith<$Res> {
  __$BookingDraftCopyWithImpl(this._self, this._then);

  final _BookingDraft _self;
  final $Res Function(_BookingDraft) _then;

/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? propertyId = null,Object? roomId = null,Object? stay = null,Object? guests = null,Object? rooms = null,}) {
  return _then(_BookingDraft(
propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,roomId: null == roomId ? _self.roomId : roomId // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriod,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of BookingDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodCopyWith<$Res> get stay {
  
  return $StayPeriodCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}
}

/// @nodoc
mixin _$Quote {

 String get id; String get propertyName; String get timezone; List<QuoteLine> get lines; Money get total; String? get cancellationPolicy;
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteCopyWith<Quote> get copyWith => _$QuoteCopyWithImpl<Quote>(this as Quote, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Quote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Quote&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.cancellationPolicy, _this.cancellationPolicy) || other.cancellationPolicy == _this.cancellationPolicy));
}


@override
int get hashCode {
  final _this = this as Quote;
  return Object.hash(runtimeType,_this.id,_this.propertyName,_this.timezone,const DeepCollectionEquality().hash(_this.lines),_this.total,_this.cancellationPolicy);
}

@override
String toString() {
  final _this = this as Quote;
  return 'Quote(id: ${_this.id}, propertyName: ${_this.propertyName}, timezone: ${_this.timezone}, lines: ${_this.lines}, total: ${_this.total}, cancellationPolicy: ${_this.cancellationPolicy})';
}


}

/// @nodoc
abstract mixin class $QuoteCopyWith<$Res>  {
  factory $QuoteCopyWith(Quote value, $Res Function(Quote) _then) = _$QuoteCopyWithImpl;
@useResult
$Res call({
 String id, String propertyName, String timezone, List<QuoteLine> lines, Money total, String? cancellationPolicy
});


$MoneyCopyWith<$Res> get total;

}
/// @nodoc
class _$QuoteCopyWithImpl<$Res>
    implements $QuoteCopyWith<$Res> {
  _$QuoteCopyWithImpl(this._self, this._then);

  final Quote _self;
  final $Res Function(Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? propertyName = null,Object? timezone = null,Object? lines = null,Object? total = null,Object? cancellationPolicy = freezed,}) {
  return _then(Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuoteLine>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,cancellationPolicy: freezed == cancellationPolicy ? _self.cancellationPolicy : cancellationPolicy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [Quote].
extension QuotePatterns on Quote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Quote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Quote value)  $default,){
final _that = this;
switch (_that) {
case _Quote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Quote value)?  $default,){
final _that = this;
switch (_that) {
case _Quote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String propertyName,  String timezone,  List<QuoteLine> lines,  Money total,  String? cancellationPolicy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String propertyName,  String timezone,  List<QuoteLine> lines,  Money total,  String? cancellationPolicy)  $default,) {final _that = this;
switch (_that) {
case _Quote():
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String propertyName,  String timezone,  List<QuoteLine> lines,  Money total,  String? cancellationPolicy)?  $default,) {final _that = this;
switch (_that) {
case _Quote() when $default != null:
return $default(_that.id,_that.propertyName,_that.timezone,_that.lines,_that.total,_that.cancellationPolicy);case _:
  return null;

}
}

}

/// @nodoc


class _Quote implements Quote {
  const _Quote({required this.id, required this.propertyName, required this.timezone, required  List<QuoteLine> lines, required this.total, this.cancellationPolicy}): _lines = lines;
  

@override final  String id;
@override final  String propertyName;
@override final  String timezone;
 final  List<QuoteLine> _lines;
@override List<QuoteLine> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}

@override final  Money total;
@override final  String? cancellationPolicy;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuoteCopyWith<_Quote> get copyWith => __$QuoteCopyWithImpl<_Quote>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Quote&&(identical(other.id, id) || other.id == id)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.total, total) || other.total == total)&&(identical(other.cancellationPolicy, cancellationPolicy) || other.cancellationPolicy == cancellationPolicy));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,propertyName,timezone,const DeepCollectionEquality().hash(_lines),total,cancellationPolicy);
}

@override
String toString() {
    return 'Quote(id: $id, propertyName: $propertyName, timezone: $timezone, lines: $lines, total: $total, cancellationPolicy: $cancellationPolicy)';
}


}

/// @nodoc
abstract mixin class _$QuoteCopyWith<$Res> implements $QuoteCopyWith<$Res> {
  factory _$QuoteCopyWith(_Quote value, $Res Function(_Quote) _then) = __$QuoteCopyWithImpl;
@override @useResult
$Res call({
 String id, String propertyName, String timezone, List<QuoteLine> lines, Money total, String? cancellationPolicy
});


@override $MoneyCopyWith<$Res> get total;

}
/// @nodoc
class __$QuoteCopyWithImpl<$Res>
    implements _$QuoteCopyWith<$Res> {
  __$QuoteCopyWithImpl(this._self, this._then);

  final _Quote _self;
  final $Res Function(_Quote) _then;

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? propertyName = null,Object? timezone = null,Object? lines = null,Object? total = null,Object? cancellationPolicy = freezed,}) {
  return _then(_Quote(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<QuoteLine>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,cancellationPolicy: freezed == cancellationPolicy ? _self.cancellationPolicy : cancellationPolicy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Quote
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

/// @nodoc
mixin _$Booking {

 String get id; String get reference; String get propertyId; String get propertyName; String get timezone; StayPeriod get stay; int get guests; int get rooms; Money get total; BookingStatus get status; PaymentStatus get paymentStatus; String? get thumbnailUrl; String? get guestName;/// Permissions are decided by the backend, so policy changes need no app
/// release.
 bool get canCancel; bool get canReview;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Booking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.propertyId, _this.propertyId) || other.propertyId == _this.propertyId)&&(identical(other.propertyName, _this.propertyName) || other.propertyName == _this.propertyName)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.stay, _this.stay) || other.stay == _this.stay)&&(identical(other.guests, _this.guests) || other.guests == _this.guests)&&(identical(other.rooms, _this.rooms) || other.rooms == _this.rooms)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.guestName, _this.guestName) || other.guestName == _this.guestName)&&(identical(other.canCancel, _this.canCancel) || other.canCancel == _this.canCancel)&&(identical(other.canReview, _this.canReview) || other.canReview == _this.canReview));
}


@override
int get hashCode {
  final _this = this as Booking;
  return Object.hash(runtimeType,_this.id,_this.reference,_this.propertyId,_this.propertyName,_this.timezone,_this.stay,_this.guests,_this.rooms,_this.total,_this.status,_this.paymentStatus,_this.thumbnailUrl,_this.guestName,_this.canCancel,_this.canReview);
}

@override
String toString() {
  final _this = this as Booking;
  return 'Booking(id: ${_this.id}, reference: ${_this.reference}, propertyId: ${_this.propertyId}, propertyName: ${_this.propertyName}, timezone: ${_this.timezone}, stay: ${_this.stay}, guests: ${_this.guests}, rooms: ${_this.rooms}, total: ${_this.total}, status: ${_this.status}, paymentStatus: ${_this.paymentStatus}, thumbnailUrl: ${_this.thumbnailUrl}, guestName: ${_this.guestName}, canCancel: ${_this.canCancel}, canReview: ${_this.canReview})';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 String id, String reference, String propertyId, String propertyName, String timezone, StayPeriod stay, int guests, int rooms, Money total, BookingStatus status, PaymentStatus paymentStatus, String? thumbnailUrl, String? guestName, bool canCancel, bool canReview
});


$StayPeriodCopyWith<$Res> get stay;$MoneyCopyWith<$Res> get total;

}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? propertyId = null,Object? propertyName = null,Object? timezone = null,Object? stay = null,Object? guests = null,Object? rooms = null,Object? total = null,Object? status = null,Object? paymentStatus = null,Object? thumbnailUrl = freezed,Object? guestName = freezed,Object? canCancel = null,Object? canReview = null,}) {
  return _then(Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriod,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,guestName: freezed == guestName ? _self.guestName : guestName // ignore: cast_nullable_to_non_nullable
as String?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,canReview: null == canReview ? _self.canReview : canReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodCopyWith<$Res> get stay {
  
  return $StayPeriodCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}


/// Adds pattern-matching-related methods to [Booking].
extension BookingPatterns on Booking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Booking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Booking value)  $default,){
final _that = this;
switch (_that) {
case _Booking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Booking value)?  $default,){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriod stay,  int guests,  int rooms,  Money total,  BookingStatus status,  PaymentStatus paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriod stay,  int guests,  int rooms,  Money total,  BookingStatus status,  PaymentStatus paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String reference,  String propertyId,  String propertyName,  String timezone,  StayPeriod stay,  int guests,  int rooms,  Money total,  BookingStatus status,  PaymentStatus paymentStatus,  String? thumbnailUrl,  String? guestName,  bool canCancel,  bool canReview)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.reference,_that.propertyId,_that.propertyName,_that.timezone,_that.stay,_that.guests,_that.rooms,_that.total,_that.status,_that.paymentStatus,_that.thumbnailUrl,_that.guestName,_that.canCancel,_that.canReview);case _:
  return null;

}
}

}

/// @nodoc


class _Booking extends Booking {
  const _Booking({required this.id, required this.reference, required this.propertyId, required this.propertyName, required this.timezone, required this.stay, required this.guests, required this.rooms, required this.total, required this.status, required this.paymentStatus, this.thumbnailUrl, this.guestName, this.canCancel = false, this.canReview = false}): super._();
  

@override final  String id;
@override final  String reference;
@override final  String propertyId;
@override final  String propertyName;
@override final  String timezone;
@override final  StayPeriod stay;
@override final  int guests;
@override final  int rooms;
@override final  Money total;
@override final  BookingStatus status;
@override final  PaymentStatus paymentStatus;
@override final  String? thumbnailUrl;
@override final  String? guestName;
/// Permissions are decided by the backend, so policy changes need no app
/// release.
@override@JsonKey() final  bool canCancel;
@override@JsonKey() final  bool canReview;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.propertyId, propertyId) || other.propertyId == propertyId)&&(identical(other.propertyName, propertyName) || other.propertyName == propertyName)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.stay, stay) || other.stay == stay)&&(identical(other.guests, guests) || other.guests == guests)&&(identical(other.rooms, rooms) || other.rooms == rooms)&&(identical(other.total, total) || other.total == total)&&(identical(other.status, status) || other.status == status)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.guestName, guestName) || other.guestName == guestName)&&(identical(other.canCancel, canCancel) || other.canCancel == canCancel)&&(identical(other.canReview, canReview) || other.canReview == canReview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,reference,propertyId,propertyName,timezone,stay,guests,rooms,total,status,paymentStatus,thumbnailUrl,guestName,canCancel,canReview);
}

@override
String toString() {
    return 'Booking(id: $id, reference: $reference, propertyId: $propertyId, propertyName: $propertyName, timezone: $timezone, stay: $stay, guests: $guests, rooms: $rooms, total: $total, status: $status, paymentStatus: $paymentStatus, thumbnailUrl: $thumbnailUrl, guestName: $guestName, canCancel: $canCancel, canReview: $canReview)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 String id, String reference, String propertyId, String propertyName, String timezone, StayPeriod stay, int guests, int rooms, Money total, BookingStatus status, PaymentStatus paymentStatus, String? thumbnailUrl, String? guestName, bool canCancel, bool canReview
});


@override $StayPeriodCopyWith<$Res> get stay;@override $MoneyCopyWith<$Res> get total;

}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? propertyId = null,Object? propertyName = null,Object? timezone = null,Object? stay = null,Object? guests = null,Object? rooms = null,Object? total = null,Object? status = null,Object? paymentStatus = null,Object? thumbnailUrl = freezed,Object? guestName = freezed,Object? canCancel = null,Object? canReview = null,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,propertyId: null == propertyId ? _self.propertyId : propertyId // ignore: cast_nullable_to_non_nullable
as String,propertyName: null == propertyName ? _self.propertyName : propertyName // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,stay: null == stay ? _self.stay : stay // ignore: cast_nullable_to_non_nullable
as StayPeriod,guests: null == guests ? _self.guests : guests // ignore: cast_nullable_to_non_nullable
as int,rooms: null == rooms ? _self.rooms : rooms // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as Money,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as PaymentStatus,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,guestName: freezed == guestName ? _self.guestName : guestName // ignore: cast_nullable_to_non_nullable
as String?,canCancel: null == canCancel ? _self.canCancel : canCancel // ignore: cast_nullable_to_non_nullable
as bool,canReview: null == canReview ? _self.canReview : canReview // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StayPeriodCopyWith<$Res> get stay {
  
  return $StayPeriodCopyWith<$Res>(_self.stay, (value) {
    return _then(_self.copyWith(stay: value));
  });
}/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoneyCopyWith<$Res> get total {
  
  return $MoneyCopyWith<$Res>(_self.total, (value) {
    return _then(_self.copyWith(total: value));
  });
}
}

// dart format on
