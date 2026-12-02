// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_form_controller.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EditableMealItem {

 MealItem get original; MealItem get current;
/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EditableMealItemCopyWith<EditableMealItem> get copyWith => _$EditableMealItemCopyWithImpl<EditableMealItem>(this as EditableMealItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EditableMealItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EditableMealItem&&(identical(other.original, _this.original) || other.original == _this.original)&&(identical(other.current, _this.current) || other.current == _this.current));
}


@override
int get hashCode {
  final _this = this as EditableMealItem;
  return Object.hash(runtimeType,_this.original,_this.current);
}

@override
String toString() {
  final _this = this as EditableMealItem;
  return 'EditableMealItem(original: ${_this.original}, current: ${_this.current})';
}


}

/// @nodoc
abstract mixin class $EditableMealItemCopyWith<$Res>  {
  factory $EditableMealItemCopyWith(EditableMealItem value, $Res Function(EditableMealItem) _then) = _$EditableMealItemCopyWithImpl;
@useResult
$Res call({
 MealItem original, MealItem current
});


$MealItemCopyWith<$Res> get original;$MealItemCopyWith<$Res> get current;

}
/// @nodoc
class _$EditableMealItemCopyWithImpl<$Res>
    implements $EditableMealItemCopyWith<$Res> {
  _$EditableMealItemCopyWithImpl(this._self, this._then);

  final EditableMealItem _self;
  final $Res Function(EditableMealItem) _then;

/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? original = null,Object? current = null,}) {
  return _then(EditableMealItem(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as MealItem,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as MealItem,
  ));
}
/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealItemCopyWith<$Res> get original {
  
  return $MealItemCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealItemCopyWith<$Res> get current {
  
  return $MealItemCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}


/// Adds pattern-matching-related methods to [EditableMealItem].
extension EditableMealItemPatterns on EditableMealItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EditableMealItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EditableMealItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EditableMealItem value)  $default,){
final _that = this;
switch (_that) {
case _EditableMealItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EditableMealItem value)?  $default,){
final _that = this;
switch (_that) {
case _EditableMealItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MealItem original,  MealItem current)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EditableMealItem() when $default != null:
return $default(_that.original,_that.current);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MealItem original,  MealItem current)  $default,) {final _that = this;
switch (_that) {
case _EditableMealItem():
return $default(_that.original,_that.current);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MealItem original,  MealItem current)?  $default,) {final _that = this;
switch (_that) {
case _EditableMealItem() when $default != null:
return $default(_that.original,_that.current);case _:
  return null;

}
}

}

/// @nodoc


class _EditableMealItem implements EditableMealItem {
  const _EditableMealItem({required this.original, required this.current});
  

@override final  MealItem original;
@override final  MealItem current;

/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EditableMealItemCopyWith<_EditableMealItem> get copyWith => __$EditableMealItemCopyWithImpl<_EditableMealItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EditableMealItem&&(identical(other.original, original) || other.original == original)&&(identical(other.current, current) || other.current == current));
}


@override
int get hashCode {
    return Object.hash(runtimeType,original,current);
}

@override
String toString() {
    return 'EditableMealItem(original: $original, current: $current)';
}


}

/// @nodoc
abstract mixin class _$EditableMealItemCopyWith<$Res> implements $EditableMealItemCopyWith<$Res> {
  factory _$EditableMealItemCopyWith(_EditableMealItem value, $Res Function(_EditableMealItem) _then) = __$EditableMealItemCopyWithImpl;
@override @useResult
$Res call({
 MealItem original, MealItem current
});


@override $MealItemCopyWith<$Res> get original;@override $MealItemCopyWith<$Res> get current;

}
/// @nodoc
class __$EditableMealItemCopyWithImpl<$Res>
    implements _$EditableMealItemCopyWith<$Res> {
  __$EditableMealItemCopyWithImpl(this._self, this._then);

  final _EditableMealItem _self;
  final $Res Function(_EditableMealItem) _then;

/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? original = null,Object? current = null,}) {
  return _then(_EditableMealItem(
original: null == original ? _self.original : original // ignore: cast_nullable_to_non_nullable
as MealItem,current: null == current ? _self.current : current // ignore: cast_nullable_to_non_nullable
as MealItem,
  ));
}

/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealItemCopyWith<$Res> get original {
  
  return $MealItemCopyWith<$Res>(_self.original, (value) {
    return _then(_self.copyWith(original: value));
  });
}/// Create a copy of EditableMealItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealItemCopyWith<$Res> get current {
  
  return $MealItemCopyWith<$Res>(_self.current, (value) {
    return _then(_self.copyWith(current: value));
  });
}
}

/// @nodoc
mixin _$MealFormState {

/// Id da refeição em edição; `null` na T08.
 String? get mealId; MealType get type;/// O usuário escolheu o tipo: a hora não muda mais a pré-seleção.
 bool get typeChosen; DateTime get dateTime; List<EditableMealItem> get items;/// Origem da última análise (texto ou foto) nesta edição.
 MealSource? get lastAnalysis;/// Origem já gravada (edição).
 MealSource? get previousSource; DateTime? get createdAt; AnalysisStatus get analysis; String? get analysisError;/// A falha permite repetir a mesma análise (não vale para a chave).
 bool get canRetry;/// Tipo da análise que falhou (repetir texto ou abrir a foto de novo).
 MealSource? get failedAnalysis; String? get lastText; String? get note; bool get saving;/// Valores iniciais, para saber se houve alteração (T09).
 MealType get initialType; DateTime get initialDateTime; List<MealItem> get initialItems;
/// Create a copy of MealFormState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealFormStateCopyWith<MealFormState> get copyWith => _$MealFormStateCopyWithImpl<MealFormState>(this as MealFormState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MealFormState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealFormState&&(identical(other.mealId, _this.mealId) || other.mealId == _this.mealId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.typeChosen, _this.typeChosen) || other.typeChosen == _this.typeChosen)&&(identical(other.dateTime, _this.dateTime) || other.dateTime == _this.dateTime)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.lastAnalysis, _this.lastAnalysis) || other.lastAnalysis == _this.lastAnalysis)&&(identical(other.previousSource, _this.previousSource) || other.previousSource == _this.previousSource)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.analysis, _this.analysis) || other.analysis == _this.analysis)&&(identical(other.analysisError, _this.analysisError) || other.analysisError == _this.analysisError)&&(identical(other.canRetry, _this.canRetry) || other.canRetry == _this.canRetry)&&(identical(other.failedAnalysis, _this.failedAnalysis) || other.failedAnalysis == _this.failedAnalysis)&&(identical(other.lastText, _this.lastText) || other.lastText == _this.lastText)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.initialType, _this.initialType) || other.initialType == _this.initialType)&&(identical(other.initialDateTime, _this.initialDateTime) || other.initialDateTime == _this.initialDateTime)&&const DeepCollectionEquality().equals(other.initialItems, _this.initialItems));
}


@override
int get hashCode {
  final _this = this as MealFormState;
  return Object.hash(runtimeType,_this.mealId,_this.type,_this.typeChosen,_this.dateTime,const DeepCollectionEquality().hash(_this.items),_this.lastAnalysis,_this.previousSource,_this.createdAt,_this.analysis,_this.analysisError,_this.canRetry,_this.failedAnalysis,_this.lastText,_this.note,_this.saving,_this.initialType,_this.initialDateTime,const DeepCollectionEquality().hash(_this.initialItems));
}

@override
String toString() {
  final _this = this as MealFormState;
  return 'MealFormState(mealId: ${_this.mealId}, type: ${_this.type}, typeChosen: ${_this.typeChosen}, dateTime: ${_this.dateTime}, items: ${_this.items}, lastAnalysis: ${_this.lastAnalysis}, previousSource: ${_this.previousSource}, createdAt: ${_this.createdAt}, analysis: ${_this.analysis}, analysisError: ${_this.analysisError}, canRetry: ${_this.canRetry}, failedAnalysis: ${_this.failedAnalysis}, lastText: ${_this.lastText}, note: ${_this.note}, saving: ${_this.saving}, initialType: ${_this.initialType}, initialDateTime: ${_this.initialDateTime}, initialItems: ${_this.initialItems})';
}


}

/// @nodoc
abstract mixin class $MealFormStateCopyWith<$Res>  {
  factory $MealFormStateCopyWith(MealFormState value, $Res Function(MealFormState) _then) = _$MealFormStateCopyWithImpl;
@useResult
$Res call({
 String? mealId, MealType type, bool typeChosen, DateTime dateTime, List<EditableMealItem> items, MealSource? lastAnalysis, MealSource? previousSource, DateTime? createdAt, AnalysisStatus analysis, String? analysisError, bool canRetry, MealSource? failedAnalysis, String? lastText, String? note, bool saving, MealType initialType, DateTime initialDateTime, List<MealItem> initialItems
});




}
/// @nodoc
class _$MealFormStateCopyWithImpl<$Res>
    implements $MealFormStateCopyWith<$Res> {
  _$MealFormStateCopyWithImpl(this._self, this._then);

  final MealFormState _self;
  final $Res Function(MealFormState) _then;

/// Create a copy of MealFormState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mealId = freezed,Object? type = null,Object? typeChosen = null,Object? dateTime = null,Object? items = null,Object? lastAnalysis = freezed,Object? previousSource = freezed,Object? createdAt = freezed,Object? analysis = null,Object? analysisError = freezed,Object? canRetry = null,Object? failedAnalysis = freezed,Object? lastText = freezed,Object? note = freezed,Object? saving = null,Object? initialType = null,Object? initialDateTime = null,Object? initialItems = null,}) {
  return _then(MealFormState(
mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MealType,typeChosen: null == typeChosen ? _self.typeChosen : typeChosen // ignore: cast_nullable_to_non_nullable
as bool,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<EditableMealItem>,lastAnalysis: freezed == lastAnalysis ? _self.lastAnalysis : lastAnalysis // ignore: cast_nullable_to_non_nullable
as MealSource?,previousSource: freezed == previousSource ? _self.previousSource : previousSource // ignore: cast_nullable_to_non_nullable
as MealSource?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,analysis: null == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as AnalysisStatus,analysisError: freezed == analysisError ? _self.analysisError : analysisError // ignore: cast_nullable_to_non_nullable
as String?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,failedAnalysis: freezed == failedAnalysis ? _self.failedAnalysis : failedAnalysis // ignore: cast_nullable_to_non_nullable
as MealSource?,lastText: freezed == lastText ? _self.lastText : lastText // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,initialType: null == initialType ? _self.initialType : initialType // ignore: cast_nullable_to_non_nullable
as MealType,initialDateTime: null == initialDateTime ? _self.initialDateTime : initialDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,initialItems: null == initialItems ? _self.initialItems : initialItems // ignore: cast_nullable_to_non_nullable
as List<MealItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [MealFormState].
extension MealFormStatePatterns on MealFormState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealFormState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealFormState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealFormState value)  $default,){
final _that = this;
switch (_that) {
case _MealFormState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealFormState value)?  $default,){
final _that = this;
switch (_that) {
case _MealFormState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? mealId,  MealType type,  bool typeChosen,  DateTime dateTime,  List<EditableMealItem> items,  MealSource? lastAnalysis,  MealSource? previousSource,  DateTime? createdAt,  AnalysisStatus analysis,  String? analysisError,  bool canRetry,  MealSource? failedAnalysis,  String? lastText,  String? note,  bool saving,  MealType initialType,  DateTime initialDateTime,  List<MealItem> initialItems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealFormState() when $default != null:
return $default(_that.mealId,_that.type,_that.typeChosen,_that.dateTime,_that.items,_that.lastAnalysis,_that.previousSource,_that.createdAt,_that.analysis,_that.analysisError,_that.canRetry,_that.failedAnalysis,_that.lastText,_that.note,_that.saving,_that.initialType,_that.initialDateTime,_that.initialItems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? mealId,  MealType type,  bool typeChosen,  DateTime dateTime,  List<EditableMealItem> items,  MealSource? lastAnalysis,  MealSource? previousSource,  DateTime? createdAt,  AnalysisStatus analysis,  String? analysisError,  bool canRetry,  MealSource? failedAnalysis,  String? lastText,  String? note,  bool saving,  MealType initialType,  DateTime initialDateTime,  List<MealItem> initialItems)  $default,) {final _that = this;
switch (_that) {
case _MealFormState():
return $default(_that.mealId,_that.type,_that.typeChosen,_that.dateTime,_that.items,_that.lastAnalysis,_that.previousSource,_that.createdAt,_that.analysis,_that.analysisError,_that.canRetry,_that.failedAnalysis,_that.lastText,_that.note,_that.saving,_that.initialType,_that.initialDateTime,_that.initialItems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? mealId,  MealType type,  bool typeChosen,  DateTime dateTime,  List<EditableMealItem> items,  MealSource? lastAnalysis,  MealSource? previousSource,  DateTime? createdAt,  AnalysisStatus analysis,  String? analysisError,  bool canRetry,  MealSource? failedAnalysis,  String? lastText,  String? note,  bool saving,  MealType initialType,  DateTime initialDateTime,  List<MealItem> initialItems)?  $default,) {final _that = this;
switch (_that) {
case _MealFormState() when $default != null:
return $default(_that.mealId,_that.type,_that.typeChosen,_that.dateTime,_that.items,_that.lastAnalysis,_that.previousSource,_that.createdAt,_that.analysis,_that.analysisError,_that.canRetry,_that.failedAnalysis,_that.lastText,_that.note,_that.saving,_that.initialType,_that.initialDateTime,_that.initialItems);case _:
  return null;

}
}

}

/// @nodoc


class _MealFormState extends MealFormState {
  const _MealFormState({this.mealId, required this.type, this.typeChosen = false, required this.dateTime,  List<EditableMealItem> items = const [], this.lastAnalysis, this.previousSource, this.createdAt, this.analysis = AnalysisStatus.idle, this.analysisError, this.canRetry = false, this.failedAnalysis, this.lastText, this.note, this.saving = false, required this.initialType, required this.initialDateTime,  List<MealItem> initialItems = const []}): _items = items,_initialItems = initialItems,super._();
  

/// Id da refeição em edição; `null` na T08.
@override final  String? mealId;
@override final  MealType type;
/// O usuário escolheu o tipo: a hora não muda mais a pré-seleção.
@override@JsonKey() final  bool typeChosen;
@override final  DateTime dateTime;
 final  List<EditableMealItem> _items;
@override@JsonKey() List<EditableMealItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// Origem da última análise (texto ou foto) nesta edição.
@override final  MealSource? lastAnalysis;
/// Origem já gravada (edição).
@override final  MealSource? previousSource;
@override final  DateTime? createdAt;
@override@JsonKey() final  AnalysisStatus analysis;
@override final  String? analysisError;
/// A falha permite repetir a mesma análise (não vale para a chave).
@override@JsonKey() final  bool canRetry;
/// Tipo da análise que falhou (repetir texto ou abrir a foto de novo).
@override final  MealSource? failedAnalysis;
@override final  String? lastText;
@override final  String? note;
@override@JsonKey() final  bool saving;
/// Valores iniciais, para saber se houve alteração (T09).
@override final  MealType initialType;
@override final  DateTime initialDateTime;
 final  List<MealItem> _initialItems;
@override@JsonKey() List<MealItem> get initialItems {
  if (_initialItems is EqualUnmodifiableListView) return _initialItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_initialItems);
}


/// Create a copy of MealFormState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealFormStateCopyWith<_MealFormState> get copyWith => __$MealFormStateCopyWithImpl<_MealFormState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealFormState&&(identical(other.mealId, mealId) || other.mealId == mealId)&&(identical(other.type, type) || other.type == type)&&(identical(other.typeChosen, typeChosen) || other.typeChosen == typeChosen)&&(identical(other.dateTime, dateTime) || other.dateTime == dateTime)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.lastAnalysis, lastAnalysis) || other.lastAnalysis == lastAnalysis)&&(identical(other.previousSource, previousSource) || other.previousSource == previousSource)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.analysis, analysis) || other.analysis == analysis)&&(identical(other.analysisError, analysisError) || other.analysisError == analysisError)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry)&&(identical(other.failedAnalysis, failedAnalysis) || other.failedAnalysis == failedAnalysis)&&(identical(other.lastText, lastText) || other.lastText == lastText)&&(identical(other.note, note) || other.note == note)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.initialType, initialType) || other.initialType == initialType)&&(identical(other.initialDateTime, initialDateTime) || other.initialDateTime == initialDateTime)&&const DeepCollectionEquality().equals(other.initialItems, _initialItems));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mealId,type,typeChosen,dateTime,const DeepCollectionEquality().hash(_items),lastAnalysis,previousSource,createdAt,analysis,analysisError,canRetry,failedAnalysis,lastText,note,saving,initialType,initialDateTime,const DeepCollectionEquality().hash(_initialItems));
}

@override
String toString() {
    return 'MealFormState(mealId: $mealId, type: $type, typeChosen: $typeChosen, dateTime: $dateTime, items: $items, lastAnalysis: $lastAnalysis, previousSource: $previousSource, createdAt: $createdAt, analysis: $analysis, analysisError: $analysisError, canRetry: $canRetry, failedAnalysis: $failedAnalysis, lastText: $lastText, note: $note, saving: $saving, initialType: $initialType, initialDateTime: $initialDateTime, initialItems: $initialItems)';
}


}

/// @nodoc
abstract mixin class _$MealFormStateCopyWith<$Res> implements $MealFormStateCopyWith<$Res> {
  factory _$MealFormStateCopyWith(_MealFormState value, $Res Function(_MealFormState) _then) = __$MealFormStateCopyWithImpl;
@override @useResult
$Res call({
 String? mealId, MealType type, bool typeChosen, DateTime dateTime, List<EditableMealItem> items, MealSource? lastAnalysis, MealSource? previousSource, DateTime? createdAt, AnalysisStatus analysis, String? analysisError, bool canRetry, MealSource? failedAnalysis, String? lastText, String? note, bool saving, MealType initialType, DateTime initialDateTime, List<MealItem> initialItems
});




}
/// @nodoc
class __$MealFormStateCopyWithImpl<$Res>
    implements _$MealFormStateCopyWith<$Res> {
  __$MealFormStateCopyWithImpl(this._self, this._then);

  final _MealFormState _self;
  final $Res Function(_MealFormState) _then;

/// Create a copy of MealFormState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mealId = freezed,Object? type = null,Object? typeChosen = null,Object? dateTime = null,Object? items = null,Object? lastAnalysis = freezed,Object? previousSource = freezed,Object? createdAt = freezed,Object? analysis = null,Object? analysisError = freezed,Object? canRetry = null,Object? failedAnalysis = freezed,Object? lastText = freezed,Object? note = freezed,Object? saving = null,Object? initialType = null,Object? initialDateTime = null,Object? initialItems = null,}) {
  return _then(_MealFormState(
mealId: freezed == mealId ? _self.mealId : mealId // ignore: cast_nullable_to_non_nullable
as String?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MealType,typeChosen: null == typeChosen ? _self.typeChosen : typeChosen // ignore: cast_nullable_to_non_nullable
as bool,dateTime: null == dateTime ? _self.dateTime : dateTime // ignore: cast_nullable_to_non_nullable
as DateTime,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<EditableMealItem>,lastAnalysis: freezed == lastAnalysis ? _self.lastAnalysis : lastAnalysis // ignore: cast_nullable_to_non_nullable
as MealSource?,previousSource: freezed == previousSource ? _self.previousSource : previousSource // ignore: cast_nullable_to_non_nullable
as MealSource?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,analysis: null == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as AnalysisStatus,analysisError: freezed == analysisError ? _self.analysisError : analysisError // ignore: cast_nullable_to_non_nullable
as String?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,failedAnalysis: freezed == failedAnalysis ? _self.failedAnalysis : failedAnalysis // ignore: cast_nullable_to_non_nullable
as MealSource?,lastText: freezed == lastText ? _self.lastText : lastText // ignore: cast_nullable_to_non_nullable
as String?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,initialType: null == initialType ? _self.initialType : initialType // ignore: cast_nullable_to_non_nullable
as MealType,initialDateTime: null == initialDateTime ? _self.initialDateTime : initialDateTime // ignore: cast_nullable_to_non_nullable
as DateTime,initialItems: null == initialItems ? _self._initialItems : initialItems // ignore: cast_nullable_to_non_nullable
as List<MealItem>,
  ));
}


}

// dart format on
