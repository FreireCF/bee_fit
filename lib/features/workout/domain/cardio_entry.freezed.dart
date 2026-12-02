// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cardio_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardioEntry {

/// Vazio antes de gravar; o repositório gera o id.
 String get id; String get modalityId; DateTime get dateTime; int get durationMin; double? get distanceKm; int get estimatedKcal;
/// Create a copy of CardioEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardioEntryCopyWith<CardioEntry> get copyWith => _$CardioEntryCopyWithImpl<CardioEntry>(this as CardioEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CardioEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardioEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.modalityId, _this.modalityId) || other.modalityId == _this.modalityId)&&(identical(other.dateTime, _this.dateTime) || other.dateTime == _this.dateTime)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.estimatedKcal, _this.estimatedKcal) || other.estimatedKcal == _this.estimatedKcal));
}


@override
int get hashCode {
  final _this = this as CardioEntry;
  return Object.hash(runtimeType,_this.id,_this.modalityId,_this.dateTime,_this.durationMin,_this.distanceKm,_this.estimatedKcal);
}

@override
String toString() {
  final _this = this as CardioEntry;
  return 'CardioEntry(id: ${_this.id}, modalityId: ${_this.modalityId}, dateTime: ${_this.dateTime}, durationMin: ${_this.durationMin}, distanceKm: ${_this.distanceKm}, estimatedKcal: ${_this.estimatedKcal})';
}


}

/// @nodoc
abstract mixin class $CardioEntryCopyWith<$Res>  {
  factory $CardioEntryCopyWith(CardioEntry value, $Res Function(CardioEntry) _then) = _$CardioEntryCopyWithImpl;
@useResult
$Res call({
 String id, String modalityId, DateTime dateTime, int durationMin, double? distanceKm, int estimatedKcal
});




}
/// @nodoc
class _$CardioEntryCopyWithImpl<$Res>
    implements $CardioEntryCopyWith<$Res> {
  _$CardioEntryCopyWithImpl(this._self, this._then);

  final CardioEntry _self;
  final $Res Function(CardioEntry) _then;

/// Create a copy of CardioEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? modalityId = null,Object? dateTime = null,Object? durationMin = null,Object? distanceKm = freezed,Object? estimatedKcal = null,}) {
  return _then(CardioEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,modalityId: null == modalityId ? _self.modalityId : modalityId // ignore: cast_nullable_to_non_nullable
as String,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,estimatedKcal: null == estimatedKcal ? _self.estimatedKcal : estimatedKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CardioEntry].
extension CardioEntryPatterns on CardioEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardioEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardioEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardioEntry value)  $default,){
final _that = this;
switch (_that) {
case _CardioEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardioEntry value)?  $default,){
final _that = this;
switch (_that) {
case _CardioEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String modalityId,  DateTime dateTime,  int durationMin,  double? distanceKm,  int estimatedKcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardioEntry() when $default != null:
return $default(_that.id,_that.modalityId,_that.dateTime,_that.durationMin,_that.distanceKm,_that.estimatedKcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String modalityId,  DateTime dateTime,  int durationMin,  double? distanceKm,  int estimatedKcal)  $default,) {final _that = this;
switch (_that) {
case _CardioEntry():
return $default(_that.id,_that.modalityId,_that.dateTime,_that.durationMin,_that.distanceKm,_that.estimatedKcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String modalityId,  DateTime dateTime,  int durationMin,  double? distanceKm,  int estimatedKcal)?  $default,) {final _that = this;
switch (_that) {
case _CardioEntry() when $default != null:
return $default(_that.id,_that.modalityId,_that.dateTime,_that.durationMin,_that.distanceKm,_that.estimatedKcal);case _:
  return null;

}
}

}

/// @nodoc


class _CardioEntry implements CardioEntry {
  const _CardioEntry({this.id = '', required this.modalityId, required this.dateTime, required this.durationMin, this.distanceKm, required this.estimatedKcal});
  

/// Vazio antes de gravar; o repositório gera o id.
@override@JsonKey() final  String id;
@override final  String modalityId;
@override final  DateTime dateTime;
@override final  int durationMin;
@override final  double? distanceKm;
@override final  int estimatedKcal;

/// Create a copy of CardioEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardioEntryCopyWith<_CardioEntry> get copyWith => __$CardioEntryCopyWithImpl<_CardioEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardioEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.modalityId, modalityId) || other.modalityId == modalityId)&&(identical(other.dateTime, dateTime) || other.dateTime == dateTime)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.estimatedKcal, estimatedKcal) || other.estimatedKcal == estimatedKcal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,modalityId,dateTime,durationMin,distanceKm,estimatedKcal);
}

@override
String toString() {
    return 'CardioEntry(id: $id, modalityId: $modalityId, dateTime: $dateTime, durationMin: $durationMin, distanceKm: $distanceKm, estimatedKcal: $estimatedKcal)';
}


}

/// @nodoc
abstract mixin class _$CardioEntryCopyWith<$Res> implements $CardioEntryCopyWith<$Res> {
  factory _$CardioEntryCopyWith(_CardioEntry value, $Res Function(_CardioEntry) _then) = __$CardioEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String modalityId, DateTime dateTime, int durationMin, double? distanceKm, int estimatedKcal
});




}
/// @nodoc
class __$CardioEntryCopyWithImpl<$Res>
    implements _$CardioEntryCopyWith<$Res> {
  __$CardioEntryCopyWithImpl(this._self, this._then);

  final _CardioEntry _self;
  final $Res Function(_CardioEntry) _then;

/// Create a copy of CardioEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? modalityId = null,Object? dateTime = null,Object? durationMin = null,Object? distanceKm = freezed,Object? estimatedKcal = null,}) {
  return _then(_CardioEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,modalityId: null == modalityId ? _self.modalityId : modalityId // ignore: cast_nullable_to_non_nullable
as String,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,estimatedKcal: null == estimatedKcal ? _self.estimatedKcal : estimatedKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
