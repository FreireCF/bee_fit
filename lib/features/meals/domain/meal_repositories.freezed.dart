// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_repositories.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealAnalysis {

 List<MealItem> get items;/// Observação curta da IA sobre incertezas, se houver.
 String? get note;
/// Create a copy of MealAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealAnalysisCopyWith<MealAnalysis> get copyWith => _$MealAnalysisCopyWithImpl<MealAnalysis>(this as MealAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealAnalysis&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.note, _this.note) || other.note == _this.note));
}


@override
int get hashCode {
  final _this = this as MealAnalysis;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.note);
}

@override
String toString() {
  final _this = this as MealAnalysis;
  return 'MealAnalysis(items: ${_this.items}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $MealAnalysisCopyWith<$Res>  {
  factory $MealAnalysisCopyWith(MealAnalysis value, $Res Function(MealAnalysis) _then) = _$MealAnalysisCopyWithImpl;
@useResult
$Res call({
 List<MealItem> items, String? note
});




}
/// @nodoc
class _$MealAnalysisCopyWithImpl<$Res>
    implements $MealAnalysisCopyWith<$Res> {
  _$MealAnalysisCopyWithImpl(this._self, this._then);

  final MealAnalysis _self;
  final $Res Function(MealAnalysis) _then;

/// Create a copy of MealAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? note = freezed,}) {
  return _then(MealAnalysis(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<MealItem>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MealAnalysis].
extension MealAnalysisPatterns on MealAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _MealAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _MealAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MealItem> items,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealAnalysis() when $default != null:
return $default(_that.items,_that.note);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MealItem> items,  String? note)  $default,) {final _that = this;
switch (_that) {
case _MealAnalysis():
return $default(_that.items,_that.note);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MealItem> items,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _MealAnalysis() when $default != null:
return $default(_that.items,_that.note);case _:
  return null;

}
}

}

/// @nodoc


class _MealAnalysis implements MealAnalysis {
  const _MealAnalysis({required  List<MealItem> items, this.note}): _items = items;
  

 final  List<MealItem> _items;
@override List<MealItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Observação curta da IA sobre incertezas, se houver.
@override final  String? note;

/// Create a copy of MealAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealAnalysisCopyWith<_MealAnalysis> get copyWith => __$MealAnalysisCopyWithImpl<_MealAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealAnalysis&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.note, note) || other.note == note));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),note);
}

@override
String toString() {
    return 'MealAnalysis(items: $items, note: $note)';
}


}

/// @nodoc
abstract mixin class _$MealAnalysisCopyWith<$Res> implements $MealAnalysisCopyWith<$Res> {
  factory _$MealAnalysisCopyWith(_MealAnalysis value, $Res Function(_MealAnalysis) _then) = __$MealAnalysisCopyWithImpl;
@override @useResult
$Res call({
 List<MealItem> items, String? note
});




}
/// @nodoc
class __$MealAnalysisCopyWithImpl<$Res>
    implements _$MealAnalysisCopyWith<$Res> {
  __$MealAnalysisCopyWithImpl(this._self, this._then);

  final _MealAnalysis _self;
  final $Res Function(_MealAnalysis) _then;

/// Create a copy of MealAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? note = freezed,}) {
  return _then(_MealAnalysis(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<MealItem>,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
