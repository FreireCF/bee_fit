// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LastTimeSummary {

 int get sets; int get bestSetReps; double get maxWeightKg;
/// Create a copy of LastTimeSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LastTimeSummaryCopyWith<LastTimeSummary> get copyWith => _$LastTimeSummaryCopyWithImpl<LastTimeSummary>(this as LastTimeSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LastTimeSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LastTimeSummary&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.bestSetReps, _this.bestSetReps) || other.bestSetReps == _this.bestSetReps)&&(identical(other.maxWeightKg, _this.maxWeightKg) || other.maxWeightKg == _this.maxWeightKg));
}


@override
int get hashCode {
  final _this = this as LastTimeSummary;
  return Object.hash(runtimeType,_this.sets,_this.bestSetReps,_this.maxWeightKg);
}

@override
String toString() {
  final _this = this as LastTimeSummary;
  return 'LastTimeSummary(sets: ${_this.sets}, bestSetReps: ${_this.bestSetReps}, maxWeightKg: ${_this.maxWeightKg})';
}


}

/// @nodoc
abstract mixin class $LastTimeSummaryCopyWith<$Res>  {
  factory $LastTimeSummaryCopyWith(LastTimeSummary value, $Res Function(LastTimeSummary) _then) = _$LastTimeSummaryCopyWithImpl;
@useResult
$Res call({
 int sets, int bestSetReps, double maxWeightKg
});




}
/// @nodoc
class _$LastTimeSummaryCopyWithImpl<$Res>
    implements $LastTimeSummaryCopyWith<$Res> {
  _$LastTimeSummaryCopyWithImpl(this._self, this._then);

  final LastTimeSummary _self;
  final $Res Function(LastTimeSummary) _then;

/// Create a copy of LastTimeSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sets = null,Object? bestSetReps = null,Object? maxWeightKg = null,}) {
  return _then(LastTimeSummary(
sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,bestSetReps: null == bestSetReps ? _self.bestSetReps : bestSetReps // ignore: cast_nullable_to_non_nullable
as int,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LastTimeSummary].
extension LastTimeSummaryPatterns on LastTimeSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LastTimeSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LastTimeSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LastTimeSummary value)  $default,){
final _that = this;
switch (_that) {
case _LastTimeSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LastTimeSummary value)?  $default,){
final _that = this;
switch (_that) {
case _LastTimeSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int sets,  int bestSetReps,  double maxWeightKg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LastTimeSummary() when $default != null:
return $default(_that.sets,_that.bestSetReps,_that.maxWeightKg);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int sets,  int bestSetReps,  double maxWeightKg)  $default,) {final _that = this;
switch (_that) {
case _LastTimeSummary():
return $default(_that.sets,_that.bestSetReps,_that.maxWeightKg);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int sets,  int bestSetReps,  double maxWeightKg)?  $default,) {final _that = this;
switch (_that) {
case _LastTimeSummary() when $default != null:
return $default(_that.sets,_that.bestSetReps,_that.maxWeightKg);case _:
  return null;

}
}

}

/// @nodoc


class _LastTimeSummary implements LastTimeSummary {
  const _LastTimeSummary({required this.sets, required this.bestSetReps, required this.maxWeightKg});
  

@override final  int sets;
@override final  int bestSetReps;
@override final  double maxWeightKg;

/// Create a copy of LastTimeSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LastTimeSummaryCopyWith<_LastTimeSummary> get copyWith => __$LastTimeSummaryCopyWithImpl<_LastTimeSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LastTimeSummary&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.bestSetReps, bestSetReps) || other.bestSetReps == bestSetReps)&&(identical(other.maxWeightKg, maxWeightKg) || other.maxWeightKg == maxWeightKg));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sets,bestSetReps,maxWeightKg);
}

@override
String toString() {
    return 'LastTimeSummary(sets: $sets, bestSetReps: $bestSetReps, maxWeightKg: $maxWeightKg)';
}


}

/// @nodoc
abstract mixin class _$LastTimeSummaryCopyWith<$Res> implements $LastTimeSummaryCopyWith<$Res> {
  factory _$LastTimeSummaryCopyWith(_LastTimeSummary value, $Res Function(_LastTimeSummary) _then) = __$LastTimeSummaryCopyWithImpl;
@override @useResult
$Res call({
 int sets, int bestSetReps, double maxWeightKg
});




}
/// @nodoc
class __$LastTimeSummaryCopyWithImpl<$Res>
    implements _$LastTimeSummaryCopyWith<$Res> {
  __$LastTimeSummaryCopyWithImpl(this._self, this._then);

  final _LastTimeSummary _self;
  final $Res Function(_LastTimeSummary) _then;

/// Create a copy of LastTimeSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sets = null,Object? bestSetReps = null,Object? maxWeightKg = null,}) {
  return _then(_LastTimeSummary(
sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,bestSetReps: null == bestSetReps ? _self.bestSetReps : bestSetReps // ignore: cast_nullable_to_non_nullable
as int,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
