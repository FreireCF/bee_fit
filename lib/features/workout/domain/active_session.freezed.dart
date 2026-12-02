// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ActiveSet {

 int? get reps; double? get weightKg; bool get done;
/// Create a copy of ActiveSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveSetCopyWith<ActiveSet> get copyWith => _$ActiveSetCopyWithImpl<ActiveSet>(this as ActiveSet, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveSet&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.done, _this.done) || other.done == _this.done));
}


@override
int get hashCode {
  final _this = this as ActiveSet;
  return Object.hash(runtimeType,_this.reps,_this.weightKg,_this.done);
}

@override
String toString() {
  final _this = this as ActiveSet;
  return 'ActiveSet(reps: ${_this.reps}, weightKg: ${_this.weightKg}, done: ${_this.done})';
}


}

/// @nodoc
abstract mixin class $ActiveSetCopyWith<$Res>  {
  factory $ActiveSetCopyWith(ActiveSet value, $Res Function(ActiveSet) _then) = _$ActiveSetCopyWithImpl;
@useResult
$Res call({
 int? reps, double? weightKg, bool done
});




}
/// @nodoc
class _$ActiveSetCopyWithImpl<$Res>
    implements $ActiveSetCopyWith<$Res> {
  _$ActiveSetCopyWithImpl(this._self, this._then);

  final ActiveSet _self;
  final $Res Function(ActiveSet) _then;

/// Create a copy of ActiveSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reps = freezed,Object? weightKg = freezed,Object? done = null,}) {
  return _then(ActiveSet(
reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveSet].
extension ActiveSetPatterns on ActiveSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveSet value)  $default,){
final _that = this;
switch (_that) {
case _ActiveSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveSet value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? reps,  double? weightKg,  bool done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveSet() when $default != null:
return $default(_that.reps,_that.weightKg,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? reps,  double? weightKg,  bool done)  $default,) {final _that = this;
switch (_that) {
case _ActiveSet():
return $default(_that.reps,_that.weightKg,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? reps,  double? weightKg,  bool done)?  $default,) {final _that = this;
switch (_that) {
case _ActiveSet() when $default != null:
return $default(_that.reps,_that.weightKg,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveSet extends ActiveSet {
  const _ActiveSet({this.reps, this.weightKg, this.done = false}): super._();
  

@override final  int? reps;
@override final  double? weightKg;
@override@JsonKey() final  bool done;

/// Create a copy of ActiveSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveSetCopyWith<_ActiveSet> get copyWith => __$ActiveSetCopyWithImpl<_ActiveSet>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveSet&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reps,weightKg,done);
}

@override
String toString() {
    return 'ActiveSet(reps: $reps, weightKg: $weightKg, done: $done)';
}


}

/// @nodoc
abstract mixin class _$ActiveSetCopyWith<$Res> implements $ActiveSetCopyWith<$Res> {
  factory _$ActiveSetCopyWith(_ActiveSet value, $Res Function(_ActiveSet) _then) = __$ActiveSetCopyWithImpl;
@override @useResult
$Res call({
 int? reps, double? weightKg, bool done
});




}
/// @nodoc
class __$ActiveSetCopyWithImpl<$Res>
    implements _$ActiveSetCopyWith<$Res> {
  __$ActiveSetCopyWithImpl(this._self, this._then);

  final _ActiveSet _self;
  final $Res Function(_ActiveSet) _then;

/// Create a copy of ActiveSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reps = freezed,Object? weightKg = freezed,Object? done = null,}) {
  return _then(_ActiveSet(
reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,weightKg: freezed == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double?,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ActiveExercise {

 String get exerciseId; List<ActiveSet> get sets;
/// Create a copy of ActiveExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveExerciseCopyWith<ActiveExercise> get copyWith => _$ActiveExerciseCopyWithImpl<ActiveExercise>(this as ActiveExercise, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveExercise&&(identical(other.exerciseId, _this.exerciseId) || other.exerciseId == _this.exerciseId)&&const DeepCollectionEquality().equals(other.sets, _this.sets));
}


@override
int get hashCode {
  final _this = this as ActiveExercise;
  return Object.hash(runtimeType,_this.exerciseId,const DeepCollectionEquality().hash(_this.sets));
}

@override
String toString() {
  final _this = this as ActiveExercise;
  return 'ActiveExercise(exerciseId: ${_this.exerciseId}, sets: ${_this.sets})';
}


}

/// @nodoc
abstract mixin class $ActiveExerciseCopyWith<$Res>  {
  factory $ActiveExerciseCopyWith(ActiveExercise value, $Res Function(ActiveExercise) _then) = _$ActiveExerciseCopyWithImpl;
@useResult
$Res call({
 String exerciseId, List<ActiveSet> sets
});




}
/// @nodoc
class _$ActiveExerciseCopyWithImpl<$Res>
    implements $ActiveExerciseCopyWith<$Res> {
  _$ActiveExerciseCopyWithImpl(this._self, this._then);

  final ActiveExercise _self;
  final $Res Function(ActiveExercise) _then;

/// Create a copy of ActiveExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseId = null,Object? sets = null,}) {
  return _then(ActiveExercise(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as List<ActiveSet>,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveExercise].
extension ActiveExercisePatterns on ActiveExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveExercise value)  $default,){
final _that = this;
switch (_that) {
case _ActiveExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveExercise value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String exerciseId,  List<ActiveSet> sets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveExercise() when $default != null:
return $default(_that.exerciseId,_that.sets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String exerciseId,  List<ActiveSet> sets)  $default,) {final _that = this;
switch (_that) {
case _ActiveExercise():
return $default(_that.exerciseId,_that.sets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String exerciseId,  List<ActiveSet> sets)?  $default,) {final _that = this;
switch (_that) {
case _ActiveExercise() when $default != null:
return $default(_that.exerciseId,_that.sets);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveExercise extends ActiveExercise {
  const _ActiveExercise({required this.exerciseId, required  List<ActiveSet> sets}): _sets = sets,super._();
  

@override final  String exerciseId;
 final  List<ActiveSet> _sets;
@override List<ActiveSet> get sets {
  if (_sets is EqualUnmodifiableListView) return _sets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sets);
}


/// Create a copy of ActiveExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveExerciseCopyWith<_ActiveExercise> get copyWith => __$ActiveExerciseCopyWithImpl<_ActiveExercise>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveExercise&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&const DeepCollectionEquality().equals(other.sets, _sets));
}


@override
int get hashCode {
    return Object.hash(runtimeType,exerciseId,const DeepCollectionEquality().hash(_sets));
}

@override
String toString() {
    return 'ActiveExercise(exerciseId: $exerciseId, sets: $sets)';
}


}

/// @nodoc
abstract mixin class _$ActiveExerciseCopyWith<$Res> implements $ActiveExerciseCopyWith<$Res> {
  factory _$ActiveExerciseCopyWith(_ActiveExercise value, $Res Function(_ActiveExercise) _then) = __$ActiveExerciseCopyWithImpl;
@override @useResult
$Res call({
 String exerciseId, List<ActiveSet> sets
});




}
/// @nodoc
class __$ActiveExerciseCopyWithImpl<$Res>
    implements _$ActiveExerciseCopyWith<$Res> {
  __$ActiveExerciseCopyWithImpl(this._self, this._then);

  final _ActiveExercise _self;
  final $Res Function(_ActiveExercise) _then;

/// Create a copy of ActiveExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseId = null,Object? sets = null,}) {
  return _then(_ActiveExercise(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as String,sets: null == sets ? _self._sets : sets // ignore: cast_nullable_to_non_nullable
as List<ActiveSet>,
  ));
}


}

/// @nodoc
mixin _$ActiveSession {

 DateTime get startedAt; List<String> get groupIds; List<ActiveExercise> get exercises;/// Momento da última série marcada como feita (timer de descanso).
 DateTime? get lastSetAt;
/// Create a copy of ActiveSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveSessionCopyWith<ActiveSession> get copyWith => _$ActiveSessionCopyWithImpl<ActiveSession>(this as ActiveSession, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ActiveSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveSession&&(identical(other.startedAt, _this.startedAt) || other.startedAt == _this.startedAt)&&const DeepCollectionEquality().equals(other.groupIds, _this.groupIds)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises)&&(identical(other.lastSetAt, _this.lastSetAt) || other.lastSetAt == _this.lastSetAt));
}


@override
int get hashCode {
  final _this = this as ActiveSession;
  return Object.hash(runtimeType,_this.startedAt,const DeepCollectionEquality().hash(_this.groupIds),const DeepCollectionEquality().hash(_this.exercises),_this.lastSetAt);
}

@override
String toString() {
  final _this = this as ActiveSession;
  return 'ActiveSession(startedAt: ${_this.startedAt}, groupIds: ${_this.groupIds}, exercises: ${_this.exercises}, lastSetAt: ${_this.lastSetAt})';
}


}

/// @nodoc
abstract mixin class $ActiveSessionCopyWith<$Res>  {
  factory $ActiveSessionCopyWith(ActiveSession value, $Res Function(ActiveSession) _then) = _$ActiveSessionCopyWithImpl;
@useResult
$Res call({
 DateTime startedAt, List<String> groupIds, List<ActiveExercise> exercises, DateTime? lastSetAt
});




}
/// @nodoc
class _$ActiveSessionCopyWithImpl<$Res>
    implements $ActiveSessionCopyWith<$Res> {
  _$ActiveSessionCopyWithImpl(this._self, this._then);

  final ActiveSession _self;
  final $Res Function(ActiveSession) _then;

/// Create a copy of ActiveSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startedAt = null,Object? groupIds = null,Object? exercises = null,Object? lastSetAt = freezed,}) {
  return _then(ActiveSession(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupIds: null == groupIds ? _self.groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<ActiveExercise>,lastSetAt: freezed == lastSetAt ? _self.lastSetAt : lastSetAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveSession].
extension ActiveSessionPatterns on ActiveSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveSession value)  $default,){
final _that = this;
switch (_that) {
case _ActiveSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveSession value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startedAt,  List<String> groupIds,  List<ActiveExercise> exercises,  DateTime? lastSetAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveSession() when $default != null:
return $default(_that.startedAt,_that.groupIds,_that.exercises,_that.lastSetAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startedAt,  List<String> groupIds,  List<ActiveExercise> exercises,  DateTime? lastSetAt)  $default,) {final _that = this;
switch (_that) {
case _ActiveSession():
return $default(_that.startedAt,_that.groupIds,_that.exercises,_that.lastSetAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startedAt,  List<String> groupIds,  List<ActiveExercise> exercises,  DateTime? lastSetAt)?  $default,) {final _that = this;
switch (_that) {
case _ActiveSession() when $default != null:
return $default(_that.startedAt,_that.groupIds,_that.exercises,_that.lastSetAt);case _:
  return null;

}
}

}

/// @nodoc


class _ActiveSession extends ActiveSession {
  const _ActiveSession({required this.startedAt, required  List<String> groupIds, required  List<ActiveExercise> exercises, this.lastSetAt}): _groupIds = groupIds,_exercises = exercises,super._();
  

@override final  DateTime startedAt;
 final  List<String> _groupIds;
@override List<String> get groupIds {
  if (_groupIds is EqualUnmodifiableListView) return _groupIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupIds);
}

 final  List<ActiveExercise> _exercises;
@override List<ActiveExercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

/// Momento da última série marcada como feita (timer de descanso).
@override final  DateTime? lastSetAt;

/// Create a copy of ActiveSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveSessionCopyWith<_ActiveSession> get copyWith => __$ActiveSessionCopyWithImpl<_ActiveSession>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveSession&&(identical(other.startedAt, startedAt) || other.startedAt == startedAt)&&const DeepCollectionEquality().equals(other.groupIds, _groupIds)&&const DeepCollectionEquality().equals(other.exercises, _exercises)&&(identical(other.lastSetAt, lastSetAt) || other.lastSetAt == lastSetAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startedAt,const DeepCollectionEquality().hash(_groupIds),const DeepCollectionEquality().hash(_exercises),lastSetAt);
}

@override
String toString() {
    return 'ActiveSession(startedAt: $startedAt, groupIds: $groupIds, exercises: $exercises, lastSetAt: $lastSetAt)';
}


}

/// @nodoc
abstract mixin class _$ActiveSessionCopyWith<$Res> implements $ActiveSessionCopyWith<$Res> {
  factory _$ActiveSessionCopyWith(_ActiveSession value, $Res Function(_ActiveSession) _then) = __$ActiveSessionCopyWithImpl;
@override @useResult
$Res call({
 DateTime startedAt, List<String> groupIds, List<ActiveExercise> exercises, DateTime? lastSetAt
});




}
/// @nodoc
class __$ActiveSessionCopyWithImpl<$Res>
    implements _$ActiveSessionCopyWith<$Res> {
  __$ActiveSessionCopyWithImpl(this._self, this._then);

  final _ActiveSession _self;
  final $Res Function(_ActiveSession) _then;

/// Create a copy of ActiveSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startedAt = null,Object? groupIds = null,Object? exercises = null,Object? lastSetAt = freezed,}) {
  return _then(_ActiveSession(
startedAt: null == startedAt ? _self.startedAt : startedAt // ignore: cast_nullable_to_non_nullable
as DateTime,groupIds: null == groupIds ? _self._groupIds : groupIds // ignore: cast_nullable_to_non_nullable
as List<String>,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<ActiveExercise>,lastSetAt: freezed == lastSetAt ? _self.lastSetAt : lastSetAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
