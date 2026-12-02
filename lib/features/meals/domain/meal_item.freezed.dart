// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MealItem {

 String get name; double get grams; double get kcal; double get protein; double get carbs; double get fat; MealItemSource get source;
/// Create a copy of MealItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealItemCopyWith<MealItem> get copyWith => _$MealItemCopyWithImpl<MealItem>(this as MealItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealItem&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.grams, _this.grams) || other.grams == _this.grams)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.carbs, _this.carbs) || other.carbs == _this.carbs)&&(identical(other.fat, _this.fat) || other.fat == _this.fat)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as MealItem;
  return Object.hash(runtimeType,_this.name,_this.grams,_this.kcal,_this.protein,_this.carbs,_this.fat,_this.source);
}

@override
String toString() {
  final _this = this as MealItem;
  return 'MealItem(name: ${_this.name}, grams: ${_this.grams}, kcal: ${_this.kcal}, protein: ${_this.protein}, carbs: ${_this.carbs}, fat: ${_this.fat}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $MealItemCopyWith<$Res>  {
  factory $MealItemCopyWith(MealItem value, $Res Function(MealItem) _then) = _$MealItemCopyWithImpl;
@useResult
$Res call({
 String name, double grams, double kcal, double protein, double carbs, double fat, MealItemSource source
});




}
/// @nodoc
class _$MealItemCopyWithImpl<$Res>
    implements $MealItemCopyWith<$Res> {
  _$MealItemCopyWithImpl(this._self, this._then);

  final MealItem _self;
  final $Res Function(MealItem) _then;

/// Create a copy of MealItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? grams = null,Object? kcal = null,Object? protein = null,Object? carbs = null,Object? fat = null,Object? source = null,}) {
  return _then(MealItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MealItemSource,
  ));
}

}


/// Adds pattern-matching-related methods to [MealItem].
extension MealItemPatterns on MealItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealItem value)  $default,){
final _that = this;
switch (_that) {
case _MealItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealItem value)?  $default,){
final _that = this;
switch (_that) {
case _MealItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double grams,  double kcal,  double protein,  double carbs,  double fat,  MealItemSource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealItem() when $default != null:
return $default(_that.name,_that.grams,_that.kcal,_that.protein,_that.carbs,_that.fat,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double grams,  double kcal,  double protein,  double carbs,  double fat,  MealItemSource source)  $default,) {final _that = this;
switch (_that) {
case _MealItem():
return $default(_that.name,_that.grams,_that.kcal,_that.protein,_that.carbs,_that.fat,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double grams,  double kcal,  double protein,  double carbs,  double fat,  MealItemSource source)?  $default,) {final _that = this;
switch (_that) {
case _MealItem() when $default != null:
return $default(_that.name,_that.grams,_that.kcal,_that.protein,_that.carbs,_that.fat,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _MealItem implements MealItem {
  const _MealItem({required this.name, required this.grams, required this.kcal, required this.protein, required this.carbs, required this.fat, required this.source});
  

@override final  String name;
@override final  double grams;
@override final  double kcal;
@override final  double protein;
@override final  double carbs;
@override final  double fat;
@override final  MealItemSource source;

/// Create a copy of MealItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealItemCopyWith<_MealItem> get copyWith => __$MealItemCopyWithImpl<_MealItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealItem&&(identical(other.name, name) || other.name == name)&&(identical(other.grams, grams) || other.grams == grams)&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.carbs, carbs) || other.carbs == carbs)&&(identical(other.fat, fat) || other.fat == fat)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,grams,kcal,protein,carbs,fat,source);
}

@override
String toString() {
    return 'MealItem(name: $name, grams: $grams, kcal: $kcal, protein: $protein, carbs: $carbs, fat: $fat, source: $source)';
}


}

/// @nodoc
abstract mixin class _$MealItemCopyWith<$Res> implements $MealItemCopyWith<$Res> {
  factory _$MealItemCopyWith(_MealItem value, $Res Function(_MealItem) _then) = __$MealItemCopyWithImpl;
@override @useResult
$Res call({
 String name, double grams, double kcal, double protein, double carbs, double fat, MealItemSource source
});




}
/// @nodoc
class __$MealItemCopyWithImpl<$Res>
    implements _$MealItemCopyWith<$Res> {
  __$MealItemCopyWithImpl(this._self, this._then);

  final _MealItem _self;
  final $Res Function(_MealItem) _then;

/// Create a copy of MealItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? grams = null,Object? kcal = null,Object? protein = null,Object? carbs = null,Object? fat = null,Object? source = null,}) {
  return _then(_MealItem(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MealItemSource,
  ));
}


}

/// @nodoc
mixin _$NutritionTotals {

 double get kcal; double get protein; double get carbs; double get fat;
/// Create a copy of NutritionTotals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NutritionTotalsCopyWith<NutritionTotals> get copyWith => _$NutritionTotalsCopyWithImpl<NutritionTotals>(this as NutritionTotals, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NutritionTotals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NutritionTotals&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.protein, _this.protein) || other.protein == _this.protein)&&(identical(other.carbs, _this.carbs) || other.carbs == _this.carbs)&&(identical(other.fat, _this.fat) || other.fat == _this.fat));
}


@override
int get hashCode {
  final _this = this as NutritionTotals;
  return Object.hash(runtimeType,_this.kcal,_this.protein,_this.carbs,_this.fat);
}

@override
String toString() {
  final _this = this as NutritionTotals;
  return 'NutritionTotals(kcal: ${_this.kcal}, protein: ${_this.protein}, carbs: ${_this.carbs}, fat: ${_this.fat})';
}


}

/// @nodoc
abstract mixin class $NutritionTotalsCopyWith<$Res>  {
  factory $NutritionTotalsCopyWith(NutritionTotals value, $Res Function(NutritionTotals) _then) = _$NutritionTotalsCopyWithImpl;
@useResult
$Res call({
 double kcal, double protein, double carbs, double fat
});




}
/// @nodoc
class _$NutritionTotalsCopyWithImpl<$Res>
    implements $NutritionTotalsCopyWith<$Res> {
  _$NutritionTotalsCopyWithImpl(this._self, this._then);

  final NutritionTotals _self;
  final $Res Function(NutritionTotals) _then;

/// Create a copy of NutritionTotals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kcal = null,Object? protein = null,Object? carbs = null,Object? fat = null,}) {
  return _then(NutritionTotals(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [NutritionTotals].
extension NutritionTotalsPatterns on NutritionTotals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NutritionTotals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NutritionTotals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NutritionTotals value)  $default,){
final _that = this;
switch (_that) {
case _NutritionTotals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NutritionTotals value)?  $default,){
final _that = this;
switch (_that) {
case _NutritionTotals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double kcal,  double protein,  double carbs,  double fat)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NutritionTotals() when $default != null:
return $default(_that.kcal,_that.protein,_that.carbs,_that.fat);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double kcal,  double protein,  double carbs,  double fat)  $default,) {final _that = this;
switch (_that) {
case _NutritionTotals():
return $default(_that.kcal,_that.protein,_that.carbs,_that.fat);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double kcal,  double protein,  double carbs,  double fat)?  $default,) {final _that = this;
switch (_that) {
case _NutritionTotals() when $default != null:
return $default(_that.kcal,_that.protein,_that.carbs,_that.fat);case _:
  return null;

}
}

}

/// @nodoc


class _NutritionTotals extends NutritionTotals {
  const _NutritionTotals({this.kcal = 0, this.protein = 0, this.carbs = 0, this.fat = 0}): super._();
  

@override@JsonKey() final  double kcal;
@override@JsonKey() final  double protein;
@override@JsonKey() final  double carbs;
@override@JsonKey() final  double fat;

/// Create a copy of NutritionTotals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NutritionTotalsCopyWith<_NutritionTotals> get copyWith => __$NutritionTotalsCopyWithImpl<_NutritionTotals>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NutritionTotals&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.protein, protein) || other.protein == protein)&&(identical(other.carbs, carbs) || other.carbs == carbs)&&(identical(other.fat, fat) || other.fat == fat));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kcal,protein,carbs,fat);
}

@override
String toString() {
    return 'NutritionTotals(kcal: $kcal, protein: $protein, carbs: $carbs, fat: $fat)';
}


}

/// @nodoc
abstract mixin class _$NutritionTotalsCopyWith<$Res> implements $NutritionTotalsCopyWith<$Res> {
  factory _$NutritionTotalsCopyWith(_NutritionTotals value, $Res Function(_NutritionTotals) _then) = __$NutritionTotalsCopyWithImpl;
@override @useResult
$Res call({
 double kcal, double protein, double carbs, double fat
});




}
/// @nodoc
class __$NutritionTotalsCopyWithImpl<$Res>
    implements _$NutritionTotalsCopyWith<$Res> {
  __$NutritionTotalsCopyWithImpl(this._self, this._then);

  final _NutritionTotals _self;
  final $Res Function(_NutritionTotals) _then;

/// Create a copy of NutritionTotals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kcal = null,Object? protein = null,Object? carbs = null,Object? fat = null,}) {
  return _then(_NutritionTotals(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,protein: null == protein ? _self.protein : protein // ignore: cast_nullable_to_non_nullable
as double,carbs: null == carbs ? _self.carbs : carbs // ignore: cast_nullable_to_non_nullable
as double,fat: null == fat ? _self.fat : fat // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
