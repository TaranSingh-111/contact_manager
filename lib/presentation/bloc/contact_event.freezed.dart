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





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ContactEvent()';
}


}

/// @nodoc
class $ContactEventCopyWith<$Res>  {
$ContactEventCopyWith(ContactEvent _, $Res Function(ContactEvent) __);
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadContacts value)?  loadContacts,TResult Function( LoadMoreContacts value)?  loadMoreContacts,TResult Function( RefreshContacts value)?  refreshContacts,TResult Function( PendingSyncCountChanged value)?  pendingSyncCountChanged,TResult Function( AddContact value)?  addContact,TResult Function( UpdateContact value)?  updateContact,TResult Function( DeleteContact value)?  deleteContact,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that);case PendingSyncCountChanged() when pendingSyncCountChanged != null:
return pendingSyncCountChanged(_that);case AddContact() when addContact != null:
return addContact(_that);case UpdateContact() when updateContact != null:
return updateContact(_that);case DeleteContact() when deleteContact != null:
return deleteContact(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadContacts value)  loadContacts,required TResult Function( LoadMoreContacts value)  loadMoreContacts,required TResult Function( RefreshContacts value)  refreshContacts,required TResult Function( PendingSyncCountChanged value)  pendingSyncCountChanged,required TResult Function( AddContact value)  addContact,required TResult Function( UpdateContact value)  updateContact,required TResult Function( DeleteContact value)  deleteContact,}){
final _that = this;
switch (_that) {
case LoadContacts():
return loadContacts(_that);case LoadMoreContacts():
return loadMoreContacts(_that);case RefreshContacts():
return refreshContacts(_that);case PendingSyncCountChanged():
return pendingSyncCountChanged(_that);case AddContact():
return addContact(_that);case UpdateContact():
return updateContact(_that);case DeleteContact():
return deleteContact(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadContacts value)?  loadContacts,TResult? Function( LoadMoreContacts value)?  loadMoreContacts,TResult? Function( RefreshContacts value)?  refreshContacts,TResult? Function( PendingSyncCountChanged value)?  pendingSyncCountChanged,TResult? Function( AddContact value)?  addContact,TResult? Function( UpdateContact value)?  updateContact,TResult? Function( DeleteContact value)?  deleteContact,}){
final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that);case PendingSyncCountChanged() when pendingSyncCountChanged != null:
return pendingSyncCountChanged(_that);case AddContact() when addContact != null:
return addContact(_that);case UpdateContact() when updateContact != null:
return updateContact(_that);case DeleteContact() when deleteContact != null:
return deleteContact(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int limit,  int skip)?  loadContacts,TResult Function( int limit)?  loadMoreContacts,TResult Function( int limit)?  refreshContacts,TResult Function( int count)?  pendingSyncCountChanged,TResult Function( Contact contact)?  addContact,TResult Function( Contact contact)?  updateContact,TResult Function( int id)?  deleteContact,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that.limit);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that.limit);case PendingSyncCountChanged() when pendingSyncCountChanged != null:
return pendingSyncCountChanged(_that.count);case AddContact() when addContact != null:
return addContact(_that.contact);case UpdateContact() when updateContact != null:
return updateContact(_that.contact);case DeleteContact() when deleteContact != null:
return deleteContact(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int limit,  int skip)  loadContacts,required TResult Function( int limit)  loadMoreContacts,required TResult Function( int limit)  refreshContacts,required TResult Function( int count)  pendingSyncCountChanged,required TResult Function( Contact contact)  addContact,required TResult Function( Contact contact)  updateContact,required TResult Function( int id)  deleteContact,}) {final _that = this;
switch (_that) {
case LoadContacts():
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts():
return loadMoreContacts(_that.limit);case RefreshContacts():
return refreshContacts(_that.limit);case PendingSyncCountChanged():
return pendingSyncCountChanged(_that.count);case AddContact():
return addContact(_that.contact);case UpdateContact():
return updateContact(_that.contact);case DeleteContact():
return deleteContact(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int limit,  int skip)?  loadContacts,TResult? Function( int limit)?  loadMoreContacts,TResult? Function( int limit)?  refreshContacts,TResult? Function( int count)?  pendingSyncCountChanged,TResult? Function( Contact contact)?  addContact,TResult? Function( Contact contact)?  updateContact,TResult? Function( int id)?  deleteContact,}) {final _that = this;
switch (_that) {
case LoadContacts() when loadContacts != null:
return loadContacts(_that.limit,_that.skip);case LoadMoreContacts() when loadMoreContacts != null:
return loadMoreContacts(_that.limit);case RefreshContacts() when refreshContacts != null:
return refreshContacts(_that.limit);case PendingSyncCountChanged() when pendingSyncCountChanged != null:
return pendingSyncCountChanged(_that.count);case AddContact() when addContact != null:
return addContact(_that.contact);case UpdateContact() when updateContact != null:
return updateContact(_that.contact);case DeleteContact() when deleteContact != null:
return deleteContact(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class LoadContacts implements ContactEvent {
  const LoadContacts({this.limit = 30, this.skip = 0});
  

@JsonKey() final  int limit;
@JsonKey() final  int skip;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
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
@useResult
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
@pragma('vm:prefer-inline') $Res call({Object? limit = null,Object? skip = null,}) {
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
  

@JsonKey() final  int limit;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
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
@useResult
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
@pragma('vm:prefer-inline') $Res call({Object? limit = null,}) {
  return _then(LoadMoreContacts(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class RefreshContacts implements ContactEvent {
  const RefreshContacts({this.limit = 30});
  

@JsonKey() final  int limit;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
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
@useResult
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
@pragma('vm:prefer-inline') $Res call({Object? limit = null,}) {
  return _then(RefreshContacts(
limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PendingSyncCountChanged implements ContactEvent {
  const PendingSyncCountChanged(this.count);
  

 final  int count;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingSyncCountChangedCopyWith<PendingSyncCountChanged> get copyWith => _$PendingSyncCountChangedCopyWithImpl<PendingSyncCountChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingSyncCountChanged&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode => Object.hash(runtimeType,count);

@override
String toString() {
  return 'ContactEvent.pendingSyncCountChanged(count: $count)';
}


}

/// @nodoc
abstract mixin class $PendingSyncCountChangedCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $PendingSyncCountChangedCopyWith(PendingSyncCountChanged value, $Res Function(PendingSyncCountChanged) _then) = _$PendingSyncCountChangedCopyWithImpl;
@useResult
$Res call({
 int count
});




}
/// @nodoc
class _$PendingSyncCountChangedCopyWithImpl<$Res>
    implements $PendingSyncCountChangedCopyWith<$Res> {
  _$PendingSyncCountChangedCopyWithImpl(this._self, this._then);

  final PendingSyncCountChanged _self;
  final $Res Function(PendingSyncCountChanged) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,}) {
  return _then(PendingSyncCountChanged(
null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AddContact implements ContactEvent {
  const AddContact(this.contact);
  

 final  Contact contact;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddContactCopyWith<AddContact> get copyWith => _$AddContactCopyWithImpl<AddContact>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddContact&&(identical(other.contact, contact) || other.contact == contact));
}


@override
int get hashCode => Object.hash(runtimeType,contact);

@override
String toString() {
  return 'ContactEvent.addContact(contact: $contact)';
}


}

/// @nodoc
abstract mixin class $AddContactCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $AddContactCopyWith(AddContact value, $Res Function(AddContact) _then) = _$AddContactCopyWithImpl;
@useResult
$Res call({
 Contact contact
});


$ContactCopyWith<$Res> get contact;

}
/// @nodoc
class _$AddContactCopyWithImpl<$Res>
    implements $AddContactCopyWith<$Res> {
  _$AddContactCopyWithImpl(this._self, this._then);

  final AddContact _self;
  final $Res Function(AddContact) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? contact = null,}) {
  return _then(AddContact(
null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Contact,
  ));
}

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactCopyWith<$Res> get contact {
  
  return $ContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}

/// @nodoc


class UpdateContact implements ContactEvent {
  const UpdateContact(this.contact);
  

 final  Contact contact;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateContactCopyWith<UpdateContact> get copyWith => _$UpdateContactCopyWithImpl<UpdateContact>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateContact&&(identical(other.contact, contact) || other.contact == contact));
}


@override
int get hashCode => Object.hash(runtimeType,contact);

@override
String toString() {
  return 'ContactEvent.updateContact(contact: $contact)';
}


}

/// @nodoc
abstract mixin class $UpdateContactCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $UpdateContactCopyWith(UpdateContact value, $Res Function(UpdateContact) _then) = _$UpdateContactCopyWithImpl;
@useResult
$Res call({
 Contact contact
});


$ContactCopyWith<$Res> get contact;

}
/// @nodoc
class _$UpdateContactCopyWithImpl<$Res>
    implements $UpdateContactCopyWith<$Res> {
  _$UpdateContactCopyWithImpl(this._self, this._then);

  final UpdateContact _self;
  final $Res Function(UpdateContact) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? contact = null,}) {
  return _then(UpdateContact(
null == contact ? _self.contact : contact // ignore: cast_nullable_to_non_nullable
as Contact,
  ));
}

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactCopyWith<$Res> get contact {
  
  return $ContactCopyWith<$Res>(_self.contact, (value) {
    return _then(_self.copyWith(contact: value));
  });
}
}

/// @nodoc


class DeleteContact implements ContactEvent {
  const DeleteContact(this.id);
  

 final  int id;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteContactCopyWith<DeleteContact> get copyWith => _$DeleteContactCopyWithImpl<DeleteContact>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteContact&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ContactEvent.deleteContact(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteContactCopyWith<$Res> implements $ContactEventCopyWith<$Res> {
  factory $DeleteContactCopyWith(DeleteContact value, $Res Function(DeleteContact) _then) = _$DeleteContactCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteContactCopyWithImpl<$Res>
    implements $DeleteContactCopyWith<$Res> {
  _$DeleteContactCopyWithImpl(this._self, this._then);

  final DeleteContact _self;
  final $Res Function(DeleteContact) _then;

/// Create a copy of ContactEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteContact(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
