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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainEvent_Text value)?  text,TResult Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult Function( AntennaDomainEvent_CallRefused value)?  callRefused,TResult Function( AntennaDomainEvent_CallCanceled value)?  callCanceled,TResult Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult Function( AntennaDomainEvent_PeerInfoAcquired value)?  peerInfoAcquired,TResult Function( AntennaDomainEvent_AllDiscoveredPeers value)?  allDiscoveredPeers,TResult Function( AntennaDomainEvent_PeerExpireMultiaddr value)?  peerExpireMultiaddr,TResult Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult Function( AntennaDomainEvent_PeerIdentified value)?  peerIdentified,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that);case AntennaDomainEvent_CallRefused() when callRefused != null:
return callRefused(_that);case AntennaDomainEvent_CallCanceled() when callCanceled != null:
return callCanceled(_that);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that);case AntennaDomainEvent_AllDiscoveredPeers() when allDiscoveredPeers != null:
return allDiscoveredPeers(_that);case AntennaDomainEvent_PeerExpireMultiaddr() when peerExpireMultiaddr != null:
return peerExpireMultiaddr(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerIdentified() when peerIdentified != null:
return peerIdentified(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainEvent_Text value)  text,required TResult Function( AntennaDomainEvent_OutboundFailure value)  outboundFailure,required TResult Function( AntennaDomainEvent_CallingPeer value)  callingPeer,required TResult Function( AntennaDomainEvent_ReceivedCallOffer value)  receivedCallOffer,required TResult Function( AntennaDomainEvent_PeerIsRinging value)  peerIsRinging,required TResult Function( AntennaDomainEvent_CallAccepted value)  callAccepted,required TResult Function( AntennaDomainEvent_CallRefused value)  callRefused,required TResult Function( AntennaDomainEvent_CallCanceled value)  callCanceled,required TResult Function( AntennaDomainEvent_CallEnded value)  callEnded,required TResult Function( AntennaDomainEvent_PeerDiscovered value)  peerDiscovered,required TResult Function( AntennaDomainEvent_PeerInfoAcquired value)  peerInfoAcquired,required TResult Function( AntennaDomainEvent_AllDiscoveredPeers value)  allDiscoveredPeers,required TResult Function( AntennaDomainEvent_PeerExpireMultiaddr value)  peerExpireMultiaddr,required TResult Function( AntennaDomainEvent_PeerExpired value)  peerExpired,required TResult Function( AntennaDomainEvent_PeerIdentified value)  peerIdentified,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that);case AntennaDomainEvent_OutboundFailure():
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer():
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer():
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging():
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted():
return callAccepted(_that);case AntennaDomainEvent_CallRefused():
return callRefused(_that);case AntennaDomainEvent_CallCanceled():
return callCanceled(_that);case AntennaDomainEvent_CallEnded():
return callEnded(_that);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired():
return peerInfoAcquired(_that);case AntennaDomainEvent_AllDiscoveredPeers():
return allDiscoveredPeers(_that);case AntennaDomainEvent_PeerExpireMultiaddr():
return peerExpireMultiaddr(_that);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that);case AntennaDomainEvent_PeerIdentified():
return peerIdentified(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainEvent_Text value)?  text,TResult? Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult? Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult? Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult? Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult? Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult? Function( AntennaDomainEvent_CallRefused value)?  callRefused,TResult? Function( AntennaDomainEvent_CallCanceled value)?  callCanceled,TResult? Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult? Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult? Function( AntennaDomainEvent_PeerInfoAcquired value)?  peerInfoAcquired,TResult? Function( AntennaDomainEvent_AllDiscoveredPeers value)?  allDiscoveredPeers,TResult? Function( AntennaDomainEvent_PeerExpireMultiaddr value)?  peerExpireMultiaddr,TResult? Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult? Function( AntennaDomainEvent_PeerIdentified value)?  peerIdentified,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that);case AntennaDomainEvent_CallRefused() when callRefused != null:
return callRefused(_that);case AntennaDomainEvent_CallCanceled() when callCanceled != null:
return callCanceled(_that);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that);case AntennaDomainEvent_AllDiscoveredPeers() when allDiscoveredPeers != null:
return allDiscoveredPeers(_that);case AntennaDomainEvent_PeerExpireMultiaddr() when peerExpireMultiaddr != null:
return peerExpireMultiaddr(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerIdentified() when peerIdentified != null:
return peerIdentified(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  text,TResult Function( String peerId,  String error)?  outboundFailure,TResult Function( String peerId)?  callingPeer,TResult Function( String peerId)?  receivedCallOffer,TResult Function( String peerId)?  peerIsRinging,TResult Function( String peerId)?  callAccepted,TResult Function( String peerId)?  callRefused,TResult Function( String peerId)?  callCanceled,TResult Function( String peerId)?  callEnded,TResult Function( String peerId,  String address)?  peerDiscovered,TResult Function( String peerId,  PeerInfo info)?  peerInfoAcquired,TResult Function( Map<String, DiscoveredPeerModel> peers)?  allDiscoveredPeers,TResult Function( String peerId,  String multiaddr)?  peerExpireMultiaddr,TResult Function( String peerId)?  peerExpired,TResult Function( String peerId,  String agentVersion)?  peerIdentified,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that.peerId);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that.peerId);case AntennaDomainEvent_CallRefused() when callRefused != null:
return callRefused(_that.peerId);case AntennaDomainEvent_CallCanceled() when callCanceled != null:
return callCanceled(_that.peerId);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that.peerId);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_AllDiscoveredPeers() when allDiscoveredPeers != null:
return allDiscoveredPeers(_that.peers);case AntennaDomainEvent_PeerExpireMultiaddr() when peerExpireMultiaddr != null:
return peerExpireMultiaddr(_that.peerId,_that.multiaddr);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerIdentified() when peerIdentified != null:
return peerIdentified(_that.peerId,_that.agentVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  text,required TResult Function( String peerId,  String error)  outboundFailure,required TResult Function( String peerId)  callingPeer,required TResult Function( String peerId)  receivedCallOffer,required TResult Function( String peerId)  peerIsRinging,required TResult Function( String peerId)  callAccepted,required TResult Function( String peerId)  callRefused,required TResult Function( String peerId)  callCanceled,required TResult Function( String peerId)  callEnded,required TResult Function( String peerId,  String address)  peerDiscovered,required TResult Function( String peerId,  PeerInfo info)  peerInfoAcquired,required TResult Function( Map<String, DiscoveredPeerModel> peers)  allDiscoveredPeers,required TResult Function( String peerId,  String multiaddr)  peerExpireMultiaddr,required TResult Function( String peerId)  peerExpired,required TResult Function( String peerId,  String agentVersion)  peerIdentified,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that.field0);case AntennaDomainEvent_OutboundFailure():
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer():
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer():
return receivedCallOffer(_that.peerId);case AntennaDomainEvent_PeerIsRinging():
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted():
return callAccepted(_that.peerId);case AntennaDomainEvent_CallRefused():
return callRefused(_that.peerId);case AntennaDomainEvent_CallCanceled():
return callCanceled(_that.peerId);case AntennaDomainEvent_CallEnded():
return callEnded(_that.peerId);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerInfoAcquired():
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_AllDiscoveredPeers():
return allDiscoveredPeers(_that.peers);case AntennaDomainEvent_PeerExpireMultiaddr():
return peerExpireMultiaddr(_that.peerId,_that.multiaddr);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerIdentified():
return peerIdentified(_that.peerId,_that.agentVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  text,TResult? Function( String peerId,  String error)?  outboundFailure,TResult? Function( String peerId)?  callingPeer,TResult? Function( String peerId)?  receivedCallOffer,TResult? Function( String peerId)?  peerIsRinging,TResult? Function( String peerId)?  callAccepted,TResult? Function( String peerId)?  callRefused,TResult? Function( String peerId)?  callCanceled,TResult? Function( String peerId)?  callEnded,TResult? Function( String peerId,  String address)?  peerDiscovered,TResult? Function( String peerId,  PeerInfo info)?  peerInfoAcquired,TResult? Function( Map<String, DiscoveredPeerModel> peers)?  allDiscoveredPeers,TResult? Function( String peerId,  String multiaddr)?  peerExpireMultiaddr,TResult? Function( String peerId)?  peerExpired,TResult? Function( String peerId,  String agentVersion)?  peerIdentified,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that.peerId);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that.peerId);case AntennaDomainEvent_CallRefused() when callRefused != null:
return callRefused(_that.peerId);case AntennaDomainEvent_CallCanceled() when callCanceled != null:
return callCanceled(_that.peerId);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that.peerId);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId,_that.address);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_AllDiscoveredPeers() when allDiscoveredPeers != null:
return allDiscoveredPeers(_that.peers);case AntennaDomainEvent_PeerExpireMultiaddr() when peerExpireMultiaddr != null:
return peerExpireMultiaddr(_that.peerId,_that.multiaddr);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerIdentified() when peerIdentified != null:
return peerIdentified(_that.peerId,_that.agentVersion);case _:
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


class AntennaDomainEvent_OutboundFailure extends AntennaDomainEvent {
  const AntennaDomainEvent_OutboundFailure({required this.peerId, required this.error}): super._();
  

 final  String peerId;
 final  String error;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_OutboundFailureCopyWith<AntennaDomainEvent_OutboundFailure> get copyWith => _$AntennaDomainEvent_OutboundFailureCopyWithImpl<AntennaDomainEvent_OutboundFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_OutboundFailure&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,error);
}

@override
String toString() {
    return 'AntennaDomainEvent.outboundFailure(peerId: $peerId, error: $error)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_OutboundFailureCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_OutboundFailureCopyWith(AntennaDomainEvent_OutboundFailure value, $Res Function(AntennaDomainEvent_OutboundFailure) _then) = _$AntennaDomainEvent_OutboundFailureCopyWithImpl;
@useResult
$Res call({
 String peerId, String error
});




}
/// @nodoc
class _$AntennaDomainEvent_OutboundFailureCopyWithImpl<$Res>
    implements $AntennaDomainEvent_OutboundFailureCopyWith<$Res> {
  _$AntennaDomainEvent_OutboundFailureCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_OutboundFailure _self;
  final $Res Function(AntennaDomainEvent_OutboundFailure) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? error = null,}) {
  return _then(AntennaDomainEvent_OutboundFailure(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_CallingPeer extends AntennaDomainEvent {
  const AntennaDomainEvent_CallingPeer({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallingPeerCopyWith<AntennaDomainEvent_CallingPeer> get copyWith => _$AntennaDomainEvent_CallingPeerCopyWithImpl<AntennaDomainEvent_CallingPeer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallingPeer&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.callingPeer(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallingPeerCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallingPeerCopyWith(AntennaDomainEvent_CallingPeer value, $Res Function(AntennaDomainEvent_CallingPeer) _then) = _$AntennaDomainEvent_CallingPeerCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_CallingPeerCopyWithImpl<$Res>
    implements $AntennaDomainEvent_CallingPeerCopyWith<$Res> {
  _$AntennaDomainEvent_CallingPeerCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_CallingPeer _self;
  final $Res Function(AntennaDomainEvent_CallingPeer) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_CallingPeer(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_ReceivedCallOffer extends AntennaDomainEvent {
  const AntennaDomainEvent_ReceivedCallOffer({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_ReceivedCallOfferCopyWith<AntennaDomainEvent_ReceivedCallOffer> get copyWith => _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl<AntennaDomainEvent_ReceivedCallOffer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_ReceivedCallOffer&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.receivedCallOffer(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_ReceivedCallOfferCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_ReceivedCallOfferCopyWith(AntennaDomainEvent_ReceivedCallOffer value, $Res Function(AntennaDomainEvent_ReceivedCallOffer) _then) = _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl<$Res>
    implements $AntennaDomainEvent_ReceivedCallOfferCopyWith<$Res> {
  _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_ReceivedCallOffer _self;
  final $Res Function(AntennaDomainEvent_ReceivedCallOffer) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_ReceivedCallOffer(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PeerIsRinging extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerIsRinging({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerIsRingingCopyWith<AntennaDomainEvent_PeerIsRinging> get copyWith => _$AntennaDomainEvent_PeerIsRingingCopyWithImpl<AntennaDomainEvent_PeerIsRinging>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerIsRinging&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerIsRinging(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerIsRingingCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerIsRingingCopyWith(AntennaDomainEvent_PeerIsRinging value, $Res Function(AntennaDomainEvent_PeerIsRinging) _then) = _$AntennaDomainEvent_PeerIsRingingCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerIsRingingCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerIsRingingCopyWith<$Res> {
  _$AntennaDomainEvent_PeerIsRingingCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerIsRinging _self;
  final $Res Function(AntennaDomainEvent_PeerIsRinging) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_PeerIsRinging(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_CallAccepted extends AntennaDomainEvent {
  const AntennaDomainEvent_CallAccepted({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallAcceptedCopyWith<AntennaDomainEvent_CallAccepted> get copyWith => _$AntennaDomainEvent_CallAcceptedCopyWithImpl<AntennaDomainEvent_CallAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallAccepted&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.callAccepted(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallAcceptedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallAcceptedCopyWith(AntennaDomainEvent_CallAccepted value, $Res Function(AntennaDomainEvent_CallAccepted) _then) = _$AntennaDomainEvent_CallAcceptedCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_CallAcceptedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_CallAcceptedCopyWith<$Res> {
  _$AntennaDomainEvent_CallAcceptedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_CallAccepted _self;
  final $Res Function(AntennaDomainEvent_CallAccepted) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_CallAccepted(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_CallRefused extends AntennaDomainEvent {
  const AntennaDomainEvent_CallRefused({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallRefusedCopyWith<AntennaDomainEvent_CallRefused> get copyWith => _$AntennaDomainEvent_CallRefusedCopyWithImpl<AntennaDomainEvent_CallRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallRefused&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.callRefused(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallRefusedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallRefusedCopyWith(AntennaDomainEvent_CallRefused value, $Res Function(AntennaDomainEvent_CallRefused) _then) = _$AntennaDomainEvent_CallRefusedCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_CallRefusedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_CallRefusedCopyWith<$Res> {
  _$AntennaDomainEvent_CallRefusedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_CallRefused _self;
  final $Res Function(AntennaDomainEvent_CallRefused) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_CallRefused(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_CallCanceled extends AntennaDomainEvent {
  const AntennaDomainEvent_CallCanceled({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallCanceledCopyWith<AntennaDomainEvent_CallCanceled> get copyWith => _$AntennaDomainEvent_CallCanceledCopyWithImpl<AntennaDomainEvent_CallCanceled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallCanceled&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.callCanceled(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallCanceledCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallCanceledCopyWith(AntennaDomainEvent_CallCanceled value, $Res Function(AntennaDomainEvent_CallCanceled) _then) = _$AntennaDomainEvent_CallCanceledCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_CallCanceledCopyWithImpl<$Res>
    implements $AntennaDomainEvent_CallCanceledCopyWith<$Res> {
  _$AntennaDomainEvent_CallCanceledCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_CallCanceled _self;
  final $Res Function(AntennaDomainEvent_CallCanceled) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_CallCanceled(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_CallEnded extends AntennaDomainEvent {
  const AntennaDomainEvent_CallEnded({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallEndedCopyWith<AntennaDomainEvent_CallEnded> get copyWith => _$AntennaDomainEvent_CallEndedCopyWithImpl<AntennaDomainEvent_CallEnded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallEnded&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.callEnded(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallEndedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallEndedCopyWith(AntennaDomainEvent_CallEnded value, $Res Function(AntennaDomainEvent_CallEnded) _then) = _$AntennaDomainEvent_CallEndedCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainEvent_CallEndedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_CallEndedCopyWith<$Res> {
  _$AntennaDomainEvent_CallEndedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_CallEnded _self;
  final $Res Function(AntennaDomainEvent_CallEnded) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_CallEnded(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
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


class AntennaDomainEvent_PeerInfoAcquired extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerInfoAcquired({required this.peerId, required this.info}): super._();
  

 final  String peerId;
 final  PeerInfo info;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerInfoAcquiredCopyWith<AntennaDomainEvent_PeerInfoAcquired> get copyWith => _$AntennaDomainEvent_PeerInfoAcquiredCopyWithImpl<AntennaDomainEvent_PeerInfoAcquired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerInfoAcquired&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.info, info) || other.info == info));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,info);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerInfoAcquired(peerId: $peerId, info: $info)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerInfoAcquiredCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerInfoAcquiredCopyWith(AntennaDomainEvent_PeerInfoAcquired value, $Res Function(AntennaDomainEvent_PeerInfoAcquired) _then) = _$AntennaDomainEvent_PeerInfoAcquiredCopyWithImpl;
@useResult
$Res call({
 String peerId, PeerInfo info
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerInfoAcquiredCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerInfoAcquiredCopyWith<$Res> {
  _$AntennaDomainEvent_PeerInfoAcquiredCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerInfoAcquired _self;
  final $Res Function(AntennaDomainEvent_PeerInfoAcquired) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? info = null,}) {
  return _then(AntennaDomainEvent_PeerInfoAcquired(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PeerInfo,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_AllDiscoveredPeers extends AntennaDomainEvent {
  const AntennaDomainEvent_AllDiscoveredPeers({required  Map<String, DiscoveredPeerModel> peers}): _peers = peers,super._();
  

 final  Map<String, DiscoveredPeerModel> _peers;
 Map<String, DiscoveredPeerModel> get peers {
  if (_peers is EqualUnmodifiableMapView) return _peers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_peers);
}


/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_AllDiscoveredPeersCopyWith<AntennaDomainEvent_AllDiscoveredPeers> get copyWith => _$AntennaDomainEvent_AllDiscoveredPeersCopyWithImpl<AntennaDomainEvent_AllDiscoveredPeers>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_AllDiscoveredPeers&&const DeepCollectionEquality().equals(other.peers, _peers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_peers));
}

@override
String toString() {
    return 'AntennaDomainEvent.allDiscoveredPeers(peers: $peers)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_AllDiscoveredPeersCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_AllDiscoveredPeersCopyWith(AntennaDomainEvent_AllDiscoveredPeers value, $Res Function(AntennaDomainEvent_AllDiscoveredPeers) _then) = _$AntennaDomainEvent_AllDiscoveredPeersCopyWithImpl;
@useResult
$Res call({
 Map<String, DiscoveredPeerModel> peers
});




}
/// @nodoc
class _$AntennaDomainEvent_AllDiscoveredPeersCopyWithImpl<$Res>
    implements $AntennaDomainEvent_AllDiscoveredPeersCopyWith<$Res> {
  _$AntennaDomainEvent_AllDiscoveredPeersCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_AllDiscoveredPeers _self;
  final $Res Function(AntennaDomainEvent_AllDiscoveredPeers) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peers = null,}) {
  return _then(AntennaDomainEvent_AllDiscoveredPeers(
peers: null == peers ? _self._peers : peers // ignore: cast_nullable_to_non_nullable
as Map<String, DiscoveredPeerModel>,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PeerExpireMultiaddr extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerExpireMultiaddr({required this.peerId, required this.multiaddr}): super._();
  

 final  String peerId;
 final  String multiaddr;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerExpireMultiaddrCopyWith<AntennaDomainEvent_PeerExpireMultiaddr> get copyWith => _$AntennaDomainEvent_PeerExpireMultiaddrCopyWithImpl<AntennaDomainEvent_PeerExpireMultiaddr>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerExpireMultiaddr&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.multiaddr, multiaddr) || other.multiaddr == multiaddr));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,multiaddr);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerExpireMultiaddr(peerId: $peerId, multiaddr: $multiaddr)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerExpireMultiaddrCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerExpireMultiaddrCopyWith(AntennaDomainEvent_PeerExpireMultiaddr value, $Res Function(AntennaDomainEvent_PeerExpireMultiaddr) _then) = _$AntennaDomainEvent_PeerExpireMultiaddrCopyWithImpl;
@useResult
$Res call({
 String peerId, String multiaddr
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerExpireMultiaddrCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerExpireMultiaddrCopyWith<$Res> {
  _$AntennaDomainEvent_PeerExpireMultiaddrCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerExpireMultiaddr _self;
  final $Res Function(AntennaDomainEvent_PeerExpireMultiaddr) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? multiaddr = null,}) {
  return _then(AntennaDomainEvent_PeerExpireMultiaddr(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,multiaddr: null == multiaddr ? _self.multiaddr : multiaddr // ignore: cast_nullable_to_non_nullable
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

/// @nodoc


class AntennaDomainEvent_PeerIdentified extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerIdentified({required this.peerId, required this.agentVersion}): super._();
  

 final  String peerId;
 final  String agentVersion;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerIdentifiedCopyWith<AntennaDomainEvent_PeerIdentified> get copyWith => _$AntennaDomainEvent_PeerIdentifiedCopyWithImpl<AntennaDomainEvent_PeerIdentified>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerIdentified&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.agentVersion, agentVersion) || other.agentVersion == agentVersion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,agentVersion);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerIdentified(peerId: $peerId, agentVersion: $agentVersion)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerIdentifiedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerIdentifiedCopyWith(AntennaDomainEvent_PeerIdentified value, $Res Function(AntennaDomainEvent_PeerIdentified) _then) = _$AntennaDomainEvent_PeerIdentifiedCopyWithImpl;
@useResult
$Res call({
 String peerId, String agentVersion
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerIdentifiedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerIdentifiedCopyWith<$Res> {
  _$AntennaDomainEvent_PeerIdentifiedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerIdentified _self;
  final $Res Function(AntennaDomainEvent_PeerIdentified) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? agentVersion = null,}) {
  return _then(AntennaDomainEvent_PeerIdentified(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,agentVersion: null == agentVersion ? _self.agentVersion : agentVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
