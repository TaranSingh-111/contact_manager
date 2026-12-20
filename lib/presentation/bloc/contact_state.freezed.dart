// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactState {

 ContactLoadStatus get status; PaginationStatus get paginationStatus; List<Contact> get contacts; int get limit; int get skip; bool get hasMore; bool get isSyncing; int get pendingSyncCount; String? get errorMessage; String? get paginationErrorMessage;
/// Create a copy of ContactState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactStateCopyWith<ContactState> get copyWith => _$ContactStateCopyWithImpl<ContactState>(this as ContactState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactState&&(identical(other.status, status) || other.status == status)&&(identical(other.paginationStatus, paginationStatus) || other.paginationStatus == paginationStatus)&&const DeepCollectionEquality().equals(other.contacts, contacts)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.pendingSyncCount, pendingSyncCount) || other.pendingSyncCount == pendingSyncCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.paginationErrorMessage, paginationErrorMessage) || other.paginationErrorMessage == paginationErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,paginationStatus,const DeepCollectionEquality().hash(contacts),limit,skip,hasMore,isSyncing,pendingSyncCount,errorMessage,paginationErrorMessage);

@override
String toString() {
  return 'ContactState(status: $status, paginationStatus: $paginationStatus, contacts: $contacts, limit: $limit, skip: $skip, hasMore: $hasMore, isSyncing: $isSyncing, pendingSyncCount: $pendingSyncCount, errorMessage: $errorMessage, paginationErrorMessage: $paginationErrorMessage)';
}


}

/// @nodoc
abstract mixin class $ContactStateCopyWith<$Res>  {
  factory $ContactStateCopyWith(ContactState value, $Res Function(ContactState) _then) = _$ContactStateCopyWithImpl;
@useResult
$Res call({
 ContactLoadStatus status, PaginationStatus paginationStatus, List<Contact> contacts, int limit, int skip, bool hasMore, bool isSyncing, int pendingSyncCount, String? errorMessage, String? paginationErrorMessage
});




}
/// @nodoc
class _$ContactStateCopyWithImpl<$Res>
    implements $ContactStateCopyWith<$Res> {
  _$ContactStateCopyWithImpl(this._self, this._then);

  final ContactState _self;
  final $Res Function(ContactState) _then;

/// Create a copy of ContactState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? paginationStatus = null,Object? contacts = null,Object? limit = null,Object? skip = null,Object? hasMore = null,Object? isSyncing = null,Object? pendingSyncCount = null,Object? errorMessage = freezed,Object? paginationErrorMessage = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContactLoadStatus,paginationStatus: null == paginationStatus ? _self.paginationStatus : paginationStatus // ignore: cast_nullable_to_non_nullable
as PaginationStatus,contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,paginationErrorMessage: freezed == paginationErrorMessage ? _self.paginationErrorMessage : paginationErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactState].
extension ContactStatePatterns on ContactState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactState value)  $default,){
final _that = this;
switch (_that) {
case _ContactState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactState value)?  $default,){
final _that = this;
switch (_that) {
case _ContactState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ContactLoadStatus status,  PaginationStatus paginationStatus,  List<Contact> contacts,  int limit,  int skip,  bool hasMore,  bool isSyncing,  int pendingSyncCount,  String? errorMessage,  String? paginationErrorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactState() when $default != null:
return $default(_that.status,_that.paginationStatus,_that.contacts,_that.limit,_that.skip,_that.hasMore,_that.isSyncing,_that.pendingSyncCount,_that.errorMessage,_that.paginationErrorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ContactLoadStatus status,  PaginationStatus paginationStatus,  List<Contact> contacts,  int limit,  int skip,  bool hasMore,  bool isSyncing,  int pendingSyncCount,  String? errorMessage,  String? paginationErrorMessage)  $default,) {final _that = this;
switch (_that) {
case _ContactState():
return $default(_that.status,_that.paginationStatus,_that.contacts,_that.limit,_that.skip,_that.hasMore,_that.isSyncing,_that.pendingSyncCount,_that.errorMessage,_that.paginationErrorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ContactLoadStatus status,  PaginationStatus paginationStatus,  List<Contact> contacts,  int limit,  int skip,  bool hasMore,  bool isSyncing,  int pendingSyncCount,  String? errorMessage,  String? paginationErrorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ContactState() when $default != null:
return $default(_that.status,_that.paginationStatus,_that.contacts,_that.limit,_that.skip,_that.hasMore,_that.isSyncing,_that.pendingSyncCount,_that.errorMessage,_that.paginationErrorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ContactState implements ContactState {
  const _ContactState({this.status = ContactLoadStatus.initial, this.paginationStatus = PaginationStatus.idle, final  List<Contact> contacts = const [], this.limit = 30, this.skip = 0, this.hasMore = true, this.isSyncing = false, this.pendingSyncCount = 0, this.errorMessage, this.paginationErrorMessage}): _contacts = contacts;
  

@override@JsonKey() final  ContactLoadStatus status;
@override@JsonKey() final  PaginationStatus paginationStatus;
 final  List<Contact> _contacts;
@override@JsonKey() List<Contact> get contacts {
  if (_contacts is EqualUnmodifiableListView) return _contacts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contacts);
}

@override@JsonKey() final  int limit;
@override@JsonKey() final  int skip;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isSyncing;
@override@JsonKey() final  int pendingSyncCount;
@override final  String? errorMessage;
@override final  String? paginationErrorMessage;

/// Create a copy of ContactState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactStateCopyWith<_ContactState> get copyWith => __$ContactStateCopyWithImpl<_ContactState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactState&&(identical(other.status, status) || other.status == status)&&(identical(other.paginationStatus, paginationStatus) || other.paginationStatus == paginationStatus)&&const DeepCollectionEquality().equals(other._contacts, _contacts)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.skip, skip) || other.skip == skip)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isSyncing, isSyncing) || other.isSyncing == isSyncing)&&(identical(other.pendingSyncCount, pendingSyncCount) || other.pendingSyncCount == pendingSyncCount)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.paginationErrorMessage, paginationErrorMessage) || other.paginationErrorMessage == paginationErrorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,paginationStatus,const DeepCollectionEquality().hash(_contacts),limit,skip,hasMore,isSyncing,pendingSyncCount,errorMessage,paginationErrorMessage);

@override
String toString() {
  return 'ContactState(status: $status, paginationStatus: $paginationStatus, contacts: $contacts, limit: $limit, skip: $skip, hasMore: $hasMore, isSyncing: $isSyncing, pendingSyncCount: $pendingSyncCount, errorMessage: $errorMessage, paginationErrorMessage: $paginationErrorMessage)';
}


}

/// @nodoc
abstract mixin class _$ContactStateCopyWith<$Res> implements $ContactStateCopyWith<$Res> {
  factory _$ContactStateCopyWith(_ContactState value, $Res Function(_ContactState) _then) = __$ContactStateCopyWithImpl;
@override @useResult
$Res call({
 ContactLoadStatus status, PaginationStatus paginationStatus, List<Contact> contacts, int limit, int skip, bool hasMore, bool isSyncing, int pendingSyncCount, String? errorMessage, String? paginationErrorMessage
});




}
/// @nodoc
class __$ContactStateCopyWithImpl<$Res>
    implements _$ContactStateCopyWith<$Res> {
  __$ContactStateCopyWithImpl(this._self, this._then);

  final _ContactState _self;
  final $Res Function(_ContactState) _then;

/// Create a copy of ContactState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? paginationStatus = null,Object? contacts = null,Object? limit = null,Object? skip = null,Object? hasMore = null,Object? isSyncing = null,Object? pendingSyncCount = null,Object? errorMessage = freezed,Object? paginationErrorMessage = freezed,}) {
  return _then(_ContactState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ContactLoadStatus,paginationStatus: null == paginationStatus ? _self.paginationStatus : paginationStatus // ignore: cast_nullable_to_non_nullable
as PaginationStatus,contacts: null == contacts ? _self._contacts : contacts // ignore: cast_nullable_to_non_nullable
as List<Contact>,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isSyncing: null == isSyncing ? _self.isSyncing : isSyncing // ignore: cast_nullable_to_non_nullable
as bool,pendingSyncCount: null == pendingSyncCount ? _self.pendingSyncCount : pendingSyncCount // ignore: cast_nullable_to_non_nullable
as int,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,paginationErrorMessage: freezed == paginationErrorMessage ? _self.paginationErrorMessage : paginationErrorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
