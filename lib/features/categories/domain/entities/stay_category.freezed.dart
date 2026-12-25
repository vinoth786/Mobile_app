// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stay_category.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StayCategory {

 String get id; String get label; PropertyType? get type;/// Name of a bundled animation in `assets/animations`.
 String? get animation;
/// Create a copy of StayCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StayCategoryCopyWith<StayCategory> get copyWith => _$StayCategoryCopyWithImpl<StayCategory>(this as StayCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StayCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StayCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.animation, _this.animation) || other.animation == _this.animation));
}


@override
int get hashCode {
  final _this = this as StayCategory;
  return Object.hash(runtimeType,_this.id,_this.label,_this.type,_this.animation);
}

@override
String toString() {
  final _this = this as StayCategory;
  return 'StayCategory(id: ${_this.id}, label: ${_this.label}, type: ${_this.type}, animation: ${_this.animation})';
}


}

/// @nodoc
abstract mixin class $StayCategoryCopyWith<$Res>  {
  factory $StayCategoryCopyWith(StayCategory value, $Res Function(StayCategory) _then) = _$StayCategoryCopyWithImpl;
@useResult
$Res call({
 String id, String label, PropertyType? type, String? animation
});




}
/// @nodoc
class _$StayCategoryCopyWithImpl<$Res>
    implements $StayCategoryCopyWith<$Res> {
  _$StayCategoryCopyWithImpl(this._self, this._then);

  final StayCategory _self;
  final $Res Function(StayCategory) _then;

/// Create a copy of StayCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? label = null,Object? type = freezed,Object? animation = freezed,}) {
  return _then(StayCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType?,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StayCategory].
extension StayCategoryPatterns on StayCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StayCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StayCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StayCategory value)  $default,){
final _that = this;
switch (_that) {
case _StayCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StayCategory value)?  $default,){
final _that = this;
switch (_that) {
case _StayCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String label,  PropertyType? type,  String? animation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StayCategory() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.animation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String label,  PropertyType? type,  String? animation)  $default,) {final _that = this;
switch (_that) {
case _StayCategory():
return $default(_that.id,_that.label,_that.type,_that.animation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String label,  PropertyType? type,  String? animation)?  $default,) {final _that = this;
switch (_that) {
case _StayCategory() when $default != null:
return $default(_that.id,_that.label,_that.type,_that.animation);case _:
  return null;

}
}

}

/// @nodoc


class _StayCategory implements StayCategory {
  const _StayCategory({required this.id, required this.label, this.type, this.animation});
  

@override final  String id;
@override final  String label;
@override final  PropertyType? type;
/// Name of a bundled animation in `assets/animations`.
@override final  String? animation;

/// Create a copy of StayCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StayCategoryCopyWith<_StayCategory> get copyWith => __$StayCategoryCopyWithImpl<_StayCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StayCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.label, label) || other.label == label)&&(identical(other.type, type) || other.type == type)&&(identical(other.animation, animation) || other.animation == animation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,label,type,animation);
}

@override
String toString() {
    return 'StayCategory(id: $id, label: $label, type: $type, animation: $animation)';
}


}

/// @nodoc
abstract mixin class _$StayCategoryCopyWith<$Res> implements $StayCategoryCopyWith<$Res> {
  factory _$StayCategoryCopyWith(_StayCategory value, $Res Function(_StayCategory) _then) = __$StayCategoryCopyWithImpl;
@override @useResult
$Res call({
 String id, String label, PropertyType? type, String? animation
});




}
/// @nodoc
class __$StayCategoryCopyWithImpl<$Res>
    implements _$StayCategoryCopyWith<$Res> {
  __$StayCategoryCopyWithImpl(this._self, this._then);

  final _StayCategory _self;
  final $Res Function(_StayCategory) _then;

/// Create a copy of StayCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? label = null,Object? type = freezed,Object? animation = freezed,}) {
  return _then(_StayCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PropertyType?,animation: freezed == animation ? _self.animation : animation // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
