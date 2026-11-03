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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainEvent_Text value)?  text,TResult Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult Function( AntennaDomainEvent_ReceivedIceCandidate value)?  receivedIceCandidate,TResult Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult Function( AntennaDomainEvent_PeerInfoAcquired value)?  peerInfoAcquired,TResult Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult Function( AntennaDomainEvent_PeerConnectionStatusChanged value)?  peerConnectionStatusChanged,TResult Function( AntennaDomainEvent_GroupChatJoined value)?  groupChatJoined,TResult Function( AntennaDomainEvent_GroupChatMessageSent value)?  groupChatMessageSent,TResult Function( AntennaDomainEvent_GroupChatMessageReceived value)?  groupChatMessageReceived,TResult Function( AntennaDomainEvent_DirectMessageReceived value)?  directMessageReceived,TResult Function( AntennaDomainEvent_DirectMessageAcknowledged value)?  directMessageAcknowledged,required TResult orElse(),}){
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
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupChatJoined() when groupChatJoined != null:
return groupChatJoined(_that);case AntennaDomainEvent_GroupChatMessageSent() when groupChatMessageSent != null:
return groupChatMessageSent(_that);case AntennaDomainEvent_GroupChatMessageReceived() when groupChatMessageReceived != null:
return groupChatMessageReceived(_that);case AntennaDomainEvent_DirectMessageReceived() when directMessageReceived != null:
return directMessageReceived(_that);case AntennaDomainEvent_DirectMessageAcknowledged() when directMessageAcknowledged != null:
return directMessageAcknowledged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainEvent_Text value)  text,required TResult Function( AntennaDomainEvent_OutboundFailure value)  outboundFailure,required TResult Function( AntennaDomainEvent_CallingPeer value)  callingPeer,required TResult Function( AntennaDomainEvent_ReceivedCallOffer value)  receivedCallOffer,required TResult Function( AntennaDomainEvent_PeerIsRinging value)  peerIsRinging,required TResult Function( AntennaDomainEvent_CallAccepted value)  callAccepted,required TResult Function( AntennaDomainEvent_CallEnded value)  callEnded,required TResult Function( AntennaDomainEvent_ReceivedIceCandidate value)  receivedIceCandidate,required TResult Function( AntennaDomainEvent_PeerDiscovered value)  peerDiscovered,required TResult Function( AntennaDomainEvent_PeerInfoAcquired value)  peerInfoAcquired,required TResult Function( AntennaDomainEvent_PeerExpired value)  peerExpired,required TResult Function( AntennaDomainEvent_PeerConnectionStatusChanged value)  peerConnectionStatusChanged,required TResult Function( AntennaDomainEvent_GroupChatJoined value)  groupChatJoined,required TResult Function( AntennaDomainEvent_GroupChatMessageSent value)  groupChatMessageSent,required TResult Function( AntennaDomainEvent_GroupChatMessageReceived value)  groupChatMessageReceived,required TResult Function( AntennaDomainEvent_DirectMessageReceived value)  directMessageReceived,required TResult Function( AntennaDomainEvent_DirectMessageAcknowledged value)  directMessageAcknowledged,}){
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
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired():
return peerInfoAcquired(_that);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged():
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupChatJoined():
return groupChatJoined(_that);case AntennaDomainEvent_GroupChatMessageSent():
return groupChatMessageSent(_that);case AntennaDomainEvent_GroupChatMessageReceived():
return groupChatMessageReceived(_that);case AntennaDomainEvent_DirectMessageReceived():
return directMessageReceived(_that);case AntennaDomainEvent_DirectMessageAcknowledged():
return directMessageAcknowledged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainEvent_Text value)?  text,TResult? Function( AntennaDomainEvent_OutboundFailure value)?  outboundFailure,TResult? Function( AntennaDomainEvent_CallingPeer value)?  callingPeer,TResult? Function( AntennaDomainEvent_ReceivedCallOffer value)?  receivedCallOffer,TResult? Function( AntennaDomainEvent_PeerIsRinging value)?  peerIsRinging,TResult? Function( AntennaDomainEvent_CallAccepted value)?  callAccepted,TResult? Function( AntennaDomainEvent_CallEnded value)?  callEnded,TResult? Function( AntennaDomainEvent_ReceivedIceCandidate value)?  receivedIceCandidate,TResult? Function( AntennaDomainEvent_PeerDiscovered value)?  peerDiscovered,TResult? Function( AntennaDomainEvent_PeerInfoAcquired value)?  peerInfoAcquired,TResult? Function( AntennaDomainEvent_PeerExpired value)?  peerExpired,TResult? Function( AntennaDomainEvent_PeerConnectionStatusChanged value)?  peerConnectionStatusChanged,TResult? Function( AntennaDomainEvent_GroupChatJoined value)?  groupChatJoined,TResult? Function( AntennaDomainEvent_GroupChatMessageSent value)?  groupChatMessageSent,TResult? Function( AntennaDomainEvent_GroupChatMessageReceived value)?  groupChatMessageReceived,TResult? Function( AntennaDomainEvent_DirectMessageReceived value)?  directMessageReceived,TResult? Function( AntennaDomainEvent_DirectMessageAcknowledged value)?  directMessageAcknowledged,}){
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
return peerDiscovered(_that);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that);case AntennaDomainEvent_GroupChatJoined() when groupChatJoined != null:
return groupChatJoined(_that);case AntennaDomainEvent_GroupChatMessageSent() when groupChatMessageSent != null:
return groupChatMessageSent(_that);case AntennaDomainEvent_GroupChatMessageReceived() when groupChatMessageReceived != null:
return groupChatMessageReceived(_that);case AntennaDomainEvent_DirectMessageReceived() when directMessageReceived != null:
return directMessageReceived(_that);case AntennaDomainEvent_DirectMessageAcknowledged() when directMessageAcknowledged != null:
return directMessageAcknowledged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  text,TResult Function( String peerId,  String error)?  outboundFailure,TResult Function( String peerId)?  callingPeer,TResult Function( String peerId,  String sdp)?  receivedCallOffer,TResult Function( String peerId)?  peerIsRinging,TResult Function( String peerId,  String sdp)?  callAccepted,TResult Function( String peerId)?  callEnded,TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  receivedIceCandidate,TResult Function( String peerId)?  peerDiscovered,TResult Function( String peerId,  PeerInfo info)?  peerInfoAcquired,TResult Function( String peerId)?  peerExpired,TResult Function( String peerId,  PeerConnectionStatus status)?  peerConnectionStatusChanged,TResult Function( String chatId,  String name)?  groupChatJoined,TResult Function( String messageId)?  groupChatMessageSent,TResult Function( String messageId,  String chatId,  String peerId,  String content)?  groupChatMessageReceived,TResult Function( String peerId,  String messageId,  String content)?  directMessageReceived,TResult Function( String peerId,  String messageId)?  directMessageAcknowledged,required TResult orElse(),}) {final _that = this;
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
return peerDiscovered(_that.peerId);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupChatJoined() when groupChatJoined != null:
return groupChatJoined(_that.chatId,_that.name);case AntennaDomainEvent_GroupChatMessageSent() when groupChatMessageSent != null:
return groupChatMessageSent(_that.messageId);case AntennaDomainEvent_GroupChatMessageReceived() when groupChatMessageReceived != null:
return groupChatMessageReceived(_that.messageId,_that.chatId,_that.peerId,_that.content);case AntennaDomainEvent_DirectMessageReceived() when directMessageReceived != null:
return directMessageReceived(_that.peerId,_that.messageId,_that.content);case AntennaDomainEvent_DirectMessageAcknowledged() when directMessageAcknowledged != null:
return directMessageAcknowledged(_that.peerId,_that.messageId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  text,required TResult Function( String peerId,  String error)  outboundFailure,required TResult Function( String peerId)  callingPeer,required TResult Function( String peerId,  String sdp)  receivedCallOffer,required TResult Function( String peerId)  peerIsRinging,required TResult Function( String peerId,  String sdp)  callAccepted,required TResult Function( String peerId)  callEnded,required TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)  receivedIceCandidate,required TResult Function( String peerId)  peerDiscovered,required TResult Function( String peerId,  PeerInfo info)  peerInfoAcquired,required TResult Function( String peerId)  peerExpired,required TResult Function( String peerId,  PeerConnectionStatus status)  peerConnectionStatusChanged,required TResult Function( String chatId,  String name)  groupChatJoined,required TResult Function( String messageId)  groupChatMessageSent,required TResult Function( String messageId,  String chatId,  String peerId,  String content)  groupChatMessageReceived,required TResult Function( String peerId,  String messageId,  String content)  directMessageReceived,required TResult Function( String peerId,  String messageId)  directMessageAcknowledged,}) {final _that = this;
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
return peerDiscovered(_that.peerId);case AntennaDomainEvent_PeerInfoAcquired():
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_PeerExpired():
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged():
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupChatJoined():
return groupChatJoined(_that.chatId,_that.name);case AntennaDomainEvent_GroupChatMessageSent():
return groupChatMessageSent(_that.messageId);case AntennaDomainEvent_GroupChatMessageReceived():
return groupChatMessageReceived(_that.messageId,_that.chatId,_that.peerId,_that.content);case AntennaDomainEvent_DirectMessageReceived():
return directMessageReceived(_that.peerId,_that.messageId,_that.content);case AntennaDomainEvent_DirectMessageAcknowledged():
return directMessageAcknowledged(_that.peerId,_that.messageId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  text,TResult? Function( String peerId,  String error)?  outboundFailure,TResult? Function( String peerId)?  callingPeer,TResult? Function( String peerId,  String sdp)?  receivedCallOffer,TResult? Function( String peerId)?  peerIsRinging,TResult? Function( String peerId,  String sdp)?  callAccepted,TResult? Function( String peerId)?  callEnded,TResult? Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  receivedIceCandidate,TResult? Function( String peerId)?  peerDiscovered,TResult? Function( String peerId,  PeerInfo info)?  peerInfoAcquired,TResult? Function( String peerId)?  peerExpired,TResult? Function( String peerId,  PeerConnectionStatus status)?  peerConnectionStatusChanged,TResult? Function( String chatId,  String name)?  groupChatJoined,TResult? Function( String messageId)?  groupChatMessageSent,TResult? Function( String messageId,  String chatId,  String peerId,  String content)?  groupChatMessageReceived,TResult? Function( String peerId,  String messageId,  String content)?  directMessageReceived,TResult? Function( String peerId,  String messageId)?  directMessageAcknowledged,}) {final _that = this;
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
return peerDiscovered(_that.peerId);case AntennaDomainEvent_PeerInfoAcquired() when peerInfoAcquired != null:
return peerInfoAcquired(_that.peerId,_that.info);case AntennaDomainEvent_PeerExpired() when peerExpired != null:
return peerExpired(_that.peerId);case AntennaDomainEvent_PeerConnectionStatusChanged() when peerConnectionStatusChanged != null:
return peerConnectionStatusChanged(_that.peerId,_that.status);case AntennaDomainEvent_GroupChatJoined() when groupChatJoined != null:
return groupChatJoined(_that.chatId,_that.name);case AntennaDomainEvent_GroupChatMessageSent() when groupChatMessageSent != null:
return groupChatMessageSent(_that.messageId);case AntennaDomainEvent_GroupChatMessageReceived() when groupChatMessageReceived != null:
return groupChatMessageReceived(_that.messageId,_that.chatId,_that.peerId,_that.content);case AntennaDomainEvent_DirectMessageReceived() when directMessageReceived != null:
return directMessageReceived(_that.peerId,_that.messageId,_that.content);case AntennaDomainEvent_DirectMessageAcknowledged() when directMessageAcknowledged != null:
return directMessageAcknowledged(_that.peerId,_that.messageId);case _:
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


class AntennaDomainEvent_GroupChatJoined extends AntennaDomainEvent {
  const AntennaDomainEvent_GroupChatJoined({required this.chatId, required this.name}): super._();
  

 final  String chatId;
 final  String name;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_GroupChatJoinedCopyWith<AntennaDomainEvent_GroupChatJoined> get copyWith => _$AntennaDomainEvent_GroupChatJoinedCopyWithImpl<AntennaDomainEvent_GroupChatJoined>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_GroupChatJoined&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId,name);
}

@override
String toString() {
    return 'AntennaDomainEvent.groupChatJoined(chatId: $chatId, name: $name)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_GroupChatJoinedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_GroupChatJoinedCopyWith(AntennaDomainEvent_GroupChatJoined value, $Res Function(AntennaDomainEvent_GroupChatJoined) _then) = _$AntennaDomainEvent_GroupChatJoinedCopyWithImpl;
@useResult
$Res call({
 String chatId, String name
});




}
/// @nodoc
class _$AntennaDomainEvent_GroupChatJoinedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_GroupChatJoinedCopyWith<$Res> {
  _$AntennaDomainEvent_GroupChatJoinedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_GroupChatJoined _self;
  final $Res Function(AntennaDomainEvent_GroupChatJoined) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? name = null,}) {
  return _then(AntennaDomainEvent_GroupChatJoined(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_GroupChatMessageSent extends AntennaDomainEvent {
  const AntennaDomainEvent_GroupChatMessageSent({required this.messageId}): super._();
  

 final  String messageId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_GroupChatMessageSentCopyWith<AntennaDomainEvent_GroupChatMessageSent> get copyWith => _$AntennaDomainEvent_GroupChatMessageSentCopyWithImpl<AntennaDomainEvent_GroupChatMessageSent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_GroupChatMessageSent&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,messageId);
}

@override
String toString() {
    return 'AntennaDomainEvent.groupChatMessageSent(messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_GroupChatMessageSentCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_GroupChatMessageSentCopyWith(AntennaDomainEvent_GroupChatMessageSent value, $Res Function(AntennaDomainEvent_GroupChatMessageSent) _then) = _$AntennaDomainEvent_GroupChatMessageSentCopyWithImpl;
@useResult
$Res call({
 String messageId
});




}
/// @nodoc
class _$AntennaDomainEvent_GroupChatMessageSentCopyWithImpl<$Res>
    implements $AntennaDomainEvent_GroupChatMessageSentCopyWith<$Res> {
  _$AntennaDomainEvent_GroupChatMessageSentCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_GroupChatMessageSent _self;
  final $Res Function(AntennaDomainEvent_GroupChatMessageSent) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageId = null,}) {
  return _then(AntennaDomainEvent_GroupChatMessageSent(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_GroupChatMessageReceived extends AntennaDomainEvent {
  const AntennaDomainEvent_GroupChatMessageReceived({required this.messageId, required this.chatId, required this.peerId, required this.content}): super._();
  

 final  String messageId;
 final  String chatId;
 final  String peerId;
 final  String content;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_GroupChatMessageReceivedCopyWith<AntennaDomainEvent_GroupChatMessageReceived> get copyWith => _$AntennaDomainEvent_GroupChatMessageReceivedCopyWithImpl<AntennaDomainEvent_GroupChatMessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_GroupChatMessageReceived&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,messageId,chatId,peerId,content);
}

@override
String toString() {
    return 'AntennaDomainEvent.groupChatMessageReceived(messageId: $messageId, chatId: $chatId, peerId: $peerId, content: $content)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_GroupChatMessageReceivedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_GroupChatMessageReceivedCopyWith(AntennaDomainEvent_GroupChatMessageReceived value, $Res Function(AntennaDomainEvent_GroupChatMessageReceived) _then) = _$AntennaDomainEvent_GroupChatMessageReceivedCopyWithImpl;
@useResult
$Res call({
 String messageId, String chatId, String peerId, String content
});




}
/// @nodoc
class _$AntennaDomainEvent_GroupChatMessageReceivedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_GroupChatMessageReceivedCopyWith<$Res> {
  _$AntennaDomainEvent_GroupChatMessageReceivedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_GroupChatMessageReceived _self;
  final $Res Function(AntennaDomainEvent_GroupChatMessageReceived) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? messageId = null,Object? chatId = null,Object? peerId = null,Object? content = null,}) {
  return _then(AntennaDomainEvent_GroupChatMessageReceived(
messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_DirectMessageReceived extends AntennaDomainEvent {
  const AntennaDomainEvent_DirectMessageReceived({required this.peerId, required this.messageId, required this.content}): super._();
  

 final  String peerId;
 final  String messageId;
 final  String content;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_DirectMessageReceivedCopyWith<AntennaDomainEvent_DirectMessageReceived> get copyWith => _$AntennaDomainEvent_DirectMessageReceivedCopyWithImpl<AntennaDomainEvent_DirectMessageReceived>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_DirectMessageReceived&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,messageId,content);
}

@override
String toString() {
    return 'AntennaDomainEvent.directMessageReceived(peerId: $peerId, messageId: $messageId, content: $content)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_DirectMessageReceivedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_DirectMessageReceivedCopyWith(AntennaDomainEvent_DirectMessageReceived value, $Res Function(AntennaDomainEvent_DirectMessageReceived) _then) = _$AntennaDomainEvent_DirectMessageReceivedCopyWithImpl;
@useResult
$Res call({
 String peerId, String messageId, String content
});




}
/// @nodoc
class _$AntennaDomainEvent_DirectMessageReceivedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_DirectMessageReceivedCopyWith<$Res> {
  _$AntennaDomainEvent_DirectMessageReceivedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_DirectMessageReceived _self;
  final $Res Function(AntennaDomainEvent_DirectMessageReceived) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? messageId = null,Object? content = null,}) {
  return _then(AntennaDomainEvent_DirectMessageReceived(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainEvent_DirectMessageAcknowledged extends AntennaDomainEvent {
  const AntennaDomainEvent_DirectMessageAcknowledged({required this.peerId, required this.messageId}): super._();
  

 final  String peerId;
 final  String messageId;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainEvent_DirectMessageAcknowledgedCopyWith<AntennaDomainEvent_DirectMessageAcknowledged> get copyWith => _$AntennaDomainEvent_DirectMessageAcknowledgedCopyWithImpl<AntennaDomainEvent_DirectMessageAcknowledged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainEvent_DirectMessageAcknowledged&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.messageId, messageId) || other.messageId == messageId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,messageId);
}

@override
String toString() {
    return 'AntennaDomainEvent.directMessageAcknowledged(peerId: $peerId, messageId: $messageId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainEvent_DirectMessageAcknowledgedCopyWith<$Res> implements $AntennaDomainEventCopyWith<$Res> {
  factory $AntennaDomainEvent_DirectMessageAcknowledgedCopyWith(AntennaDomainEvent_DirectMessageAcknowledged value, $Res Function(AntennaDomainEvent_DirectMessageAcknowledged) _then) = _$AntennaDomainEvent_DirectMessageAcknowledgedCopyWithImpl;
@useResult
$Res call({
 String peerId, String messageId
});




}
/// @nodoc
class _$AntennaDomainEvent_DirectMessageAcknowledgedCopyWithImpl<$Res>
    implements $AntennaDomainEvent_DirectMessageAcknowledgedCopyWith<$Res> {
  _$AntennaDomainEvent_DirectMessageAcknowledgedCopyWithImpl(this._self, this._then);

  final AntennaDomainEvent_DirectMessageAcknowledged _self;
  final $Res Function(AntennaDomainEvent_DirectMessageAcknowledged) _then;

/// Create a copy of AntennaDomainEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? messageId = null,}) {
  return _then(AntennaDomainEvent_DirectMessageAcknowledged(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
