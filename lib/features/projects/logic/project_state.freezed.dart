// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'project_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProjectState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectState()';
}


}

/// @nodoc
class $ProjectStateCopyWith<$Res>  {
$ProjectStateCopyWith(ProjectState _, $Res Function(ProjectState) __);
}


/// Adds pattern-matching-related methods to [ProjectState].
extension ProjectStatePatterns on ProjectState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProjectInitial value)?  initial,TResult Function( ProjectLoading value)?  loading,TResult Function( ProjectLoaded value)?  loaded,TResult Function( ProjectError value)?  error,TResult Function( ProjectActionSuccess value)?  actionSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProjectInitial() when initial != null:
return initial(_that);case ProjectLoading() when loading != null:
return loading(_that);case ProjectLoaded() when loaded != null:
return loaded(_that);case ProjectError() when error != null:
return error(_that);case ProjectActionSuccess() when actionSuccess != null:
return actionSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProjectInitial value)  initial,required TResult Function( ProjectLoading value)  loading,required TResult Function( ProjectLoaded value)  loaded,required TResult Function( ProjectError value)  error,required TResult Function( ProjectActionSuccess value)  actionSuccess,}){
final _that = this;
switch (_that) {
case ProjectInitial():
return initial(_that);case ProjectLoading():
return loading(_that);case ProjectLoaded():
return loaded(_that);case ProjectError():
return error(_that);case ProjectActionSuccess():
return actionSuccess(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProjectInitial value)?  initial,TResult? Function( ProjectLoading value)?  loading,TResult? Function( ProjectLoaded value)?  loaded,TResult? Function( ProjectError value)?  error,TResult? Function( ProjectActionSuccess value)?  actionSuccess,}){
final _that = this;
switch (_that) {
case ProjectInitial() when initial != null:
return initial(_that);case ProjectLoading() when loading != null:
return loading(_that);case ProjectLoaded() when loaded != null:
return loaded(_that);case ProjectError() when error != null:
return error(_that);case ProjectActionSuccess() when actionSuccess != null:
return actionSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ProjectEntity> projects)?  loaded,TResult Function( String message)?  error,TResult Function( String message,  List<ProjectEntity> projects)?  actionSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProjectInitial() when initial != null:
return initial();case ProjectLoading() when loading != null:
return loading();case ProjectLoaded() when loaded != null:
return loaded(_that.projects);case ProjectError() when error != null:
return error(_that.message);case ProjectActionSuccess() when actionSuccess != null:
return actionSuccess(_that.message,_that.projects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ProjectEntity> projects)  loaded,required TResult Function( String message)  error,required TResult Function( String message,  List<ProjectEntity> projects)  actionSuccess,}) {final _that = this;
switch (_that) {
case ProjectInitial():
return initial();case ProjectLoading():
return loading();case ProjectLoaded():
return loaded(_that.projects);case ProjectError():
return error(_that.message);case ProjectActionSuccess():
return actionSuccess(_that.message,_that.projects);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ProjectEntity> projects)?  loaded,TResult? Function( String message)?  error,TResult? Function( String message,  List<ProjectEntity> projects)?  actionSuccess,}) {final _that = this;
switch (_that) {
case ProjectInitial() when initial != null:
return initial();case ProjectLoading() when loading != null:
return loading();case ProjectLoaded() when loaded != null:
return loaded(_that.projects);case ProjectError() when error != null:
return error(_that.message);case ProjectActionSuccess() when actionSuccess != null:
return actionSuccess(_that.message,_that.projects);case _:
  return null;

}
}

}

/// @nodoc


class ProjectInitial implements ProjectState {
  const ProjectInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectState.initial()';
}


}




/// @nodoc


class ProjectLoading implements ProjectState {
  const ProjectLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProjectState.loading()';
}


}




/// @nodoc


class ProjectLoaded implements ProjectState {
  const ProjectLoaded(final  List<ProjectEntity> projects): _projects = projects;
  

 final  List<ProjectEntity> _projects;
 List<ProjectEntity> get projects {
  if (_projects is EqualUnmodifiableListView) return _projects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projects);
}


/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectLoadedCopyWith<ProjectLoaded> get copyWith => _$ProjectLoadedCopyWithImpl<ProjectLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectLoaded&&const DeepCollectionEquality().equals(other._projects, _projects));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_projects));

@override
String toString() {
  return 'ProjectState.loaded(projects: $projects)';
}


}

/// @nodoc
abstract mixin class $ProjectLoadedCopyWith<$Res> implements $ProjectStateCopyWith<$Res> {
  factory $ProjectLoadedCopyWith(ProjectLoaded value, $Res Function(ProjectLoaded) _then) = _$ProjectLoadedCopyWithImpl;
@useResult
$Res call({
 List<ProjectEntity> projects
});




}
/// @nodoc
class _$ProjectLoadedCopyWithImpl<$Res>
    implements $ProjectLoadedCopyWith<$Res> {
  _$ProjectLoadedCopyWithImpl(this._self, this._then);

  final ProjectLoaded _self;
  final $Res Function(ProjectLoaded) _then;

/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? projects = null,}) {
  return _then(ProjectLoaded(
null == projects ? _self._projects : projects // ignore: cast_nullable_to_non_nullable
as List<ProjectEntity>,
  ));
}


}

/// @nodoc


class ProjectError implements ProjectState {
  const ProjectError(this.message);
  

 final  String message;

/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectErrorCopyWith<ProjectError> get copyWith => _$ProjectErrorCopyWithImpl<ProjectError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProjectState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ProjectErrorCopyWith<$Res> implements $ProjectStateCopyWith<$Res> {
  factory $ProjectErrorCopyWith(ProjectError value, $Res Function(ProjectError) _then) = _$ProjectErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ProjectErrorCopyWithImpl<$Res>
    implements $ProjectErrorCopyWith<$Res> {
  _$ProjectErrorCopyWithImpl(this._self, this._then);

  final ProjectError _self;
  final $Res Function(ProjectError) _then;

/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ProjectError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProjectActionSuccess implements ProjectState {
  const ProjectActionSuccess({required this.message, required final  List<ProjectEntity> projects}): _projects = projects;
  

 final  String message;
 final  List<ProjectEntity> _projects;
 List<ProjectEntity> get projects {
  if (_projects is EqualUnmodifiableListView) return _projects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_projects);
}


/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProjectActionSuccessCopyWith<ProjectActionSuccess> get copyWith => _$ProjectActionSuccessCopyWithImpl<ProjectActionSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectActionSuccess&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._projects, _projects));
}


@override
int get hashCode => Object.hash(runtimeType,message,const DeepCollectionEquality().hash(_projects));

@override
String toString() {
  return 'ProjectState.actionSuccess(message: $message, projects: $projects)';
}


}

/// @nodoc
abstract mixin class $ProjectActionSuccessCopyWith<$Res> implements $ProjectStateCopyWith<$Res> {
  factory $ProjectActionSuccessCopyWith(ProjectActionSuccess value, $Res Function(ProjectActionSuccess) _then) = _$ProjectActionSuccessCopyWithImpl;
@useResult
$Res call({
 String message, List<ProjectEntity> projects
});




}
/// @nodoc
class _$ProjectActionSuccessCopyWithImpl<$Res>
    implements $ProjectActionSuccessCopyWith<$Res> {
  _$ProjectActionSuccessCopyWithImpl(this._self, this._then);

  final ProjectActionSuccess _self;
  final $Res Function(ProjectActionSuccess) _then;

/// Create a copy of ProjectState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,Object? projects = null,}) {
  return _then(ProjectActionSuccess(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,projects: null == projects ? _self._projects : projects // ignore: cast_nullable_to_non_nullable
as List<ProjectEntity>,
  ));
}


}

// dart format on
