// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MuscleGroup {

 String get id; String get name;/// Caminho do SVG; `null` usa um ícone provisório.
 String? get iconAsset; int get order;
/// Create a copy of MuscleGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MuscleGroupCopyWith<MuscleGroup> get copyWith => _$MuscleGroupCopyWithImpl<MuscleGroup>(this as MuscleGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MuscleGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MuscleGroup&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.iconAsset, _this.iconAsset) || other.iconAsset == _this.iconAsset)&&(identical(other.order, _this.order) || other.order == _this.order));
}


@override
int get hashCode {
  final _this = this as MuscleGroup;
  return Object.hash(runtimeType,_this.id,_this.name,_this.iconAsset,_this.order);
}

@override
String toString() {
  final _this = this as MuscleGroup;
  return 'MuscleGroup(id: ${_this.id}, name: ${_this.name}, iconAsset: ${_this.iconAsset}, order: ${_this.order})';
}


}

/// @nodoc
abstract mixin class $MuscleGroupCopyWith<$Res>  {
  factory $MuscleGroupCopyWith(MuscleGroup value, $Res Function(MuscleGroup) _then) = _$MuscleGroupCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? iconAsset, int order
});




}
/// @nodoc
class _$MuscleGroupCopyWithImpl<$Res>
    implements $MuscleGroupCopyWith<$Res> {
  _$MuscleGroupCopyWithImpl(this._self, this._then);

  final MuscleGroup _self;
  final $Res Function(MuscleGroup) _then;

/// Create a copy of MuscleGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? iconAsset = freezed,Object? order = null,}) {
  return _then(MuscleGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconAsset: freezed == iconAsset ? _self.iconAsset : iconAsset // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MuscleGroup].
extension MuscleGroupPatterns on MuscleGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MuscleGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MuscleGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MuscleGroup value)  $default,){
final _that = this;
switch (_that) {
case _MuscleGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MuscleGroup value)?  $default,){
final _that = this;
switch (_that) {
case _MuscleGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? iconAsset,  int order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MuscleGroup() when $default != null:
return $default(_that.id,_that.name,_that.iconAsset,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? iconAsset,  int order)  $default,) {final _that = this;
switch (_that) {
case _MuscleGroup():
return $default(_that.id,_that.name,_that.iconAsset,_that.order);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? iconAsset,  int order)?  $default,) {final _that = this;
switch (_that) {
case _MuscleGroup() when $default != null:
return $default(_that.id,_that.name,_that.iconAsset,_that.order);case _:
  return null;

}
}

}

/// @nodoc


class _MuscleGroup implements MuscleGroup {
  const _MuscleGroup({required this.id, required this.name, this.iconAsset, required this.order});
  

@override final  String id;
@override final  String name;
/// Caminho do SVG; `null` usa um ícone provisório.
@override final  String? iconAsset;
@override final  int order;

/// Create a copy of MuscleGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MuscleGroupCopyWith<_MuscleGroup> get copyWith => __$MuscleGroupCopyWithImpl<_MuscleGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MuscleGroup&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.iconAsset, iconAsset) || other.iconAsset == iconAsset)&&(identical(other.order, order) || other.order == order));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,iconAsset,order);
}

@override
String toString() {
    return 'MuscleGroup(id: $id, name: $name, iconAsset: $iconAsset, order: $order)';
}


}

/// @nodoc
abstract mixin class _$MuscleGroupCopyWith<$Res> implements $MuscleGroupCopyWith<$Res> {
  factory _$MuscleGroupCopyWith(_MuscleGroup value, $Res Function(_MuscleGroup) _then) = __$MuscleGroupCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? iconAsset, int order
});




}
/// @nodoc
class __$MuscleGroupCopyWithImpl<$Res>
    implements _$MuscleGroupCopyWith<$Res> {
  __$MuscleGroupCopyWithImpl(this._self, this._then);

  final _MuscleGroup _self;
  final $Res Function(_MuscleGroup) _then;

/// Create a copy of MuscleGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? iconAsset = freezed,Object? order = null,}) {
  return _then(_MuscleGroup(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,iconAsset: freezed == iconAsset ? _self.iconAsset : iconAsset // ignore: cast_nullable_to_non_nullable
as String?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$Exercise {

 String get id; String get name; String get groupId; List<String> get muscles;/// Séries iniciais da tabela (o usuário pode mudar).
 int get sets;/// Repetições-alvo; `null` quando [toFailure].
 int? get reps; bool get toFailure; List<String> get instructions;/// Imagem futura; no MVP é sempre `null` (placeholder).
 String? get image;
/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseCopyWith<Exercise> get copyWith => _$ExerciseCopyWithImpl<Exercise>(this as Exercise, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Exercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exercise&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&const DeepCollectionEquality().equals(other.muscles, _this.muscles)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.reps, _this.reps) || other.reps == _this.reps)&&(identical(other.toFailure, _this.toFailure) || other.toFailure == _this.toFailure)&&const DeepCollectionEquality().equals(other.instructions, _this.instructions)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as Exercise;
  return Object.hash(runtimeType,_this.id,_this.name,_this.groupId,const DeepCollectionEquality().hash(_this.muscles),_this.sets,_this.reps,_this.toFailure,const DeepCollectionEquality().hash(_this.instructions),_this.image);
}

@override
String toString() {
  final _this = this as Exercise;
  return 'Exercise(id: ${_this.id}, name: ${_this.name}, groupId: ${_this.groupId}, muscles: ${_this.muscles}, sets: ${_this.sets}, reps: ${_this.reps}, toFailure: ${_this.toFailure}, instructions: ${_this.instructions}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $ExerciseCopyWith<$Res>  {
  factory $ExerciseCopyWith(Exercise value, $Res Function(Exercise) _then) = _$ExerciseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String groupId, List<String> muscles, int sets, int? reps, bool toFailure, List<String> instructions, String? image
});




}
/// @nodoc
class _$ExerciseCopyWithImpl<$Res>
    implements $ExerciseCopyWith<$Res> {
  _$ExerciseCopyWithImpl(this._self, this._then);

  final Exercise _self;
  final $Res Function(Exercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? groupId = null,Object? muscles = null,Object? sets = null,Object? reps = freezed,Object? toFailure = null,Object? instructions = null,Object? image = freezed,}) {
  return _then(Exercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,muscles: null == muscles ? _self.muscles : muscles // ignore: cast_nullable_to_non_nullable
as List<String>,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,toFailure: null == toFailure ? _self.toFailure : toFailure // ignore: cast_nullable_to_non_nullable
as bool,instructions: null == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Exercise].
extension ExercisePatterns on Exercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Exercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Exercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Exercise value)  $default,){
final _that = this;
switch (_that) {
case _Exercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Exercise value)?  $default,){
final _that = this;
switch (_that) {
case _Exercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String groupId,  List<String> muscles,  int sets,  int? reps,  bool toFailure,  List<String> instructions,  String? image)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Exercise() when $default != null:
return $default(_that.id,_that.name,_that.groupId,_that.muscles,_that.sets,_that.reps,_that.toFailure,_that.instructions,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String groupId,  List<String> muscles,  int sets,  int? reps,  bool toFailure,  List<String> instructions,  String? image)  $default,) {final _that = this;
switch (_that) {
case _Exercise():
return $default(_that.id,_that.name,_that.groupId,_that.muscles,_that.sets,_that.reps,_that.toFailure,_that.instructions,_that.image);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String groupId,  List<String> muscles,  int sets,  int? reps,  bool toFailure,  List<String> instructions,  String? image)?  $default,) {final _that = this;
switch (_that) {
case _Exercise() when $default != null:
return $default(_that.id,_that.name,_that.groupId,_that.muscles,_that.sets,_that.reps,_that.toFailure,_that.instructions,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class _Exercise extends Exercise {
  const _Exercise({required this.id, required this.name, required this.groupId, required  List<String> muscles, required this.sets, this.reps, required this.toFailure, required  List<String> instructions, this.image}): _muscles = muscles,_instructions = instructions,super._();
  

@override final  String id;
@override final  String name;
@override final  String groupId;
 final  List<String> _muscles;
@override List<String> get muscles {
  if (_muscles is EqualUnmodifiableListView) return _muscles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_muscles);
}

/// Séries iniciais da tabela (o usuário pode mudar).
@override final  int sets;
/// Repetições-alvo; `null` quando [toFailure].
@override final  int? reps;
@override final  bool toFailure;
 final  List<String> _instructions;
@override List<String> get instructions {
  if (_instructions is EqualUnmodifiableListView) return _instructions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_instructions);
}

/// Imagem futura; no MVP é sempre `null` (placeholder).
@override final  String? image;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseCopyWith<_Exercise> get copyWith => __$ExerciseCopyWithImpl<_Exercise>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Exercise&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.groupId, groupId) || other.groupId == groupId)&&const DeepCollectionEquality().equals(other.muscles, _muscles)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.reps, reps) || other.reps == reps)&&(identical(other.toFailure, toFailure) || other.toFailure == toFailure)&&const DeepCollectionEquality().equals(other.instructions, _instructions)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,groupId,const DeepCollectionEquality().hash(_muscles),sets,reps,toFailure,const DeepCollectionEquality().hash(_instructions),image);
}

@override
String toString() {
    return 'Exercise(id: $id, name: $name, groupId: $groupId, muscles: $muscles, sets: $sets, reps: $reps, toFailure: $toFailure, instructions: $instructions, image: $image)';
}


}

/// @nodoc
abstract mixin class _$ExerciseCopyWith<$Res> implements $ExerciseCopyWith<$Res> {
  factory _$ExerciseCopyWith(_Exercise value, $Res Function(_Exercise) _then) = __$ExerciseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String groupId, List<String> muscles, int sets, int? reps, bool toFailure, List<String> instructions, String? image
});




}
/// @nodoc
class __$ExerciseCopyWithImpl<$Res>
    implements _$ExerciseCopyWith<$Res> {
  __$ExerciseCopyWithImpl(this._self, this._then);

  final _Exercise _self;
  final $Res Function(_Exercise) _then;

/// Create a copy of Exercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? groupId = null,Object? muscles = null,Object? sets = null,Object? reps = freezed,Object? toFailure = null,Object? instructions = null,Object? image = freezed,}) {
  return _then(_Exercise(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,muscles: null == muscles ? _self._muscles : muscles // ignore: cast_nullable_to_non_nullable
as List<String>,sets: null == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int,reps: freezed == reps ? _self.reps : reps // ignore: cast_nullable_to_non_nullable
as int?,toFailure: null == toFailure ? _self.toFailure : toFailure // ignore: cast_nullable_to_non_nullable
as bool,instructions: null == instructions ? _self._instructions : instructions // ignore: cast_nullable_to_non_nullable
as List<String>,image: freezed == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$CardioModality {

 String get id; String get name; double get met;
/// Create a copy of CardioModality
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardioModalityCopyWith<CardioModality> get copyWith => _$CardioModalityCopyWithImpl<CardioModality>(this as CardioModality, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CardioModality;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardioModality&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.met, _this.met) || other.met == _this.met));
}


@override
int get hashCode {
  final _this = this as CardioModality;
  return Object.hash(runtimeType,_this.id,_this.name,_this.met);
}

@override
String toString() {
  final _this = this as CardioModality;
  return 'CardioModality(id: ${_this.id}, name: ${_this.name}, met: ${_this.met})';
}


}

/// @nodoc
abstract mixin class $CardioModalityCopyWith<$Res>  {
  factory $CardioModalityCopyWith(CardioModality value, $Res Function(CardioModality) _then) = _$CardioModalityCopyWithImpl;
@useResult
$Res call({
 String id, String name, double met
});




}
/// @nodoc
class _$CardioModalityCopyWithImpl<$Res>
    implements $CardioModalityCopyWith<$Res> {
  _$CardioModalityCopyWithImpl(this._self, this._then);

  final CardioModality _self;
  final $Res Function(CardioModality) _then;

/// Create a copy of CardioModality
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? met = null,}) {
  return _then(CardioModality(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,met: null == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CardioModality].
extension CardioModalityPatterns on CardioModality {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardioModality value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardioModality() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardioModality value)  $default,){
final _that = this;
switch (_that) {
case _CardioModality():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardioModality value)?  $default,){
final _that = this;
switch (_that) {
case _CardioModality() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  double met)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardioModality() when $default != null:
return $default(_that.id,_that.name,_that.met);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  double met)  $default,) {final _that = this;
switch (_that) {
case _CardioModality():
return $default(_that.id,_that.name,_that.met);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  double met)?  $default,) {final _that = this;
switch (_that) {
case _CardioModality() when $default != null:
return $default(_that.id,_that.name,_that.met);case _:
  return null;

}
}

}

/// @nodoc


class _CardioModality implements CardioModality {
  const _CardioModality({required this.id, required this.name, required this.met});
  

@override final  String id;
@override final  String name;
@override final  double met;

/// Create a copy of CardioModality
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardioModalityCopyWith<_CardioModality> get copyWith => __$CardioModalityCopyWithImpl<_CardioModality>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardioModality&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.met, met) || other.met == met));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,met);
}

@override
String toString() {
    return 'CardioModality(id: $id, name: $name, met: $met)';
}


}

/// @nodoc
abstract mixin class _$CardioModalityCopyWith<$Res> implements $CardioModalityCopyWith<$Res> {
  factory _$CardioModalityCopyWith(_CardioModality value, $Res Function(_CardioModality) _then) = __$CardioModalityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, double met
});




}
/// @nodoc
class __$CardioModalityCopyWithImpl<$Res>
    implements _$CardioModalityCopyWith<$Res> {
  __$CardioModalityCopyWithImpl(this._self, this._then);

  final _CardioModality _self;
  final $Res Function(_CardioModality) _then;

/// Create a copy of CardioModality
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? met = null,}) {
  return _then(_CardioModality(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,met: null == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$Catalog {

 List<MuscleGroup> get groups; List<Exercise> get exercises; List<CardioModality> get cardio;
/// Create a copy of Catalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogCopyWith<Catalog> get copyWith => _$CatalogCopyWithImpl<Catalog>(this as Catalog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Catalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Catalog&&const DeepCollectionEquality().equals(other.groups, _this.groups)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises)&&const DeepCollectionEquality().equals(other.cardio, _this.cardio));
}


@override
int get hashCode {
  final _this = this as Catalog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.groups),const DeepCollectionEquality().hash(_this.exercises),const DeepCollectionEquality().hash(_this.cardio));
}

@override
String toString() {
  final _this = this as Catalog;
  return 'Catalog(groups: ${_this.groups}, exercises: ${_this.exercises}, cardio: ${_this.cardio})';
}


}

/// @nodoc
abstract mixin class $CatalogCopyWith<$Res>  {
  factory $CatalogCopyWith(Catalog value, $Res Function(Catalog) _then) = _$CatalogCopyWithImpl;
@useResult
$Res call({
 List<MuscleGroup> groups, List<Exercise> exercises, List<CardioModality> cardio
});




}
/// @nodoc
class _$CatalogCopyWithImpl<$Res>
    implements $CatalogCopyWith<$Res> {
  _$CatalogCopyWithImpl(this._self, this._then);

  final Catalog _self;
  final $Res Function(Catalog) _then;

/// Create a copy of Catalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groups = null,Object? exercises = null,Object? cardio = null,}) {
  return _then(Catalog(
groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<MuscleGroup>,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,cardio: null == cardio ? _self.cardio : cardio // ignore: cast_nullable_to_non_nullable
as List<CardioModality>,
  ));
}

}


/// Adds pattern-matching-related methods to [Catalog].
extension CatalogPatterns on Catalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Catalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Catalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Catalog value)  $default,){
final _that = this;
switch (_that) {
case _Catalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Catalog value)?  $default,){
final _that = this;
switch (_that) {
case _Catalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MuscleGroup> groups,  List<Exercise> exercises,  List<CardioModality> cardio)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Catalog() when $default != null:
return $default(_that.groups,_that.exercises,_that.cardio);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MuscleGroup> groups,  List<Exercise> exercises,  List<CardioModality> cardio)  $default,) {final _that = this;
switch (_that) {
case _Catalog():
return $default(_that.groups,_that.exercises,_that.cardio);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MuscleGroup> groups,  List<Exercise> exercises,  List<CardioModality> cardio)?  $default,) {final _that = this;
switch (_that) {
case _Catalog() when $default != null:
return $default(_that.groups,_that.exercises,_that.cardio);case _:
  return null;

}
}

}

/// @nodoc


class _Catalog extends Catalog {
  const _Catalog({required  List<MuscleGroup> groups, required  List<Exercise> exercises, required  List<CardioModality> cardio}): _groups = groups,_exercises = exercises,_cardio = cardio,super._();
  

 final  List<MuscleGroup> _groups;
@override List<MuscleGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}

 final  List<Exercise> _exercises;
@override List<Exercise> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

 final  List<CardioModality> _cardio;
@override List<CardioModality> get cardio {
  if (_cardio is EqualUnmodifiableListView) return _cardio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cardio);
}


/// Create a copy of Catalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogCopyWith<_Catalog> get copyWith => __$CatalogCopyWithImpl<_Catalog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Catalog&&const DeepCollectionEquality().equals(other.groups, _groups)&&const DeepCollectionEquality().equals(other.exercises, _exercises)&&const DeepCollectionEquality().equals(other.cardio, _cardio));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_groups),const DeepCollectionEquality().hash(_exercises),const DeepCollectionEquality().hash(_cardio));
}

@override
String toString() {
    return 'Catalog(groups: $groups, exercises: $exercises, cardio: $cardio)';
}


}

/// @nodoc
abstract mixin class _$CatalogCopyWith<$Res> implements $CatalogCopyWith<$Res> {
  factory _$CatalogCopyWith(_Catalog value, $Res Function(_Catalog) _then) = __$CatalogCopyWithImpl;
@override @useResult
$Res call({
 List<MuscleGroup> groups, List<Exercise> exercises, List<CardioModality> cardio
});




}
/// @nodoc
class __$CatalogCopyWithImpl<$Res>
    implements _$CatalogCopyWith<$Res> {
  __$CatalogCopyWithImpl(this._self, this._then);

  final _Catalog _self;
  final $Res Function(_Catalog) _then;

/// Create a copy of Catalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groups = null,Object? exercises = null,Object? cardio = null,}) {
  return _then(_Catalog(
groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<MuscleGroup>,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<Exercise>,cardio: null == cardio ? _self._cardio : cardio // ignore: cast_nullable_to_non_nullable
as List<CardioModality>,
  ));
}


}

// dart format on
