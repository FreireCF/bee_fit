// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_progress_calculator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ExerciseSessionPoint {

 String get sessionId; DateTime get date;/// Maior carga entre as séries.
 double get maxWeightKg;/// Maior número de reps numa série.
 int get maxReps;/// Σ reps × kg.
 double get volume; int get sets;/// Reps da melhor série (maior carga; no empate, mais reps).
 int get bestSetReps;
/// Create a copy of ExerciseSessionPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseSessionPointCopyWith<ExerciseSessionPoint> get copyWith => _$ExerciseSessionPointCopyWithImpl<ExerciseSessionPoint>(this as ExerciseSessionPoint, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ExerciseSessionPoint;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseSessionPoint&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.maxWeightKg, _this.maxWeightKg) || other.maxWeightKg == _this.maxWeightKg)&&(identical(other.maxReps, _this.maxReps) || other.maxReps == _this.maxReps)&&(identical(other.volume, _this.volume) || other.volume == _this.volume)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.bestSetReps, _this.bestSetReps) || other.bestSetReps == _this.bestSetReps));
}


@override
int get hashCode {
  final _this = this as ExerciseSessionPoint;
  return Object.hash(runtimeType,_this.sessionId,_this.date,_this.maxWeightKg,_this.maxReps,_this.volume,_this.sets,_this.bestSetReps);
}

@override
String toString() {
  final _this = this as ExerciseSessionPoint;
  return 'ExerciseSessionPoint(sessionId: ${_this.sessionId}, date: ${_this.date}, maxWeightKg: ${_this.maxWeightKg}, maxReps: ${_this.maxReps}, volume: ${_this.volume}, sets: ${_this.sets}, bestSetReps: ${_this.bestSetReps})';
}


}

/// @nodoc
abstract mixin class $ExerciseSessionPointCopyWith<$Res>  {
  factory $ExerciseSessionPointCopyWith(ExerciseSessionPoint value, $Res Function(ExerciseSessionPoint) _then) = _$ExerciseSessionPointCopyWithImpl;
@useResult
$Res call({
 String sessionId, DateTime date, double maxWeightKg, int maxReps, double volume, int sets, int bestSetReps
});




}
/// @nodoc
class _$ExerciseSessionPointCopyWithImpl<$Res>
    implements $ExerciseSessionPointCopyWith<$Res> {
  _$ExerciseSessionPointCopyWithImpl(this._self, this._then);

  final ExerciseSessionPoint _self;
  final $Res Function(ExerciseSessionPoint) _then;

/// Create a copy of ExerciseSessionPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? date = null,Object? maxWeightKg = null,Object? maxReps = null,Object? volume = null,Object? sets = null,Object? bestSetReps = null,}) {
  return _then(ExerciseSessionPoint(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,maxReps: null == maxReps ? _self.maxReps : maxReps // ignore: cast_nullable_to_non_nullable
as int,volume: null == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as double,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,bestSetReps: null == bestSetReps ? _self.bestSetReps : bestSetReps // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ExerciseSessionPoint].
extension ExerciseSessionPointPatterns on ExerciseSessionPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseSessionPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseSessionPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseSessionPoint value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseSessionPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseSessionPoint value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseSessionPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  DateTime date,  double maxWeightKg,  int maxReps,  double volume,  int sets,  int bestSetReps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseSessionPoint() when $default != null:
return $default(_that.sessionId,_that.date,_that.maxWeightKg,_that.maxReps,_that.volume,_that.sets,_that.bestSetReps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  DateTime date,  double maxWeightKg,  int maxReps,  double volume,  int sets,  int bestSetReps)  $default,) {final _that = this;
switch (_that) {
case _ExerciseSessionPoint():
return $default(_that.sessionId,_that.date,_that.maxWeightKg,_that.maxReps,_that.volume,_that.sets,_that.bestSetReps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  DateTime date,  double maxWeightKg,  int maxReps,  double volume,  int sets,  int bestSetReps)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseSessionPoint() when $default != null:
return $default(_that.sessionId,_that.date,_that.maxWeightKg,_that.maxReps,_that.volume,_that.sets,_that.bestSetReps);case _:
  return null;

}
}

}

/// @nodoc


class _ExerciseSessionPoint extends ExerciseSessionPoint {
  const _ExerciseSessionPoint({required this.sessionId, required this.date, required this.maxWeightKg, required this.maxReps, required this.volume, required this.sets, required this.bestSetReps}): super._();
  

@override final  String sessionId;
@override final  DateTime date;
/// Maior carga entre as séries.
@override final  double maxWeightKg;
/// Maior número de reps numa série.
@override final  int maxReps;
/// Σ reps × kg.
@override final  double volume;
@override final  int sets;
/// Reps da melhor série (maior carga; no empate, mais reps).
@override final  int bestSetReps;

/// Create a copy of ExerciseSessionPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseSessionPointCopyWith<_ExerciseSessionPoint> get copyWith => __$ExerciseSessionPointCopyWithImpl<_ExerciseSessionPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseSessionPoint&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.date, date) || other.date == date)&&(identical(other.maxWeightKg, maxWeightKg) || other.maxWeightKg == maxWeightKg)&&(identical(other.maxReps, maxReps) || other.maxReps == maxReps)&&(identical(other.volume, volume) || other.volume == volume)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.bestSetReps, bestSetReps) || other.bestSetReps == bestSetReps));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,date,maxWeightKg,maxReps,volume,sets,bestSetReps);
}

@override
String toString() {
    return 'ExerciseSessionPoint(sessionId: $sessionId, date: $date, maxWeightKg: $maxWeightKg, maxReps: $maxReps, volume: $volume, sets: $sets, bestSetReps: $bestSetReps)';
}


}

/// @nodoc
abstract mixin class _$ExerciseSessionPointCopyWith<$Res> implements $ExerciseSessionPointCopyWith<$Res> {
  factory _$ExerciseSessionPointCopyWith(_ExerciseSessionPoint value, $Res Function(_ExerciseSessionPoint) _then) = __$ExerciseSessionPointCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, DateTime date, double maxWeightKg, int maxReps, double volume, int sets, int bestSetReps
});




}
/// @nodoc
class __$ExerciseSessionPointCopyWithImpl<$Res>
    implements _$ExerciseSessionPointCopyWith<$Res> {
  __$ExerciseSessionPointCopyWithImpl(this._self, this._then);

  final _ExerciseSessionPoint _self;
  final $Res Function(_ExerciseSessionPoint) _then;

/// Create a copy of ExerciseSessionPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? date = null,Object? maxWeightKg = null,Object? maxReps = null,Object? volume = null,Object? sets = null,Object? bestSetReps = null,}) {
  return _then(_ExerciseSessionPoint(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,maxWeightKg: null == maxWeightKg ? _self.maxWeightKg : maxWeightKg // ignore: cast_nullable_to_non_nullable
as double,maxReps: null == maxReps ? _self.maxReps : maxReps // ignore: cast_nullable_to_non_nullable
as int,volume: null == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as double,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,bestSetReps: null == bestSetReps ? _self.bestSetReps : bestSetReps // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ProgressStats {

/// Pontos do período, do mais antigo ao mais recente.
 List<ExerciseSessionPoint> get points;/// Valor da última sessão do período.
 double get last;/// Último − primeiro do período.
 double get delta;
/// Create a copy of ProgressStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressStatsCopyWith<ProgressStats> get copyWith => _$ProgressStatsCopyWithImpl<ProgressStats>(this as ProgressStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgressStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressStats&&const DeepCollectionEquality().equals(other.points, _this.points)&&(identical(other.last, _this.last) || other.last == _this.last)&&(identical(other.delta, _this.delta) || other.delta == _this.delta));
}


@override
int get hashCode {
  final _this = this as ProgressStats;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.points),_this.last,_this.delta);
}

@override
String toString() {
  final _this = this as ProgressStats;
  return 'ProgressStats(points: ${_this.points}, last: ${_this.last}, delta: ${_this.delta})';
}


}

/// @nodoc
abstract mixin class $ProgressStatsCopyWith<$Res>  {
  factory $ProgressStatsCopyWith(ProgressStats value, $Res Function(ProgressStats) _then) = _$ProgressStatsCopyWithImpl;
@useResult
$Res call({
 List<ExerciseSessionPoint> points, double last, double delta
});




}
/// @nodoc
class _$ProgressStatsCopyWithImpl<$Res>
    implements $ProgressStatsCopyWith<$Res> {
  _$ProgressStatsCopyWithImpl(this._self, this._then);

  final ProgressStats _self;
  final $Res Function(ProgressStats) _then;

/// Create a copy of ProgressStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? points = null,Object? last = null,Object? delta = null,}) {
  return _then(ProgressStats(
points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<ExerciseSessionPoint>,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as double,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressStats].
extension ProgressStatsPatterns on ProgressStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressStats value)  $default,){
final _that = this;
switch (_that) {
case _ProgressStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressStats value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ExerciseSessionPoint> points,  double last,  double delta)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressStats() when $default != null:
return $default(_that.points,_that.last,_that.delta);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ExerciseSessionPoint> points,  double last,  double delta)  $default,) {final _that = this;
switch (_that) {
case _ProgressStats():
return $default(_that.points,_that.last,_that.delta);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ExerciseSessionPoint> points,  double last,  double delta)?  $default,) {final _that = this;
switch (_that) {
case _ProgressStats() when $default != null:
return $default(_that.points,_that.last,_that.delta);case _:
  return null;

}
}

}

/// @nodoc


class _ProgressStats implements ProgressStats {
  const _ProgressStats({required  List<ExerciseSessionPoint> points, required this.last, required this.delta}): _points = points;
  

/// Pontos do período, do mais antigo ao mais recente.
 final  List<ExerciseSessionPoint> _points;
/// Pontos do período, do mais antigo ao mais recente.
@override List<ExerciseSessionPoint> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

/// Valor da última sessão do período.
@override final  double last;
/// Último − primeiro do período.
@override final  double delta;

/// Create a copy of ProgressStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressStatsCopyWith<_ProgressStats> get copyWith => __$ProgressStatsCopyWithImpl<_ProgressStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressStats&&const DeepCollectionEquality().equals(other.points, _points)&&(identical(other.last, last) || other.last == last)&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_points),last,delta);
}

@override
String toString() {
    return 'ProgressStats(points: $points, last: $last, delta: $delta)';
}


}

/// @nodoc
abstract mixin class _$ProgressStatsCopyWith<$Res> implements $ProgressStatsCopyWith<$Res> {
  factory _$ProgressStatsCopyWith(_ProgressStats value, $Res Function(_ProgressStats) _then) = __$ProgressStatsCopyWithImpl;
@override @useResult
$Res call({
 List<ExerciseSessionPoint> points, double last, double delta
});




}
/// @nodoc
class __$ProgressStatsCopyWithImpl<$Res>
    implements _$ProgressStatsCopyWith<$Res> {
  __$ProgressStatsCopyWithImpl(this._self, this._then);

  final _ProgressStats _self;
  final $Res Function(_ProgressStats) _then;

/// Create a copy of ProgressStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? points = null,Object? last = null,Object? delta = null,}) {
  return _then(_ProgressStats(
points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<ExerciseSessionPoint>,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as double,delta: null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
