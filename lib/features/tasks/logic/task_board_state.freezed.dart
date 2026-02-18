// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_board_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskBoardState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskBoardState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskBoardState()';
}


}

/// @nodoc
class $TaskBoardStateCopyWith<$Res>  {
$TaskBoardStateCopyWith(TaskBoardState _, $Res Function(TaskBoardState) __);
}


/// Adds pattern-matching-related methods to [TaskBoardState].
extension TaskBoardStatePatterns on TaskBoardState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TaskBoardInitial value)?  initial,TResult Function( TaskBoardLoading value)?  loading,TResult Function( TaskBoardLoaded value)?  loaded,TResult Function( TaskBoardError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TaskBoardInitial() when initial != null:
return initial(_that);case TaskBoardLoading() when loading != null:
return loading(_that);case TaskBoardLoaded() when loaded != null:
return loaded(_that);case TaskBoardError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TaskBoardInitial value)  initial,required TResult Function( TaskBoardLoading value)  loading,required TResult Function( TaskBoardLoaded value)  loaded,required TResult Function( TaskBoardError value)  error,}){
final _that = this;
switch (_that) {
case TaskBoardInitial():
return initial(_that);case TaskBoardLoading():
return loading(_that);case TaskBoardLoaded():
return loaded(_that);case TaskBoardError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TaskBoardInitial value)?  initial,TResult? Function( TaskBoardLoading value)?  loading,TResult? Function( TaskBoardLoaded value)?  loaded,TResult? Function( TaskBoardError value)?  error,}){
final _that = this;
switch (_that) {
case TaskBoardInitial() when initial != null:
return initial(_that);case TaskBoardLoading() when loading != null:
return loading(_that);case TaskBoardLoaded() when loaded != null:
return loaded(_that);case TaskBoardError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( Map<String, List<TaskEntity>> columns,  String? message)?  loaded,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TaskBoardInitial() when initial != null:
return initial();case TaskBoardLoading() when loading != null:
return loading();case TaskBoardLoaded() when loaded != null:
return loaded(_that.columns,_that.message);case TaskBoardError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( Map<String, List<TaskEntity>> columns,  String? message)  loaded,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case TaskBoardInitial():
return initial();case TaskBoardLoading():
return loading();case TaskBoardLoaded():
return loaded(_that.columns,_that.message);case TaskBoardError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( Map<String, List<TaskEntity>> columns,  String? message)?  loaded,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case TaskBoardInitial() when initial != null:
return initial();case TaskBoardLoading() when loading != null:
return loading();case TaskBoardLoaded() when loaded != null:
return loaded(_that.columns,_that.message);case TaskBoardError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class TaskBoardInitial implements TaskBoardState {
  const TaskBoardInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskBoardInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskBoardState.initial()';
}


}




/// @nodoc


class TaskBoardLoading implements TaskBoardState {
  const TaskBoardLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskBoardLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'TaskBoardState.loading()';
}


}




/// @nodoc


class TaskBoardLoaded implements TaskBoardState {
  const TaskBoardLoaded({required final  Map<String, List<TaskEntity>> columns, this.message}): _columns = columns;
  

 final  Map<String, List<TaskEntity>> _columns;
 Map<String, List<TaskEntity>> get columns {
  if (_columns is EqualUnmodifiableMapView) return _columns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_columns);
}

 final  String? message;

/// Create a copy of TaskBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskBoardLoadedCopyWith<TaskBoardLoaded> get copyWith => _$TaskBoardLoadedCopyWithImpl<TaskBoardLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskBoardLoaded&&const DeepCollectionEquality().equals(other._columns, _columns)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_columns),message);

@override
String toString() {
  return 'TaskBoardState.loaded(columns: $columns, message: $message)';
}


}

/// @nodoc
abstract mixin class $TaskBoardLoadedCopyWith<$Res> implements $TaskBoardStateCopyWith<$Res> {
  factory $TaskBoardLoadedCopyWith(TaskBoardLoaded value, $Res Function(TaskBoardLoaded) _then) = _$TaskBoardLoadedCopyWithImpl;
@useResult
$Res call({
 Map<String, List<TaskEntity>> columns, String? message
});




}
/// @nodoc
class _$TaskBoardLoadedCopyWithImpl<$Res>
    implements $TaskBoardLoadedCopyWith<$Res> {
  _$TaskBoardLoadedCopyWithImpl(this._self, this._then);

  final TaskBoardLoaded _self;
  final $Res Function(TaskBoardLoaded) _then;

/// Create a copy of TaskBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? columns = null,Object? message = freezed,}) {
  return _then(TaskBoardLoaded(
columns: null == columns ? _self._columns : columns // ignore: cast_nullable_to_non_nullable
as Map<String, List<TaskEntity>>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class TaskBoardError implements TaskBoardState {
  const TaskBoardError(this.message);
  

 final  String message;

/// Create a copy of TaskBoardState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskBoardErrorCopyWith<TaskBoardError> get copyWith => _$TaskBoardErrorCopyWithImpl<TaskBoardError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskBoardError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'TaskBoardState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $TaskBoardErrorCopyWith<$Res> implements $TaskBoardStateCopyWith<$Res> {
  factory $TaskBoardErrorCopyWith(TaskBoardError value, $Res Function(TaskBoardError) _then) = _$TaskBoardErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$TaskBoardErrorCopyWithImpl<$Res>
    implements $TaskBoardErrorCopyWith<$Res> {
  _$TaskBoardErrorCopyWithImpl(this._self, this._then);

  final TaskBoardError _self;
  final $Res Function(TaskBoardError) _then;

/// Create a copy of TaskBoardState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(TaskBoardError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
