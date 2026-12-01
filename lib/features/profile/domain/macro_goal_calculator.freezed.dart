// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'macro_goal_calculator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MacroGoals {

 int get proteinG; int get carbsG; int get fatG;
/// Create a copy of MacroGoals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MacroGoalsCopyWith<MacroGoals> get copyWith => _$MacroGoalsCopyWithImpl<MacroGoals>(this as MacroGoals, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MacroGoals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MacroGoals&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG));
}


@override
int get hashCode {
  final _this = this as MacroGoals;
  return Object.hash(runtimeType,_this.proteinG,_this.carbsG,_this.fatG);
}

@override
String toString() {
  final _this = this as MacroGoals;
  return 'MacroGoals(proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG})';
}


}

/// @nodoc
abstract mixin class $MacroGoalsCopyWith<$Res>  {
  factory $MacroGoalsCopyWith(MacroGoals value, $Res Function(MacroGoals) _then) = _$MacroGoalsCopyWithImpl;
@useResult
$Res call({
 int proteinG, int carbsG, int fatG
});




}
/// @nodoc
class _$MacroGoalsCopyWithImpl<$Res>
    implements $MacroGoalsCopyWith<$Res> {
  _$MacroGoalsCopyWithImpl(this._self, this._then);

  final MacroGoals _self;
  final $Res Function(MacroGoals) _then;

/// Create a copy of MacroGoals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(MacroGoals(
proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as int,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as int,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MacroGoals].
extension MacroGoalsPatterns on MacroGoals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MacroGoals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MacroGoals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MacroGoals value)  $default,){
final _that = this;
switch (_that) {
case _MacroGoals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MacroGoals value)?  $default,){
final _that = this;
switch (_that) {
case _MacroGoals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int proteinG,  int carbsG,  int fatG)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MacroGoals() when $default != null:
return $default(_that.proteinG,_that.carbsG,_that.fatG);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int proteinG,  int carbsG,  int fatG)  $default,) {final _that = this;
switch (_that) {
case _MacroGoals():
return $default(_that.proteinG,_that.carbsG,_that.fatG);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int proteinG,  int carbsG,  int fatG)?  $default,) {final _that = this;
switch (_that) {
case _MacroGoals() when $default != null:
return $default(_that.proteinG,_that.carbsG,_that.fatG);case _:
  return null;

}
}

}

/// @nodoc


class _MacroGoals implements MacroGoals {
  const _MacroGoals({required this.proteinG, required this.carbsG, required this.fatG});
  

@override final  int proteinG;
@override final  int carbsG;
@override final  int fatG;

/// Create a copy of MacroGoals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MacroGoalsCopyWith<_MacroGoals> get copyWith => __$MacroGoalsCopyWithImpl<_MacroGoals>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MacroGoals&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG));
}


@override
int get hashCode {
    return Object.hash(runtimeType,proteinG,carbsG,fatG);
}

@override
String toString() {
    return 'MacroGoals(proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG)';
}


}

/// @nodoc
abstract mixin class _$MacroGoalsCopyWith<$Res> implements $MacroGoalsCopyWith<$Res> {
  factory _$MacroGoalsCopyWith(_MacroGoals value, $Res Function(_MacroGoals) _then) = __$MacroGoalsCopyWithImpl;
@override @useResult
$Res call({
 int proteinG, int carbsG, int fatG
});




}
/// @nodoc
class __$MacroGoalsCopyWithImpl<$Res>
    implements _$MacroGoalsCopyWith<$Res> {
  __$MacroGoalsCopyWithImpl(this._self, this._then);

  final _MacroGoals _self;
  final $Res Function(_MacroGoals) _then;

/// Create a copy of MacroGoals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(_MacroGoals(
proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as int,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as int,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
