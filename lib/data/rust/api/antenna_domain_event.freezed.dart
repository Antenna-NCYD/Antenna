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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainEvent_Text value)?  text,TResult Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult Function( AntennaDomainEvent_ReceivedIceCandidate value)?  receivedIceCandidate,TResult Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult Function( AntennaDomainEvent_ProfileAcquired value)?  profileAcquired,TResult Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult Function( AntennaDomainEvent_PeerConnectionStatusChanged value)?  peerConnectionStatusChanged,TResult Function( AntennaDomainEvent_GroupJoined value)?  groupJoined,TResult Function( AntennaDomainEvent_GroupMessageReceived value)?  groupMessageReceived,TResult Function( AntennaDomainEvent_PrivateMessageReceived value)?  privateMessageReceived,TResult Function( AntennaDomainEvent_PrivateMessageAcknowledged value)?  privateMessageAcknowledged,TResult Function( AntennaDomainEvent_PrivateMessageFailed value)?  privateMessageFailed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that);case AntennaDomainEvent_ReceivedIceCandidate() when receivedIceCandidate != null:
return receivedIceCandidate(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_ProfileAcquired() when profileAcquired != null:
return profileAcquired(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupJoined() when groupJoined != null:
return groupJoined(_that);case AntennaDomainEvent_GroupMessageReceived() when groupMessageReceived != null:
return groupMessageReceived(_that);case AntennaDomainEvent_PrivateMessageReceived() when privateMessageReceived != null:
return privateMessageReceived(_that);case AntennaDomainEvent_PrivateMessageAcknowledged() when privateMessageAcknowledged != null:
return privateMessageAcknowledged(_that);case AntennaDomainEvent_PrivateMessageFailed() when privateMessageFailed != null:
return privateMessageFailed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainEvent_Text value)  text,required TResult Function( AntennaDomainEvent_OutboundFailure value)  outboundFailure,required TResult Function( AntennaDomainEvent_CallingPeer value)  callingPeer,required TResult Function( AntennaDomainEvent_ReceivedCallOffer value)  receivedCallOffer,required TResult Function( AntennaDomainEvent_PeerIsRinging value)  peerIsRinging,required TResult Function( AntennaDomainEvent_CallAccepted value)  callAccepted,required TResult Function( AntennaDomainEvent_CallEnded value)  callEnded,required TResult Function( AntennaDomainEvent_ReceivedIceCandidate value)  receivedIceCandidate,required TResult Function( AntennaDomainEvent_PeerDiscovered value)  peerDiscovered,required TResult Function( AntennaDomainEvent_ProfileAcquired value)  profileAcquired,required TResult Function( AntennaDomainEvent_PeerExpired value)  peerExpired,required TResult Function( AntennaDomainEvent_PeerConnectionStatusChanged value)  peerConnectionStatusChanged,required TResult Function( AntennaDomainEvent_GroupJoined value)  groupJoined,required TResult Function( AntennaDomainEvent_GroupMessageReceived value)  groupMessageReceived,required TResult Function( AntennaDomainEvent_PrivateMessageReceived value)  privateMessageReceived,required TResult Function( AntennaDomainEvent_PrivateMessageAcknowledged value)  privateMessageAcknowledged,required TResult Function( AntennaDomainEvent_PrivateMessageFailed value)  privateMessageFailed,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that);case AntennaDomainEvent_OutboundFailure():
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer():
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer():
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging():
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted():
return callAccepted(_that);case AntennaDomainEvent_CallEnded():
return callEnded(_that);case AntennaDomainEvent_ReceivedIceCandidate():
return receivedIceCandidate(_that);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that);case AntennaDomainEvent_ProfileAcquired():
return profileAcquired(_that);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged():
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupJoined():
return groupJoined(_that);case AntennaDomainEvent_GroupMessageReceived():
return groupMessageReceived(_that);case AntennaDomainEvent_PrivateMessageReceived():
return privateMessageReceived(_that);case AntennaDomainEvent_PrivateMessageAcknowledged():
return privateMessageAcknowledged(_that);case AntennaDomainEvent_PrivateMessageFailed():
return privateMessageFailed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainEvent_Text value)?  text,TResult? Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult? Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult? Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult? Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult? Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult? Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult? Function( AntennaDomainEvent_ReceivedIceCandidate value)?  receivedIceCandidate,TResult? Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult? Function( AntennaDomainEvent_ProfileAcquired value)?  profileAcquired,TResult? Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult? Function( AntennaDomainEvent_PeerConnectionStatusChanged value)?  peerConnectionStatusChanged,TResult? Function( AntennaDomainEvent_GroupJoined value)?  groupJoined,TResult? Function( AntennaDomainEvent_GroupMessageReceived value)?  groupMessageReceived,TResult? Function( AntennaDomainEvent_PrivateMessageReceived value)?  privateMessageReceived,TResult? Function( AntennaDomainEvent_PrivateMessageAcknowledged value)?  privateMessageAcknowledged,TResult? Function( AntennaDomainEvent_PrivateMessageFailed value)?  privateMessageFailed,}){
final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that);case AntennaDomainEvent_ReceivedIceCandidate() when receivedIceCandidate != null:
return receivedIceCandidate(_that);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that);case AntennaDomainEvent_ProfileAcquired() when profileAcquired != null:
return profileAcquired(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupJoined() when groupJoined != null:
return groupJoined(_that);case AntennaDomainEvent_GroupMessageReceived() when groupMessageReceived != null:
return groupMessageReceived(_that);case AntennaDomainEvent_PrivateMessageReceived() when privateMessageReceived != null:
return privateMessageReceived(_that);case AntennaDomainEvent_PrivateMessageAcknowledged() when privateMessageAcknowledged != null:
return privateMessageAcknowledged(_that);case AntennaDomainEvent_PrivateMessageFailed() when privateMessageFailed != null:
return privateMessageFailed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  text,TResult Function( String peerId,  String error)?  outboundFailure,TResult Function( String peerId)?  callingPeer,TResult Function( String peerId,  String sdp)?  receivedCallOffer,TResult Function( String peerId)?  peerIsRinging,TResult Function( String peerId,  String sdp)?  callAccepted,TResult Function( String peerId)?  callEnded,TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  receivedIceCandidate,TResult Function( String peerId)?  peerDiscovered,TResult Function( String peerId,  PeerProfile profile)?  profileAcquired,TResult Function( String peerId)?  peerExpired,TResult Function( String peerId,  PeerConnectionStatus status)?  peerConnectionStatusChanged,TResult Function( String conversationId,  String name)?  groupJoined,TResult Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)?  groupMessageReceived,TResult Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)?  privateMessageReceived,TResult Function( String peerId,  String messageId)?  privateMessageAcknowledged,TResult Function( String peerId,  String messageId)?  privateMessageFailed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that.peerId,_that.sdp);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that.peerId,_that.sdp);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that.peerId);case AntennaDomainEvent_ReceivedIceCandidate() when receivedIceCandidate != null:
return receivedIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId);case AntennaDomainEvent_ProfileAcquired() when profileAcquired != null:
return profileAcquired(_that.peerId,_that.profile);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupJoined() when groupJoined != null:
return groupJoined(_that.conversationId,_that.name);case AntennaDomainEvent_GroupMessageReceived() when groupMessageReceived != null:
return groupMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageReceived() when privateMessageReceived != null:
return privateMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageAcknowledged() when privateMessageAcknowledged != null:
return privateMessageAcknowledged(_that.peerId,_that.messageId);case AntennaDomainEvent_PrivateMessageFailed() when privateMessageFailed != null:
return privateMessageFailed(_that.peerId,_that.messageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  text,required TResult Function( String peerId,  String error)  outboundFailure,required TResult Function( String peerId)  callingPeer,required TResult Function( String peerId,  String sdp)  receivedCallOffer,required TResult Function( String peerId)  peerIsRinging,required TResult Function( String peerId,  String sdp)  callAccepted,required TResult Function( String peerId)  callEnded,required TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)  receivedIceCandidate,required TResult Function( String peerId)  peerDiscovered,required TResult Function( String peerId,  PeerProfile profile)  profileAcquired,required TResult Function( String peerId)  peerExpired,required TResult Function( String peerId,  PeerConnectionStatus status)  peerConnectionStatusChanged,required TResult Function( String conversationId,  String name)  groupJoined,required TResult Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)  groupMessageReceived,required TResult Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)  privateMessageReceived,required TResult Function( String peerId,  String messageId)  privateMessageAcknowledged,required TResult Function( String peerId,  String messageId)  privateMessageFailed,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text():
return text(_that.field0);case AntennaDomainEvent_OutboundFailure():
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer():
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer():
return receivedCallOffer(_that.peerId,_that.sdp);case AntennaDomainEvent_PeerIsRinging():
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted():
return callAccepted(_that.peerId,_that.sdp);case AntennaDomainEvent_CallEnded():
return callEnded(_that.peerId);case AntennaDomainEvent_ReceivedIceCandidate():
return receivedIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainEvent_PeerDiscovered():
return peerDiscovered(_that.peerId);case AntennaDomainEvent_ProfileAcquired():
return profileAcquired(_that.peerId,_that.profile);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged():
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupJoined():
return groupJoined(_that.conversationId,_that.name);case AntennaDomainEvent_GroupMessageReceived():
return groupMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageReceived():
return privateMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageAcknowledged():
return privateMessageAcknowledged(_that.peerId,_that.messageId);case AntennaDomainEvent_PrivateMessageFailed():
return privateMessageFailed(_that.peerId,_that.messageId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  text,TResult? Function( String peerId,  String error)?  outboundFailure,TResult? Function( String peerId)?  callingPeer,TResult? Function( String peerId,  String sdp)?  receivedCallOffer,TResult? Function( String peerId)?  peerIsRinging,TResult? Function( String peerId,  String sdp)?  callAccepted,TResult? Function( String peerId)?  callEnded,TResult? Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  receivedIceCandidate,TResult? Function( String peerId)?  peerDiscovered,TResult? Function( String peerId,  PeerProfile profile)?  profileAcquired,TResult? Function( String peerId)?  peerExpired,TResult? Function( String peerId,  PeerConnectionStatus status)?  peerConnectionStatusChanged,TResult? Function( String conversationId,  String name)?  groupJoined,TResult? Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)?  groupMessageReceived,TResult? Function( String conversationId,  String messageId,  String peerId,  String content,  PlatformInt64 sentAt)?  privateMessageReceived,TResult? Function( String peerId,  String messageId)?  privateMessageAcknowledged,TResult? Function( String peerId,  String messageId)?  privateMessageFailed,}) {final _that = this;
switch (_that) {
case AntennaDomainEvent_Text() when text != null:
return text(_that.field0);case AntennaDomainEvent_OutboundFailure() when outboundFailure != null:
return outboundFailure(_that.peerId,_that.error);case AntennaDomainEvent_CallingPeer() when callingPeer != null:
return callingPeer(_that.peerId);case AntennaDomainEvent_ReceivedCallOffer() when receivedCallOffer != null:
return receivedCallOffer(_that.peerId,_that.sdp);case AntennaDomainEvent_PeerIsRinging() when peerIsRinging != null:
return peerIsRinging(_that.peerId);case AntennaDomainEvent_CallAccepted() when callAccepted != null:
return callAccepted(_that.peerId,_that.sdp);case AntennaDomainEvent_CallEnded() when callEnded != null:
return callEnded(_that.peerId);case AntennaDomainEvent_ReceivedIceCandidate() when receivedIceCandidate != null:
return receivedIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainEvent_PeerDiscovered() when peerDiscovered != null:
return peerDiscovered(_that.peerId);case AntennaDomainEvent_ProfileAcquired() when profileAcquired != null:
return profileAcquired(_that.peerId,_that.profile);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupJoined() when groupJoined != null:
return groupJoined(_that.conversationId,_that.name);case AntennaDomainEvent_GroupMessageReceived() when groupMessageReceived != null:
return groupMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageReceived() when privateMessageReceived != null:
return privateMessageReceived(_that.conversationId,_that.messageId,_that.peerId,_that.content,_that.sentAt);case AntennaDomainEvent_PrivateMessageAcknowledged() when privateMessageAcknowledged != null:
return privateMessageAcknowledged(_that.peerId,_that.messageId);case AntennaDomainEvent_PrivateMessageFailed() when privateMessageFailed != null:
return privateMessageFailed(_that.peerId,_that.messageId);case _:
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
  const AntennaDomainEvent_ReceivedCallOffer({required this.peerId, required this.sdp}): super._();
  

 final  String peerId;
 final  String sdp;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_ReceivedCallOfferCopyWith<AntennaDomainEvent_ReceivedCallOffer> get copyWith => _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl<AntennaDomainEvent_ReceivedCallOffer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_ReceivedCallOffer&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.sdp, sdp) || other.sdp == sdp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,sdp);
}

@override
String toString() {
    return 'AntennaDomainEvent.receivedCallOffer(peerId: $peerId, sdp: $sdp)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_ReceivedCallOfferCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_ReceivedCallOfferCopyWith(AntennaDomainEvent_ReceivedCallOffer value, $Res Function(AntennaDomainEvent_ReceivedCallOffer) _then) = _$AntennaDomainEvent_ReceivedCallOfferCopyWithImpl;
@useResult
$Res call({
 String peerId, String sdp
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
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? sdp = null,}) {
  return _then(AntennaDomainEvent_ReceivedCallOffer(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,sdp: null == sdp ? _self.sdp : sdp // ignore: cast_nullable_to_non_nullable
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
  const AntennaDomainEvent_CallAccepted({required this.peerId, required this.sdp}): super._();
  

 final  String peerId;
 final  String sdp;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_CallAcceptedCopyWith<AntennaDomainEvent_CallAccepted> get copyWith => _$AntennaDomainEvent_CallAcceptedCopyWithImpl<AntennaDomainEvent_CallAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_CallAccepted&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.sdp, sdp) || other.sdp == sdp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,sdp);
}

@override
String toString() {
    return 'AntennaDomainEvent.callAccepted(peerId: $peerId, sdp: $sdp)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_CallAcceptedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_CallAcceptedCopyWith(AntennaDomainEvent_CallAccepted value, $Res Function(AntennaDomainEvent_CallAccepted) _then) = _$AntennaDomainEvent_CallAcceptedCopyWithImpl;
@useResult
$Res call({
 String peerId, String sdp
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
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? sdp = null,}) {
  return _then(AntennaDomainEvent_CallAccepted(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,sdp: null == sdp ? _self.sdp : sdp // ignore: cast_nullable_to_non_nullable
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


class AntennaDomainEvent_ReceivedIceCandidate extends AntennaDomainEvent {
  const AntennaDomainEvent_ReceivedIceCandidate({required this.peerId, required this.candidate, required this.sdpMLineIndex, required this.sdpMId}): super._();
  

 final  String peerId;
 final  String candidate;
 final  int sdpMLineIndex;
 final  String sdpMId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_ReceivedIceCandidateCopyWith<AntennaDomainEvent_ReceivedIceCandidate> get copyWith => _$AntennaDomainEvent_ReceivedIceCandidateCopyWithImpl<AntennaDomainEvent_ReceivedIceCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_ReceivedIceCandidate&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.sdpMLineIndex, sdpMLineIndex) || other.sdpMLineIndex == sdpMLineIndex)&&(identical(other.sdpMId, sdpMId) || other.sdpMId == sdpMId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,candidate,sdpMLineIndex,sdpMId);
}

@override
String toString() {
    return 'AntennaDomainEvent.receivedIceCandidate(peerId: $peerId, candidate: $candidate, sdpMLineIndex: $sdpMLineIndex, sdpMId: $sdpMId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_ReceivedIceCandidateCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_ReceivedIceCandidateCopyWith(AntennaDomainEvent_ReceivedIceCandidate value, $Res Function(AntennaDomainEvent_ReceivedIceCandidate) _then) = _$AntennaDomainEvent_ReceivedIceCandidateCopyWithImpl;
@useResult
$Res call({
 String peerId, String candidate, int sdpMLineIndex, String sdpMId
});




}
/// @nodoc
class _$AntennaDomainEvent_ReceivedIceCandidateCopyWithImpl<$Res>
    implements $AntennaDomainEvent_ReceivedIceCandidateCopyWith<$Res> {
  _$AntennaDomainEvent_ReceivedIceCandidateCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_ReceivedIceCandidate _self;
  final $Res Function(AntennaDomainEvent_ReceivedIceCandidate) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? candidate = null,Object? sdpMLineIndex = null,Object? sdpMId = null,}) {
  return _then(AntennaDomainEvent_ReceivedIceCandidate(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,sdpMLineIndex: null == sdpMLineIndex ? _self.sdpMLineIndex : sdpMLineIndex // ignore: cast_nullable_to_non_nullable
as int,sdpMId: null == sdpMId ? _self.sdpMId : sdpMId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PeerDiscovered extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerDiscovered({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerDiscoveredCopyWith<AntennaDomainEvent_PeerDiscovered> get copyWith => _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl<AntennaDomainEvent_PeerDiscovered>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerDiscovered&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerDiscovered(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerDiscoveredCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerDiscoveredCopyWith(AntennaDomainEvent_PeerDiscovered value, $Res Function(AntennaDomainEvent_PeerDiscovered) _then) = _$AntennaDomainEvent_PeerDiscoveredCopyWithImpl;
@useResult
$Res call({
 String peerId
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
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainEvent_PeerDiscovered(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_ProfileAcquired extends AntennaDomainEvent {
  const AntennaDomainEvent_ProfileAcquired({required this.peerId, required this.profile}): super._();
  

 final  String peerId;
 final  PeerProfile profile;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_ProfileAcquiredCopyWith<AntennaDomainEvent_ProfileAcquired> get copyWith => _$AntennaDomainEvent_ProfileAcquiredCopyWithImpl<AntennaDomainEvent_ProfileAcquired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_ProfileAcquired&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,profile);
}

@override
String toString() {
    return 'AntennaDomainEvent.profileAcquired(peerId: $peerId, profile: $profile)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_ProfileAcquiredCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_ProfileAcquiredCopyWith(AntennaDomainEvent_ProfileAcquired value, $Res Function(AntennaDomainEvent_ProfileAcquired) _then) = _$AntennaDomainEvent_ProfileAcquiredCopyWithImpl;
@useResult
$Res call({
 String peerId, PeerProfile profile
});




}
/// @nodoc
class _$AntennaDomainEvent_ProfileAcquiredCopyWithImpl<$Res>
    implements $AntennaDomainEvent_ProfileAcquiredCopyWith<$Res> {
  _$AntennaDomainEvent_ProfileAcquiredCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_ProfileAcquired _self;
  final $Res Function(AntennaDomainEvent_ProfileAcquired) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? profile = null,}) {
  return _then(AntennaDomainEvent_ProfileAcquired(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as PeerProfile,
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


class AntennaDomainEvent_PeerConnectionStatusChanged extends AntennaDomainEvent {
  const AntennaDomainEvent_PeerConnectionStatusChanged({required this.peerId, required this.status}): super._();
  

 final  String peerId;
 final  PeerConnectionStatus status;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PeerConnectionStatusChangedCopyWith<AntennaDomainEvent_PeerConnectionStatusChanged> get copyWith => _$AntennaDomainEvent_PeerConnectionStatusChangedCopyWithImpl<AntennaDomainEvent_PeerConnectionStatusChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PeerConnectionStatusChanged&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,status);
}

@override
String toString() {
    return 'AntennaDomainEvent.peerConnectionStatusChanged(peerId: $peerId, status: $status)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PeerConnectionStatusChangedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PeerConnectionStatusChangedCopyWith(AntennaDomainEvent_PeerConnectionStatusChanged value, $Res Function(AntennaDomainEvent_PeerConnectionStatusChanged) _then) = _$AntennaDomainEvent_PeerConnectionStatusChangedCopyWithImpl;
@useResult
$Res call({
 String peerId, PeerConnectionStatus status
});




}
/// @nodoc
class _$AntennaDomainEvent_PeerConnectionStatusChangedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PeerConnectionStatusChangedCopyWith<$Res> {
  _$AntennaDomainEvent_PeerConnectionStatusChangedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PeerConnectionStatusChanged _self;
  final $Res Function(AntennaDomainEvent_PeerConnectionStatusChanged) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? status = null,}) {
  return _then(AntennaDomainEvent_PeerConnectionStatusChanged(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PeerConnectionStatus,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_GroupJoined extends AntennaDomainEvent {
  const AntennaDomainEvent_GroupJoined({required this.conversationId, required this.name}): super._();
  

 final  String conversationId;
 final  String name;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_GroupJoinedCopyWith<AntennaDomainEvent_GroupJoined> get copyWith => _$AntennaDomainEvent_GroupJoinedCopyWithImpl<AntennaDomainEvent_GroupJoined>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_GroupJoined&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,conversationId,name);
}

@override
String toString() {
    return 'AntennaDomainEvent.groupJoined(conversationId: $conversationId, name: $name)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_GroupJoinedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_GroupJoinedCopyWith(AntennaDomainEvent_GroupJoined value, $Res Function(AntennaDomainEvent_GroupJoined) _then) = _$AntennaDomainEvent_GroupJoinedCopyWithImpl;
@useResult
$Res call({
 String conversationId, String name
});




}
/// @nodoc
class _$AntennaDomainEvent_GroupJoinedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_GroupJoinedCopyWith<$Res> {
  _$AntennaDomainEvent_GroupJoinedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_GroupJoined _self;
  final $Res Function(AntennaDomainEvent_GroupJoined) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? conversationId = null,Object? name = null,}) {
  return _then(AntennaDomainEvent_GroupJoined(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_GroupMessageReceived extends AntennaDomainEvent {
  const AntennaDomainEvent_GroupMessageReceived({required this.conversationId, required this.messageId, required this.peerId, required this.content, required this.sentAt}): super._();
  

 final  String conversationId;
 final  String messageId;
 final  String peerId;
 final  String content;
 final  PlatformInt64 sentAt;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_GroupMessageReceivedCopyWith<AntennaDomainEvent_GroupMessageReceived> get copyWith => _$AntennaDomainEvent_GroupMessageReceivedCopyWithImpl<AntennaDomainEvent_GroupMessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_GroupMessageReceived&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.content, content) || other.content == content)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,conversationId,messageId,peerId,content,sentAt);
}

@override
String toString() {
    return 'AntennaDomainEvent.groupMessageReceived(conversationId: $conversationId, messageId: $messageId, peerId: $peerId, content: $content, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_GroupMessageReceivedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_GroupMessageReceivedCopyWith(AntennaDomainEvent_GroupMessageReceived value, $Res Function(AntennaDomainEvent_GroupMessageReceived) _then) = _$AntennaDomainEvent_GroupMessageReceivedCopyWithImpl;
@useResult
$Res call({
 String conversationId, String messageId, String peerId, String content, PlatformInt64 sentAt
});




}
/// @nodoc
class _$AntennaDomainEvent_GroupMessageReceivedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_GroupMessageReceivedCopyWith<$Res> {
  _$AntennaDomainEvent_GroupMessageReceivedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_GroupMessageReceived _self;
  final $Res Function(AntennaDomainEvent_GroupMessageReceived) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? conversationId = null,Object? messageId = null,Object? peerId = null,Object? content = null,Object? sentAt = null,}) {
  return _then(AntennaDomainEvent_GroupMessageReceived(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as PlatformInt64,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PrivateMessageReceived extends AntennaDomainEvent {
  const AntennaDomainEvent_PrivateMessageReceived({required this.conversationId, required this.messageId, required this.peerId, required this.content, required this.sentAt}): super._();
  

 final  String conversationId;
 final  String messageId;
 final  String peerId;
 final  String content;
 final  PlatformInt64 sentAt;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PrivateMessageReceivedCopyWith<AntennaDomainEvent_PrivateMessageReceived> get copyWith => _$AntennaDomainEvent_PrivateMessageReceivedCopyWithImpl<AntennaDomainEvent_PrivateMessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PrivateMessageReceived&&(identical(other.conversationId, conversationId) || other.conversationId == conversationId)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.content, content) || other.content == content)&&(identical(other.sentAt, sentAt) || other.sentAt == sentAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,conversationId,messageId,peerId,content,sentAt);
}

@override
String toString() {
    return 'AntennaDomainEvent.privateMessageReceived(conversationId: $conversationId, messageId: $messageId, peerId: $peerId, content: $content, sentAt: $sentAt)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PrivateMessageReceivedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PrivateMessageReceivedCopyWith(AntennaDomainEvent_PrivateMessageReceived value, $Res Function(AntennaDomainEvent_PrivateMessageReceived) _then) = _$AntennaDomainEvent_PrivateMessageReceivedCopyWithImpl;
@useResult
$Res call({
 String conversationId, String messageId, String peerId, String content, PlatformInt64 sentAt
});




}
/// @nodoc
class _$AntennaDomainEvent_PrivateMessageReceivedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PrivateMessageReceivedCopyWith<$Res> {
  _$AntennaDomainEvent_PrivateMessageReceivedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PrivateMessageReceived _self;
  final $Res Function(AntennaDomainEvent_PrivateMessageReceived) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? conversationId = null,Object? messageId = null,Object? peerId = null,Object? content = null,Object? sentAt = null,}) {
  return _then(AntennaDomainEvent_PrivateMessageReceived(
conversationId: null == conversationId ? _self.conversationId : conversationId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,sentAt: null == sentAt ? _self.sentAt : sentAt // ignore: cast_nullable_to_non_nullable
as PlatformInt64,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PrivateMessageAcknowledged extends AntennaDomainEvent {
  const AntennaDomainEvent_PrivateMessageAcknowledged({required this.peerId, required this.messageId}): super._();
  

 final  String peerId;
 final  String messageId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PrivateMessageAcknowledgedCopyWith<AntennaDomainEvent_PrivateMessageAcknowledged> get copyWith => _$AntennaDomainEvent_PrivateMessageAcknowledgedCopyWithImpl<AntennaDomainEvent_PrivateMessageAcknowledged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PrivateMessageAcknowledged&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,messageId);
}

@override
String toString() {
    return 'AntennaDomainEvent.privateMessageAcknowledged(peerId: $peerId, messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PrivateMessageAcknowledgedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PrivateMessageAcknowledgedCopyWith(AntennaDomainEvent_PrivateMessageAcknowledged value, $Res Function(AntennaDomainEvent_PrivateMessageAcknowledged) _then) = _$AntennaDomainEvent_PrivateMessageAcknowledgedCopyWithImpl;
@useResult
$Res call({
 String peerId, String messageId
});




}
/// @nodoc
class _$AntennaDomainEvent_PrivateMessageAcknowledgedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PrivateMessageAcknowledgedCopyWith<$Res> {
  _$AntennaDomainEvent_PrivateMessageAcknowledgedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PrivateMessageAcknowledged _self;
  final $Res Function(AntennaDomainEvent_PrivateMessageAcknowledged) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? messageId = null,}) {
  return _then(AntennaDomainEvent_PrivateMessageAcknowledged(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_PrivateMessageFailed extends AntennaDomainEvent {
  const AntennaDomainEvent_PrivateMessageFailed({required this.peerId, required this.messageId}): super._();
  

 final  String peerId;
 final  String messageId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_PrivateMessageFailedCopyWith<AntennaDomainEvent_PrivateMessageFailed> get copyWith => _$AntennaDomainEvent_PrivateMessageFailedCopyWithImpl<AntennaDomainEvent_PrivateMessageFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_PrivateMessageFailed&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,messageId);
}

@override
String toString() {
    return 'AntennaDomainEvent.privateMessageFailed(peerId: $peerId, messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_PrivateMessageFailedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_PrivateMessageFailedCopyWith(AntennaDomainEvent_PrivateMessageFailed value, $Res Function(AntennaDomainEvent_PrivateMessageFailed) _then) = _$AntennaDomainEvent_PrivateMessageFailedCopyWithImpl;
@useResult
$Res call({
 String peerId, String messageId
});




}
/// @nodoc
class _$AntennaDomainEvent_PrivateMessageFailedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_PrivateMessageFailedCopyWith<$Res> {
  _$AntennaDomainEvent_PrivateMessageFailedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_PrivateMessageFailed _self;
  final $Res Function(AntennaDomainEvent_PrivateMessageFailed) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? messageId = null,}) {
  return _then(AntennaDomainEvent_PrivateMessageFailed(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
