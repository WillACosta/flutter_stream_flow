// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ui_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UiState<T,F> {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UiState<T, F>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UiState<$T, $F>()';
}


}

/// @nodoc
class $UiStateCopyWith<T,F,$Res>  {
$UiStateCopyWith(UiState<T, F> _, $Res Function(UiState<T, F>) __);
}


/// Adds pattern-matching-related methods to [UiState].
extension UiStatePatterns<T,F> on UiState<T, F> {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Idle<T, F> value)?  idle,TResult Function( Loading<T, F> value)?  loading,TResult Function( Error<T, F> value)?  error,TResult Function( Success<T, F> value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle(_that);case Loading() when loading != null:
return loading(_that);case Error() when error != null:
return error(_that);case Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Idle<T, F> value)  idle,required TResult Function( Loading<T, F> value)  loading,required TResult Function( Error<T, F> value)  error,required TResult Function( Success<T, F> value)  success,}){
final _that = this;
switch (_that) {
case Idle():
return idle(_that);case Loading():
return loading(_that);case Error():
return error(_that);case Success():
return success(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Idle<T, F> value)?  idle,TResult? Function( Loading<T, F> value)?  loading,TResult? Function( Error<T, F> value)?  error,TResult? Function( Success<T, F> value)?  success,}){
final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle(_that);case Loading() when loading != null:
return loading(_that);case Error() when error != null:
return error(_that);case Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  loading,TResult Function( F failure)?  error,TResult Function( T data)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle();case Loading() when loading != null:
return loading();case Error() when error != null:
return error(_that.failure);case Success() when success != null:
return success(_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  loading,required TResult Function( F failure)  error,required TResult Function( T data)  success,}) {final _that = this;
switch (_that) {
case Idle():
return idle();case Loading():
return loading();case Error():
return error(_that.failure);case Success():
return success(_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  loading,TResult? Function( F failure)?  error,TResult? Function( T data)?  success,}) {final _that = this;
switch (_that) {
case Idle() when idle != null:
return idle();case Loading() when loading != null:
return loading();case Error() when error != null:
return error(_that.failure);case Success() when success != null:
return success(_that.data);case _:
  return null;

}
}

}

/// @nodoc


class Idle<T,F> extends UiState<T, F> {
  const Idle(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Idle<T, F>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UiState<$T, $F>.idle()';
}


}




/// @nodoc


class Loading<T,F> extends UiState<T, F> {
  const Loading(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading<T, F>);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UiState<$T, $F>.loading()';
}


}




/// @nodoc


class Error<T,F> extends UiState<T, F> {
  const Error(this.failure): super._();
  

 final  F failure;

/// Create a copy of UiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<T, F, Error<T, F>> get copyWith => _$ErrorCopyWithImpl<T, F, Error<T, F>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error<T, F>&&const DeepCollectionEquality().equals(other.failure, failure));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(failure));

@override
String toString() {
  return 'UiState<$T, $F>.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<T,F,$Res> implements $UiStateCopyWith<T, F, $Res> {
  factory $ErrorCopyWith(Error<T, F> value, $Res Function(Error<T, F>) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 F failure
});




}
/// @nodoc
class _$ErrorCopyWithImpl<T,F,$Res>
    implements $ErrorCopyWith<T, F, $Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error<T, F> _self;
  final $Res Function(Error<T, F>) _then;

/// Create a copy of UiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = freezed,}) {
  return _then(Error<T, F>(
freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as F,
  ));
}


}

/// @nodoc


class Success<T,F> extends UiState<T, F> {
  const Success(this.data): super._();
  

 final  T data;

/// Create a copy of UiState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SuccessCopyWith<T, F, Success<T, F>> get copyWith => _$SuccessCopyWithImpl<T, F, Success<T, F>>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Success<T, F>&&const DeepCollectionEquality().equals(other.data, data));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'UiState<$T, $F>.success(data: $data)';
}


}

/// @nodoc
abstract mixin class $SuccessCopyWith<T,F,$Res> implements $UiStateCopyWith<T, F, $Res> {
  factory $SuccessCopyWith(Success<T, F> value, $Res Function(Success<T, F>) _then) = _$SuccessCopyWithImpl;
@useResult
$Res call({
 T data
});




}
/// @nodoc
class _$SuccessCopyWithImpl<T,F,$Res>
    implements $SuccessCopyWith<T, F, $Res> {
  _$SuccessCopyWithImpl(this._self, this._then);

  final Success<T, F> _self;
  final $Res Function(Success<T, F>) _then;

/// Create a copy of UiState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = freezed,}) {
  return _then(Success<T, F>(
freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as T,
  ));
}


}

// dart format on
