// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'antenna_domain_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AntennaDomainEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AntennaDomainEvent()';
}


}

/// @nodoc
class $AntennaDomainEventCopyWith<$Res>  {
$AntennaDomainEventCopyWith(AntennaDomainEvent _, $Res Function(AntennaDomainEvent) __);
}


/// Adds pattern-matching-related methods to [AntennaDomainEvent].
extension AntennaDomainEventPatterns on AntennaDomainEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainEvent_Text value)?  text,TResult Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainEvent_Text value)  text,required TResult Function( AntennaDomainEvent_PeerDiscovered value)  peerDiscovered,required TResult Function( AntennaDomainEvent_PeerExpired value)  peerExpired,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainEvent_Text value)?  text,TResult? Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult? Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  text,TResult Function( String peerId,  String address)?  peerDiscovered,TResult Function( String peerId)?  peerExpired,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  text,required TResult Function( String peerId,  String address)  peerDiscovered,required TResult Function( String peerId)  peerExpired,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that.field0);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that.peerId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  text,TResult? Function( String peerId,  String address)?  peerDiscovered,TResult? Function( String peerId)?  peerExpired,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case _:
  return null;

}
}

}

/// @nodoc


class AntennaDomainEvent_Text extends AntennaDomainEvent {
  const AntennaDomainEvent_Text(this.field0): super._();
  

 final  String field0;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_TextCopyWith<AntennaDomainEvent_Text> get copyWith => _$AntennaDomainEvent_TextCopyWithImpl<AntennaDomainEvent_Text>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_Text&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'AntennaDomainEvent.text(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_TextCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_TextCopyWith(AntennaDomainEvent_Text value, $Res Function(AntennaDomainEvent_Text) _then) = _$AntennaDomainEvent_TextCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$AntennaDomainEvent_TextCopyWithImpl<$Res>
    implements $AntennaDomainEvent_TextCopyWith<$Res> {
  _$AntennaDomainEvent_TextCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_Text _self;
  final $Res Function(AntennaDomainEvent_Text) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(AntennaDomainEvent_Text(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PeerDiscovered extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerDiscovered({required this.peerId, required this.address}): super._();
  

 final  String peerId;
 final  String address;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerDiscoveredCopyWith<AntennaDomainEvent_PeerDiscovered> get copyWith => _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl<AntennaDomainEvent_PeerDiscovered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerDiscovered&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,address);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerDiscovered(peerId: $peerId, address: $address)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerDiscoveredCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerDiscoveredCopyWith(AntennaDomainEvent_PeerDiscovered value, $Res Function(AntennaDomainEvent_PeerDiscovered) _then) = _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl;
@useResult
$Res call({
 String peerId, String address
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerDiscoveredCopyWith<$Res> {
  _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerDiscovered _self;
  final $Res Function(AntennaDomainEvent_PeerDiscovered) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? address = null,}) {
  return _then(AntennaDomainEvent_PeerDiscovered(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PeerExpired extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerExpired({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerExpiredCopyWith<AntennaDomainEvent_PeerExpired> get copyWith => _$AntennaDomainEvent_PeerExpiredCopyWithImpl<AntennaDomainEvent_PeerExpired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerExpired&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerExpired(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerExpiredCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerExpiredCopyWith(AntennaDomainEvent_PeerExpired value, $Res Function(AntennaDomainEvent_PeerExpired) _then) = _$AntennaDomainEvent_PeerExpiredCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerExpiredCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerExpiredCopyWith<$Res> {
  _$AntennaDomainEvent_PeerExpiredCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerExpired _self;
  final $Res Function(AntennaDomainEvent_PeerExpired) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_PeerExpired(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
