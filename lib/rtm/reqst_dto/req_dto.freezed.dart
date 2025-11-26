// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'req_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RtmRequestDto {

 String get task; String get value; String get agentId;
/// Create a copy of RtmRequestDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RtmRequestDtoCopyWith<RtmRequestDto> get copyWith => _$RtmRequestDtoCopyWithImpl<RtmRequestDto>(this as RtmRequestDto, _$identity);

  /// Serializes this RtmRequestDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RtmRequestDto&&(identical(other.task, task) || other.task == task)&&(identical(other.value, value) || other.value == value)&&(identical(other.agentId, agentId) || other.agentId == agentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,task,value,agentId);

@override
String toString() {
  return 'RtmRequestDto(task: $task, value: $value, agentId: $agentId)';
}


}

/// @nodoc
abstract mixin class $RtmRequestDtoCopyWith<$Res>  {
  factory $RtmRequestDtoCopyWith(RtmRequestDto value, $Res Function(RtmRequestDto) _then) = _$RtmRequestDtoCopyWithImpl;
@useResult
$Res call({
 String task, String value, String agentId
});




}
/// @nodoc
class _$RtmRequestDtoCopyWithImpl<$Res>
    implements $RtmRequestDtoCopyWith<$Res> {
  _$RtmRequestDtoCopyWithImpl(this._self, this._then);

  final RtmRequestDto _self;
  final $Res Function(RtmRequestDto) _then;

/// Create a copy of RtmRequestDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? task = null,Object? value = null,Object? agentId = null,}) {
  return _then(_self.copyWith(
task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,agentId: null == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RtmRequestDto].
extension RtmRequestDtoPatterns on RtmRequestDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RtmRequestDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RtmRequestDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RtmRequestDto value)  $default,){
final _that = this;
switch (_that) {
case _RtmRequestDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RtmRequestDto value)?  $default,){
final _that = this;
switch (_that) {
case _RtmRequestDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String task,  String value,  String agentId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RtmRequestDto() when $default != null:
return $default(_that.task,_that.value,_that.agentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String task,  String value,  String agentId)  $default,) {final _that = this;
switch (_that) {
case _RtmRequestDto():
return $default(_that.task,_that.value,_that.agentId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String task,  String value,  String agentId)?  $default,) {final _that = this;
switch (_that) {
case _RtmRequestDto() when $default != null:
return $default(_that.task,_that.value,_that.agentId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RtmRequestDto extends RtmRequestDto {
  const _RtmRequestDto({required this.task, required this.value, required this.agentId}): super._();
  factory _RtmRequestDto.fromJson(Map<String, dynamic> json) => _$RtmRequestDtoFromJson(json);

@override final  String task;
@override final  String value;
@override final  String agentId;

/// Create a copy of RtmRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RtmRequestDtoCopyWith<_RtmRequestDto> get copyWith => __$RtmRequestDtoCopyWithImpl<_RtmRequestDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RtmRequestDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RtmRequestDto&&(identical(other.task, task) || other.task == task)&&(identical(other.value, value) || other.value == value)&&(identical(other.agentId, agentId) || other.agentId == agentId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,task,value,agentId);

@override
String toString() {
  return 'RtmRequestDto(task: $task, value: $value, agentId: $agentId)';
}


}

/// @nodoc
abstract mixin class _$RtmRequestDtoCopyWith<$Res> implements $RtmRequestDtoCopyWith<$Res> {
  factory _$RtmRequestDtoCopyWith(_RtmRequestDto value, $Res Function(_RtmRequestDto) _then) = __$RtmRequestDtoCopyWithImpl;
@override @useResult
$Res call({
 String task, String value, String agentId
});




}
/// @nodoc
class __$RtmRequestDtoCopyWithImpl<$Res>
    implements _$RtmRequestDtoCopyWith<$Res> {
  __$RtmRequestDtoCopyWithImpl(this._self, this._then);

  final _RtmRequestDto _self;
  final $Res Function(_RtmRequestDto) _then;

/// Create a copy of RtmRequestDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? task = null,Object? value = null,Object? agentId = null,}) {
  return _then(_RtmRequestDto(
task: null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,agentId: null == agentId ? _self.agentId : agentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
