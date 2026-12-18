// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contact_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactEvent {

 int get limit;
/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactEventCopyWith<ContactEvent> get copyWith => _$ContactEventCopyWithImpl<ContactEvent>(this as ContactEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactEvent&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,limit);

@override
String toString() {
  return 'ContactEvent(limit: $limit)';
}


}

/// @nodoc
abstract mixin class $ContactEventCopyWith<$Res>  {
  factory $ContactEventCopyWith(ContactEvent value, $Res Function(ContactEvent) _then) = _$ContactEventCopyWithImpl;
@useResult
$Res call({
 int limit
});




}
/// @nodoc
class _$ContactEventCopyWithImpl<$Res>
    implements $ContactEventCopyWith<$Res> {
  _$ContactEventCopyWithImpl(this._self, this._then);

  final ContactEvent _self;
  final $Res Function(ContactEvent) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? limit = null,}) {
  return _then(_self.copyWith(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactEvent].
extension ContactEventPatterns on ContactEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadContacts value)?  loadContacts,TResult Function( LoadMoreContacts value)?  loadMoreContacts,TResult Function( RefreshContacts value)?  refreshContacts,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadContacts value)  loadContacts,required TResult Function( LoadMoreContacts value)  loadMoreContacts,required TResult Function( RefreshContacts value)  refreshContacts,}){
final _that = this;
switch (_that) {
case LoadContacts():
return loadContacts(_that);case LoadMoreContacts():
return loadMoreContacts(_that);case RefreshContacts():
return refreshContacts(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadContacts value)?  loadContacts,TResult? Function( LoadMoreContacts value)?  loadMoreContacts,TResult? Function( RefreshContacts value)?  refreshContacts,}){
final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int limit,  int skip)?  loadContacts,TResult Function( int limit)?  loadMoreContacts,TResult Function( int limit)?  refreshContacts,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that.limit);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int limit,  int skip)  loadContacts,required TResult Function( int limit)  loadMoreContacts,required TResult Function( int limit)  refreshContacts,}) {final _that = this;
switch (_that) {
case LoadContacts():
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts():
return loadMoreContacts(_that.limit);case RefreshContacts():
return refreshContacts(_that.limit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int limit,  int skip)?  loadContacts,TResult? Function( int limit)?  loadMoreContacts,TResult? Function( int limit)?  refreshContacts,}) {final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that.limit);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class LoadContacts implements ContactEvent {
  const LoadContacts({this.limit = 30, this.skip = 0});
  

@override@JsonKey() final  int limit;
@JsonKey() final  int skip;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadContactsCopyWith<LoadContacts> get copyWith => _$LoadContactsCopyWithImpl<LoadContacts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadContacts&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.skip, skip) || other.skip == skip));
}


@override
int get hashCode => Object.hash(runtimeType,limit,skip);

@override
String toString() {
  return 'ContactEvent.loadContacts(limit: $limit, skip: $skip)';
}


}

/// @nodoc
abstract mixin class $LoadContactsCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $LoadContactsCopyWith(LoadContacts value, $Res Function(LoadContacts) _then) = _$LoadContactsCopyWithImpl;
@override @useResult
$Res call({
 int limit, int skip
});




}
/// @nodoc
class _$LoadContactsCopyWithImpl<$Res>
    implements $LoadContactsCopyWith<$Res> {
  _$LoadContactsCopyWithImpl(this._self, this._then);

  final LoadContacts _self;
  final $Res Function(LoadContacts) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? skip = null,}) {
  return _then(LoadContacts(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,skip: null == skip ? _self.skip : skip // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LoadMoreContacts implements ContactEvent {
  const LoadMoreContacts({this.limit = 30});
  

@override@JsonKey() final  int limit;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadMoreContactsCopyWith<LoadMoreContacts> get copyWith => _$LoadMoreContactsCopyWithImpl<LoadMoreContacts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadMoreContacts&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,limit);

@override
String toString() {
  return 'ContactEvent.loadMoreContacts(limit: $limit)';
}


}

/// @nodoc
abstract mixin class $LoadMoreContactsCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $LoadMoreContactsCopyWith(LoadMoreContacts value, $Res Function(LoadMoreContacts) _then) = _$LoadMoreContactsCopyWithImpl;
@override @useResult
$Res call({
 int limit
});




}
/// @nodoc
class _$LoadMoreContactsCopyWithImpl<$Res>
    implements $LoadMoreContactsCopyWith<$Res> {
  _$LoadMoreContactsCopyWithImpl(this._self, this._then);

  final LoadMoreContacts _self;
  final $Res Function(LoadMoreContacts) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,}) {
  return _then(LoadMoreContacts(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshContacts implements ContactEvent {
  const RefreshContacts({this.limit = 30});
  

@override@JsonKey() final  int limit;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefreshContactsCopyWith<RefreshContacts> get copyWith => _$RefreshContactsCopyWithImpl<RefreshContacts>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefreshContacts&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,limit);

@override
String toString() {
  return 'ContactEvent.refreshContacts(limit: $limit)';
}


}

/// @nodoc
abstract mixin class $RefreshContactsCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $RefreshContactsCopyWith(RefreshContacts value, $Res Function(RefreshContacts) _then) = _$RefreshContactsCopyWithImpl;
@override @useResult
$Res call({
 int limit
});




}
/// @nodoc
class _$RefreshContactsCopyWithImpl<$Res>
    implements $RefreshContactsCopyWith<$Res> {
  _$RefreshContactsCopyWithImpl(this._self, this._then);

  final RefreshContacts _self;
  final $Res Function(RefreshContacts) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? limit = null,}) {
  return _then(RefreshContacts(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
