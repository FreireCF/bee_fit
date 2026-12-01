// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserProfile {

 String get name; String get email; Sex get sex; int get age; double get weightKg; int get heightCm; ActivityLevel get activityLevel; Goal get goal; int get calculatedCalorieGoal; int? get manualCalorieGoal; bool get reminderEnabled; String get reminderTime; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProfileCopyWith<UserProfile> get copyWith => _$UserProfileCopyWithImpl<UserProfile>(this as UserProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProfile&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.sex, _this.sex) || other.sex == _this.sex)&&(identical(other.age, _this.age) || other.age == _this.age)&&(identical(other.weightKg, _this.weightKg) || other.weightKg == _this.weightKg)&&(identical(other.heightCm, _this.heightCm) || other.heightCm == _this.heightCm)&&(identical(other.activityLevel, _this.activityLevel) || other.activityLevel == _this.activityLevel)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.calculatedCalorieGoal, _this.calculatedCalorieGoal) || other.calculatedCalorieGoal == _this.calculatedCalorieGoal)&&(identical(other.manualCalorieGoal, _this.manualCalorieGoal) || other.manualCalorieGoal == _this.manualCalorieGoal)&&(identical(other.reminderEnabled, _this.reminderEnabled) || other.reminderEnabled == _this.reminderEnabled)&&(identical(other.reminderTime, _this.reminderTime) || other.reminderTime == _this.reminderTime)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as UserProfile;
  return Object.hash(runtimeType,_this.name,_this.email,_this.sex,_this.age,_this.weightKg,_this.heightCm,_this.activityLevel,_this.goal,_this.calculatedCalorieGoal,_this.manualCalorieGoal,_this.reminderEnabled,_this.reminderTime,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UserProfile;
  return 'UserProfile(name: ${_this.name}, email: ${_this.email}, sex: ${_this.sex}, age: ${_this.age}, weightKg: ${_this.weightKg}, heightCm: ${_this.heightCm}, activityLevel: ${_this.activityLevel}, goal: ${_this.goal}, calculatedCalorieGoal: ${_this.calculatedCalorieGoal}, manualCalorieGoal: ${_this.manualCalorieGoal}, reminderEnabled: ${_this.reminderEnabled}, reminderTime: ${_this.reminderTime}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserProfileCopyWith<$Res>  {
  factory $UserProfileCopyWith(UserProfile value, $Res Function(UserProfile) _then) = _$UserProfileCopyWithImpl;
@useResult
$Res call({
 String name, String email, Sex sex, int age, double weightKg, int heightCm, ActivityLevel activityLevel, Goal goal, int calculatedCalorieGoal, int? manualCalorieGoal, bool reminderEnabled, String reminderTime, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$UserProfileCopyWithImpl<$Res>
    implements $UserProfileCopyWith<$Res> {
  _$UserProfileCopyWithImpl(this._self, this._then);

  final UserProfile _self;
  final $Res Function(UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? sex = null,Object? age = null,Object? weightKg = null,Object? heightCm = null,Object? activityLevel = null,Object? goal = null,Object? calculatedCalorieGoal = null,Object? manualCalorieGoal = freezed,Object? reminderEnabled = null,Object? reminderTime = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(UserProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as Sex,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as int,activityLevel: null == activityLevel ? _self.activityLevel : activityLevel // ignore: cast_nullable_to_non_nullable
as ActivityLevel,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as Goal,calculatedCalorieGoal: null == calculatedCalorieGoal ? _self.calculatedCalorieGoal : calculatedCalorieGoal // ignore: cast_nullable_to_non_nullable
as int,manualCalorieGoal: freezed == manualCalorieGoal ? _self.manualCalorieGoal : manualCalorieGoal // ignore: cast_nullable_to_non_nullable
as int?,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderTime: null == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProfile].
extension UserProfilePatterns on UserProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProfile value)  $default,){
final _that = this;
switch (_that) {
case _UserProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProfile value)?  $default,){
final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  Sex sex,  int age,  double weightKg,  int heightCm,  ActivityLevel activityLevel,  Goal goal,  int calculatedCalorieGoal,  int? manualCalorieGoal,  bool reminderEnabled,  String reminderTime,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.name,_that.email,_that.sex,_that.age,_that.weightKg,_that.heightCm,_that.activityLevel,_that.goal,_that.calculatedCalorieGoal,_that.manualCalorieGoal,_that.reminderEnabled,_that.reminderTime,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  Sex sex,  int age,  double weightKg,  int heightCm,  ActivityLevel activityLevel,  Goal goal,  int calculatedCalorieGoal,  int? manualCalorieGoal,  bool reminderEnabled,  String reminderTime,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserProfile():
return $default(_that.name,_that.email,_that.sex,_that.age,_that.weightKg,_that.heightCm,_that.activityLevel,_that.goal,_that.calculatedCalorieGoal,_that.manualCalorieGoal,_that.reminderEnabled,_that.reminderTime,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  Sex sex,  int age,  double weightKg,  int heightCm,  ActivityLevel activityLevel,  Goal goal,  int calculatedCalorieGoal,  int? manualCalorieGoal,  bool reminderEnabled,  String reminderTime,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserProfile() when $default != null:
return $default(_that.name,_that.email,_that.sex,_that.age,_that.weightKg,_that.heightCm,_that.activityLevel,_that.goal,_that.calculatedCalorieGoal,_that.manualCalorieGoal,_that.reminderEnabled,_that.reminderTime,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _UserProfile extends UserProfile {
  const _UserProfile({required this.name, required this.email, required this.sex, required this.age, required this.weightKg, required this.heightCm, required this.activityLevel, required this.goal, required this.calculatedCalorieGoal, this.manualCalorieGoal, this.reminderEnabled = false, this.reminderTime = UserProfile.defaultReminderTime, required this.createdAt, required this.updatedAt}): super._();
  

@override final  String name;
@override final  String email;
@override final  Sex sex;
@override final  int age;
@override final  double weightKg;
@override final  int heightCm;
@override final  ActivityLevel activityLevel;
@override final  Goal goal;
@override final  int calculatedCalorieGoal;
@override final  int? manualCalorieGoal;
@override@JsonKey() final  bool reminderEnabled;
@override@JsonKey() final  String reminderTime;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProfileCopyWith<_UserProfile> get copyWith => __$UserProfileCopyWithImpl<_UserProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProfile&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.sex, sex) || other.sex == sex)&&(identical(other.age, age) || other.age == age)&&(identical(other.weightKg, weightKg) || other.weightKg == weightKg)&&(identical(other.heightCm, heightCm) || other.heightCm == heightCm)&&(identical(other.activityLevel, activityLevel) || other.activityLevel == activityLevel)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.calculatedCalorieGoal, calculatedCalorieGoal) || other.calculatedCalorieGoal == calculatedCalorieGoal)&&(identical(other.manualCalorieGoal, manualCalorieGoal) || other.manualCalorieGoal == manualCalorieGoal)&&(identical(other.reminderEnabled, reminderEnabled) || other.reminderEnabled == reminderEnabled)&&(identical(other.reminderTime, reminderTime) || other.reminderTime == reminderTime)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,email,sex,age,weightKg,heightCm,activityLevel,goal,calculatedCalorieGoal,manualCalorieGoal,reminderEnabled,reminderTime,createdAt,updatedAt);
}

@override
String toString() {
    return 'UserProfile(name: $name, email: $email, sex: $sex, age: $age, weightKg: $weightKg, heightCm: $heightCm, activityLevel: $activityLevel, goal: $goal, calculatedCalorieGoal: $calculatedCalorieGoal, manualCalorieGoal: $manualCalorieGoal, reminderEnabled: $reminderEnabled, reminderTime: $reminderTime, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserProfileCopyWith<$Res> implements $UserProfileCopyWith<$Res> {
  factory _$UserProfileCopyWith(_UserProfile value, $Res Function(_UserProfile) _then) = __$UserProfileCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, Sex sex, int age, double weightKg, int heightCm, ActivityLevel activityLevel, Goal goal, int calculatedCalorieGoal, int? manualCalorieGoal, bool reminderEnabled, String reminderTime, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$UserProfileCopyWithImpl<$Res>
    implements _$UserProfileCopyWith<$Res> {
  __$UserProfileCopyWithImpl(this._self, this._then);

  final _UserProfile _self;
  final $Res Function(_UserProfile) _then;

/// Create a copy of UserProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? sex = null,Object? age = null,Object? weightKg = null,Object? heightCm = null,Object? activityLevel = null,Object? goal = null,Object? calculatedCalorieGoal = null,Object? manualCalorieGoal = freezed,Object? reminderEnabled = null,Object? reminderTime = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_UserProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,sex: null == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as Sex,age: null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,weightKg: null == weightKg ? _self.weightKg : weightKg // ignore: cast_nullable_to_non_nullable
as double,heightCm: null == heightCm ? _self.heightCm : heightCm // ignore: cast_nullable_to_non_nullable
as int,activityLevel: null == activityLevel ? _self.activityLevel : activityLevel // ignore: cast_nullable_to_non_nullable
as ActivityLevel,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as Goal,calculatedCalorieGoal: null == calculatedCalorieGoal ? _self.calculatedCalorieGoal : calculatedCalorieGoal // ignore: cast_nullable_to_non_nullable
as int,manualCalorieGoal: freezed == manualCalorieGoal ? _self.manualCalorieGoal : manualCalorieGoal // ignore: cast_nullable_to_non_nullable
as int?,reminderEnabled: null == reminderEnabled ? _self.reminderEnabled : reminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderTime: null == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
