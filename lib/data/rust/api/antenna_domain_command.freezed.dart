// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'antenna_domain_command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AntennaDomainCommand {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AntennaDomainCommand()';
}


}

/// @nodoc
class $AntennaDomainCommandCopyWith<$Res>  {
$AntennaDomainCommandCopyWith(AntennaDomainCommand _, $Res Function(AntennaDomainCommand) __);
}


/// Adds pattern-matching-related methods to [AntennaDomainCommand].
extension AntennaDomainCommandPatterns on AntennaDomainCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainCommand_StartCall value)?  startCall,TResult Function( AntennaDomainCommand_AcceptCall value)?  acceptCall,TResult Function( AntennaDomainCommand_EndCall value)?  endCall,TResult Function( AntennaDomainCommand_SendIceCandidate value)?  sendIceCandidate,TResult Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,TResult Function( AntennaDomainCommand_ToggleLocalDiscovery value)?  toggleLocalDiscovery,TResult Function( AntennaDomainCommand_ToggleExternalDiscovery value)?  toggleExternalDiscovery,TResult Function( AntennaDomainCommand_CreateGroupChat value)?  createGroupChat,TResult Function( AntennaDomainCommand_InviteToGroupChat value)?  inviteToGroupChat,TResult Function( AntennaDomainCommand_SubToTopic value)?  subToTopic,TResult Function( AntennaDomainCommand_SendGroupChatMessage value)?  sendGroupChatMessage,TResult Function( AntennaDomainCommand_QuitGroupChat value)?  quitGroupChat,TResult Function( AntennaDomainCommand_SendDirectMessage value)?  sendDirectMessage,TResult Function( AntennaDomainCommand_ToggleListenners value)?  toggleListenners,TResult Function( AntennaDomainCommand_CloseAllConnections value)?  closeAllConnections,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case AntennaDomainCommand_ToggleLocalDiscovery() when toggleLocalDiscovery != null:
return toggleLocalDiscovery(_that);case AntennaDomainCommand_ToggleExternalDiscovery() when toggleExternalDiscovery != null:
return toggleExternalDiscovery(_that);case AntennaDomainCommand_CreateGroupChat() when createGroupChat != null:
return createGroupChat(_that);case AntennaDomainCommand_InviteToGroupChat() when inviteToGroupChat != null:
return inviteToGroupChat(_that);case AntennaDomainCommand_SubToTopic() when subToTopic != null:
return subToTopic(_that);case AntennaDomainCommand_SendGroupChatMessage() when sendGroupChatMessage != null:
return sendGroupChatMessage(_that);case AntennaDomainCommand_QuitGroupChat() when quitGroupChat != null:
return quitGroupChat(_that);case AntennaDomainCommand_SendDirectMessage() when sendDirectMessage != null:
return sendDirectMessage(_that);case AntennaDomainCommand_ToggleListenners() when toggleListenners != null:
return toggleListenners(_that);case AntennaDomainCommand_CloseAllConnections() when closeAllConnections != null:
return closeAllConnections(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainCommand_StartCall value)  startCall,required TResult Function( AntennaDomainCommand_AcceptCall value)  acceptCall,required TResult Function( AntennaDomainCommand_EndCall value)  endCall,required TResult Function( AntennaDomainCommand_SendIceCandidate value)  sendIceCandidate,required TResult Function( AntennaDomainCommand_PublishIdentity value)  publishIdentity,required TResult Function( AntennaDomainCommand_SyncProfile value)  syncProfile,required TResult Function( AntennaDomainCommand_ToggleLocalDiscovery value)  toggleLocalDiscovery,required TResult Function( AntennaDomainCommand_ToggleExternalDiscovery value)  toggleExternalDiscovery,required TResult Function( AntennaDomainCommand_CreateGroupChat value)  createGroupChat,required TResult Function( AntennaDomainCommand_InviteToGroupChat value)  inviteToGroupChat,required TResult Function( AntennaDomainCommand_SubToTopic value)  subToTopic,required TResult Function( AntennaDomainCommand_SendGroupChatMessage value)  sendGroupChatMessage,required TResult Function( AntennaDomainCommand_QuitGroupChat value)  quitGroupChat,required TResult Function( AntennaDomainCommand_SendDirectMessage value)  sendDirectMessage,required TResult Function( AntennaDomainCommand_ToggleListenners value)  toggleListenners,required TResult Function( AntennaDomainCommand_CloseAllConnections value)  closeAllConnections,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall():
return startCall(_that);case AntennaDomainCommand_AcceptCall():
return acceptCall(_that);case AntennaDomainCommand_EndCall():
return endCall(_that);case AntennaDomainCommand_SendIceCandidate():
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity():
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile():
return syncProfile(_that);case AntennaDomainCommand_ToggleLocalDiscovery():
return toggleLocalDiscovery(_that);case AntennaDomainCommand_ToggleExternalDiscovery():
return toggleExternalDiscovery(_that);case AntennaDomainCommand_CreateGroupChat():
return createGroupChat(_that);case AntennaDomainCommand_InviteToGroupChat():
return inviteToGroupChat(_that);case AntennaDomainCommand_SubToTopic():
return subToTopic(_that);case AntennaDomainCommand_SendGroupChatMessage():
return sendGroupChatMessage(_that);case AntennaDomainCommand_QuitGroupChat():
return quitGroupChat(_that);case AntennaDomainCommand_SendDirectMessage():
return sendDirectMessage(_that);case AntennaDomainCommand_ToggleListenners():
return toggleListenners(_that);case AntennaDomainCommand_CloseAllConnections():
return closeAllConnections(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainCommand_StartCall value)?  startCall,TResult? Function( AntennaDomainCommand_AcceptCall value)?  acceptCall,TResult? Function( AntennaDomainCommand_EndCall value)?  endCall,TResult? Function( AntennaDomainCommand_SendIceCandidate value)?  sendIceCandidate,TResult? Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult? Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,TResult? Function( AntennaDomainCommand_ToggleLocalDiscovery value)?  toggleLocalDiscovery,TResult? Function( AntennaDomainCommand_ToggleExternalDiscovery value)?  toggleExternalDiscovery,TResult? Function( AntennaDomainCommand_CreateGroupChat value)?  createGroupChat,TResult? Function( AntennaDomainCommand_InviteToGroupChat value)?  inviteToGroupChat,TResult? Function( AntennaDomainCommand_SubToTopic value)?  subToTopic,TResult? Function( AntennaDomainCommand_SendGroupChatMessage value)?  sendGroupChatMessage,TResult? Function( AntennaDomainCommand_QuitGroupChat value)?  quitGroupChat,TResult? Function( AntennaDomainCommand_SendDirectMessage value)?  sendDirectMessage,TResult? Function( AntennaDomainCommand_ToggleListenners value)?  toggleListenners,TResult? Function( AntennaDomainCommand_CloseAllConnections value)?  closeAllConnections,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case AntennaDomainCommand_ToggleLocalDiscovery() when toggleLocalDiscovery != null:
return toggleLocalDiscovery(_that);case AntennaDomainCommand_ToggleExternalDiscovery() when toggleExternalDiscovery != null:
return toggleExternalDiscovery(_that);case AntennaDomainCommand_CreateGroupChat() when createGroupChat != null:
return createGroupChat(_that);case AntennaDomainCommand_InviteToGroupChat() when inviteToGroupChat != null:
return inviteToGroupChat(_that);case AntennaDomainCommand_SubToTopic() when subToTopic != null:
return subToTopic(_that);case AntennaDomainCommand_SendGroupChatMessage() when sendGroupChatMessage != null:
return sendGroupChatMessage(_that);case AntennaDomainCommand_QuitGroupChat() when quitGroupChat != null:
return quitGroupChat(_that);case AntennaDomainCommand_SendDirectMessage() when sendDirectMessage != null:
return sendDirectMessage(_that);case AntennaDomainCommand_ToggleListenners() when toggleListenners != null:
return toggleListenners(_that);case AntennaDomainCommand_CloseAllConnections() when closeAllConnections != null:
return closeAllConnections(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String peerId,  String sdp)?  startCall,TResult Function( String peerId,  String sdp)?  acceptCall,TResult Function( String peerId)?  endCall,TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  sendIceCandidate,TResult Function()?  publishIdentity,TResult Function( PeerProfile profile)?  syncProfile,TResult Function( bool toggle)?  toggleLocalDiscovery,TResult Function( bool toggle)?  toggleExternalDiscovery,TResult Function( String chatId,  Set<String> peerIds,  String chatName)?  createGroupChat,TResult Function( String chatId,  Set<String> peerIds,  String chatName)?  inviteToGroupChat,TResult Function( String chatId)?  subToTopic,TResult Function( String chatId,  String content)?  sendGroupChatMessage,TResult Function( String chatId)?  quitGroupChat,TResult Function( String peerId,  String messageId,  String content)?  sendDirectMessage,TResult Function( bool toggle)?  toggleListenners,TResult Function()?  closeAllConnections,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.profile);case AntennaDomainCommand_ToggleLocalDiscovery() when toggleLocalDiscovery != null:
return toggleLocalDiscovery(_that.toggle);case AntennaDomainCommand_ToggleExternalDiscovery() when toggleExternalDiscovery != null:
return toggleExternalDiscovery(_that.toggle);case AntennaDomainCommand_CreateGroupChat() when createGroupChat != null:
return createGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_InviteToGroupChat() when inviteToGroupChat != null:
return inviteToGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_SubToTopic() when subToTopic != null:
return subToTopic(_that.chatId);case AntennaDomainCommand_SendGroupChatMessage() when sendGroupChatMessage != null:
return sendGroupChatMessage(_that.chatId,_that.content);case AntennaDomainCommand_QuitGroupChat() when quitGroupChat != null:
return quitGroupChat(_that.chatId);case AntennaDomainCommand_SendDirectMessage() when sendDirectMessage != null:
return sendDirectMessage(_that.peerId,_that.messageId,_that.content);case AntennaDomainCommand_ToggleListenners() when toggleListenners != null:
return toggleListenners(_that.toggle);case AntennaDomainCommand_CloseAllConnections() when closeAllConnections != null:
return closeAllConnections();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String peerId,  String sdp)  startCall,required TResult Function( String peerId,  String sdp)  acceptCall,required TResult Function( String peerId)  endCall,required TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)  sendIceCandidate,required TResult Function()  publishIdentity,required TResult Function( PeerProfile profile)  syncProfile,required TResult Function( bool toggle)  toggleLocalDiscovery,required TResult Function( bool toggle)  toggleExternalDiscovery,required TResult Function( String chatId,  Set<String> peerIds,  String chatName)  createGroupChat,required TResult Function( String chatId,  Set<String> peerIds,  String chatName)  inviteToGroupChat,required TResult Function( String chatId)  subToTopic,required TResult Function( String chatId,  String content)  sendGroupChatMessage,required TResult Function( String chatId)  quitGroupChat,required TResult Function( String peerId,  String messageId,  String content)  sendDirectMessage,required TResult Function( bool toggle)  toggleListenners,required TResult Function()  closeAllConnections,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall():
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall():
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_EndCall():
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate():
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity():
return publishIdentity();case AntennaDomainCommand_SyncProfile():
return syncProfile(_that.profile);case AntennaDomainCommand_ToggleLocalDiscovery():
return toggleLocalDiscovery(_that.toggle);case AntennaDomainCommand_ToggleExternalDiscovery():
return toggleExternalDiscovery(_that.toggle);case AntennaDomainCommand_CreateGroupChat():
return createGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_InviteToGroupChat():
return inviteToGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_SubToTopic():
return subToTopic(_that.chatId);case AntennaDomainCommand_SendGroupChatMessage():
return sendGroupChatMessage(_that.chatId,_that.content);case AntennaDomainCommand_QuitGroupChat():
return quitGroupChat(_that.chatId);case AntennaDomainCommand_SendDirectMessage():
return sendDirectMessage(_that.peerId,_that.messageId,_that.content);case AntennaDomainCommand_ToggleListenners():
return toggleListenners(_that.toggle);case AntennaDomainCommand_CloseAllConnections():
return closeAllConnections();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String peerId,  String sdp)?  startCall,TResult? Function( String peerId,  String sdp)?  acceptCall,TResult? Function( String peerId)?  endCall,TResult? Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  sendIceCandidate,TResult? Function()?  publishIdentity,TResult? Function( PeerProfile profile)?  syncProfile,TResult? Function( bool toggle)?  toggleLocalDiscovery,TResult? Function( bool toggle)?  toggleExternalDiscovery,TResult? Function( String chatId,  Set<String> peerIds,  String chatName)?  createGroupChat,TResult? Function( String chatId,  Set<String> peerIds,  String chatName)?  inviteToGroupChat,TResult? Function( String chatId)?  subToTopic,TResult? Function( String chatId,  String content)?  sendGroupChatMessage,TResult? Function( String chatId)?  quitGroupChat,TResult? Function( String peerId,  String messageId,  String content)?  sendDirectMessage,TResult? Function( bool toggle)?  toggleListenners,TResult? Function()?  closeAllConnections,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.profile);case AntennaDomainCommand_ToggleLocalDiscovery() when toggleLocalDiscovery != null:
return toggleLocalDiscovery(_that.toggle);case AntennaDomainCommand_ToggleExternalDiscovery() when toggleExternalDiscovery != null:
return toggleExternalDiscovery(_that.toggle);case AntennaDomainCommand_CreateGroupChat() when createGroupChat != null:
return createGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_InviteToGroupChat() when inviteToGroupChat != null:
return inviteToGroupChat(_that.chatId,_that.peerIds,_that.chatName);case AntennaDomainCommand_SubToTopic() when subToTopic != null:
return subToTopic(_that.chatId);case AntennaDomainCommand_SendGroupChatMessage() when sendGroupChatMessage != null:
return sendGroupChatMessage(_that.chatId,_that.content);case AntennaDomainCommand_QuitGroupChat() when quitGroupChat != null:
return quitGroupChat(_that.chatId);case AntennaDomainCommand_SendDirectMessage() when sendDirectMessage != null:
return sendDirectMessage(_that.peerId,_that.messageId,_that.content);case AntennaDomainCommand_ToggleListenners() when toggleListenners != null:
return toggleListenners(_that.toggle);case AntennaDomainCommand_CloseAllConnections() when closeAllConnections != null:
return closeAllConnections();case _:
  return null;

}
}

}

/// @nodoc


class AntennaDomainCommand_StartCall extends AntennaDomainCommand {
  const AntennaDomainCommand_StartCall({required this.peerId, required this.sdp}): super._();
  

 final  String peerId;
 final  String sdp;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_StartCallCopyWith<AntennaDomainCommand_StartCall> get copyWith => _$AntennaDomainCommand_StartCallCopyWithImpl<AntennaDomainCommand_StartCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_StartCall&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.sdp, sdp) || other.sdp == sdp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,sdp);
}

@override
String toString() {
    return 'AntennaDomainCommand.startCall(peerId: $peerId, sdp: $sdp)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_StartCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_StartCallCopyWith(AntennaDomainCommand_StartCall value, $Res Function(AntennaDomainCommand_StartCall) _then) = _$AntennaDomainCommand_StartCallCopyWithImpl;
@useResult
$Res call({
 String peerId, String sdp
});




}
/// @nodoc
class _$AntennaDomainCommand_StartCallCopyWithImpl<$Res>
    implements $AntennaDomainCommand_StartCallCopyWith<$Res> {
  _$AntennaDomainCommand_StartCallCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_StartCall _self;
  final $Res Function(AntennaDomainCommand_StartCall) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? sdp = null,}) {
  return _then(AntennaDomainCommand_StartCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,sdp: null == sdp ? _self.sdp : sdp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_AcceptCall extends AntennaDomainCommand {
  const AntennaDomainCommand_AcceptCall({required this.peerId, required this.sdp}): super._();
  

 final  String peerId;
 final  String sdp;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_AcceptCallCopyWith<AntennaDomainCommand_AcceptCall> get copyWith => _$AntennaDomainCommand_AcceptCallCopyWithImpl<AntennaDomainCommand_AcceptCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_AcceptCall&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.sdp, sdp) || other.sdp == sdp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,sdp);
}

@override
String toString() {
    return 'AntennaDomainCommand.acceptCall(peerId: $peerId, sdp: $sdp)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_AcceptCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_AcceptCallCopyWith(AntennaDomainCommand_AcceptCall value, $Res Function(AntennaDomainCommand_AcceptCall) _then) = _$AntennaDomainCommand_AcceptCallCopyWithImpl;
@useResult
$Res call({
 String peerId, String sdp
});




}
/// @nodoc
class _$AntennaDomainCommand_AcceptCallCopyWithImpl<$Res>
    implements $AntennaDomainCommand_AcceptCallCopyWith<$Res> {
  _$AntennaDomainCommand_AcceptCallCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_AcceptCall _self;
  final $Res Function(AntennaDomainCommand_AcceptCall) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? sdp = null,}) {
  return _then(AntennaDomainCommand_AcceptCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,sdp: null == sdp ? _self.sdp : sdp // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_EndCall extends AntennaDomainCommand {
  const AntennaDomainCommand_EndCall({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_EndCallCopyWith<AntennaDomainCommand_EndCall> get copyWith => _$AntennaDomainCommand_EndCallCopyWithImpl<AntennaDomainCommand_EndCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_EndCall&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainCommand.endCall(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_EndCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_EndCallCopyWith(AntennaDomainCommand_EndCall value, $Res Function(AntennaDomainCommand_EndCall) _then) = _$AntennaDomainCommand_EndCallCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainCommand_EndCallCopyWithImpl<$Res>
    implements $AntennaDomainCommand_EndCallCopyWith<$Res> {
  _$AntennaDomainCommand_EndCallCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_EndCall _self;
  final $Res Function(AntennaDomainCommand_EndCall) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainCommand_EndCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_SendIceCandidate extends AntennaDomainCommand {
  const AntennaDomainCommand_SendIceCandidate({required this.peerId, required this.candidate, required this.sdpMLineIndex, required this.sdpMId}): super._();
  

 final  String peerId;
 final  String candidate;
 final  int sdpMLineIndex;
 final  String sdpMId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SendIceCandidateCopyWith<AntennaDomainCommand_SendIceCandidate> get copyWith => _$AntennaDomainCommand_SendIceCandidateCopyWithImpl<AntennaDomainCommand_SendIceCandidate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SendIceCandidate&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.candidate, candidate) || other.candidate == candidate)&&(identical(other.sdpMLineIndex, sdpMLineIndex) || other.sdpMLineIndex == sdpMLineIndex)&&(identical(other.sdpMId, sdpMId) || other.sdpMId == sdpMId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,candidate,sdpMLineIndex,sdpMId);
}

@override
String toString() {
    return 'AntennaDomainCommand.sendIceCandidate(peerId: $peerId, candidate: $candidate, sdpMLineIndex: $sdpMLineIndex, sdpMId: $sdpMId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SendIceCandidateCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SendIceCandidateCopyWith(AntennaDomainCommand_SendIceCandidate value, $Res Function(AntennaDomainCommand_SendIceCandidate) _then) = _$AntennaDomainCommand_SendIceCandidateCopyWithImpl;
@useResult
$Res call({
 String peerId, String candidate, int sdpMLineIndex, String sdpMId
});




}
/// @nodoc
class _$AntennaDomainCommand_SendIceCandidateCopyWithImpl<$Res>
    implements $AntennaDomainCommand_SendIceCandidateCopyWith<$Res> {
  _$AntennaDomainCommand_SendIceCandidateCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_SendIceCandidate _self;
  final $Res Function(AntennaDomainCommand_SendIceCandidate) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? candidate = null,Object? sdpMLineIndex = null,Object? sdpMId = null,}) {
  return _then(AntennaDomainCommand_SendIceCandidate(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,candidate: null == candidate ? _self.candidate : candidate // ignore: cast_nullable_to_non_nullable
as String,sdpMLineIndex: null == sdpMLineIndex ? _self.sdpMLineIndex : sdpMLineIndex // ignore: cast_nullable_to_non_nullable
as int,sdpMId: null == sdpMId ? _self.sdpMId : sdpMId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_PublishIdentity extends AntennaDomainCommand {
  const AntennaDomainCommand_PublishIdentity(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_PublishIdentity);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AntennaDomainCommand.publishIdentity()';
}


}




/// @nodoc


class AntennaDomainCommand_SyncProfile extends AntennaDomainCommand {
  const AntennaDomainCommand_SyncProfile({required this.profile}): super._();
  

 final  PeerProfile profile;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SyncProfileCopyWith<AntennaDomainCommand_SyncProfile> get copyWith => _$AntennaDomainCommand_SyncProfileCopyWithImpl<AntennaDomainCommand_SyncProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SyncProfile&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile);
}

@override
String toString() {
    return 'AntennaDomainCommand.syncProfile(profile: $profile)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SyncProfileCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SyncProfileCopyWith(AntennaDomainCommand_SyncProfile value, $Res Function(AntennaDomainCommand_SyncProfile) _then) = _$AntennaDomainCommand_SyncProfileCopyWithImpl;
@useResult
$Res call({
 PeerProfile profile
});




}
/// @nodoc
class _$AntennaDomainCommand_SyncProfileCopyWithImpl<$Res>
    implements $AntennaDomainCommand_SyncProfileCopyWith<$Res> {
  _$AntennaDomainCommand_SyncProfileCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_SyncProfile _self;
  final $Res Function(AntennaDomainCommand_SyncProfile) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,}) {
  return _then(AntennaDomainCommand_SyncProfile(
profile: null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as PeerProfile,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_ToggleLocalDiscovery extends AntennaDomainCommand {
  const AntennaDomainCommand_ToggleLocalDiscovery({required this.toggle}): super._();
  

 final  bool toggle;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_ToggleLocalDiscoveryCopyWith<AntennaDomainCommand_ToggleLocalDiscovery> get copyWith => _$AntennaDomainCommand_ToggleLocalDiscoveryCopyWithImpl<AntennaDomainCommand_ToggleLocalDiscovery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_ToggleLocalDiscovery&&(identical(other.toggle, toggle) || other.toggle == toggle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,toggle);
}

@override
String toString() {
    return 'AntennaDomainCommand.toggleLocalDiscovery(toggle: $toggle)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_ToggleLocalDiscoveryCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_ToggleLocalDiscoveryCopyWith(AntennaDomainCommand_ToggleLocalDiscovery value, $Res Function(AntennaDomainCommand_ToggleLocalDiscovery) _then) = _$AntennaDomainCommand_ToggleLocalDiscoveryCopyWithImpl;
@useResult
$Res call({
 bool toggle
});




}
/// @nodoc
class _$AntennaDomainCommand_ToggleLocalDiscoveryCopyWithImpl<$Res>
    implements $AntennaDomainCommand_ToggleLocalDiscoveryCopyWith<$Res> {
  _$AntennaDomainCommand_ToggleLocalDiscoveryCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_ToggleLocalDiscovery _self;
  final $Res Function(AntennaDomainCommand_ToggleLocalDiscovery) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? toggle = null,}) {
  return _then(AntennaDomainCommand_ToggleLocalDiscovery(
toggle: null == toggle ? _self.toggle : toggle // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_ToggleExternalDiscovery extends AntennaDomainCommand {
  const AntennaDomainCommand_ToggleExternalDiscovery({required this.toggle}): super._();
  

 final  bool toggle;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_ToggleExternalDiscoveryCopyWith<AntennaDomainCommand_ToggleExternalDiscovery> get copyWith => _$AntennaDomainCommand_ToggleExternalDiscoveryCopyWithImpl<AntennaDomainCommand_ToggleExternalDiscovery>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_ToggleExternalDiscovery&&(identical(other.toggle, toggle) || other.toggle == toggle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,toggle);
}

@override
String toString() {
    return 'AntennaDomainCommand.toggleExternalDiscovery(toggle: $toggle)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_ToggleExternalDiscoveryCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_ToggleExternalDiscoveryCopyWith(AntennaDomainCommand_ToggleExternalDiscovery value, $Res Function(AntennaDomainCommand_ToggleExternalDiscovery) _then) = _$AntennaDomainCommand_ToggleExternalDiscoveryCopyWithImpl;
@useResult
$Res call({
 bool toggle
});




}
/// @nodoc
class _$AntennaDomainCommand_ToggleExternalDiscoveryCopyWithImpl<$Res>
    implements $AntennaDomainCommand_ToggleExternalDiscoveryCopyWith<$Res> {
  _$AntennaDomainCommand_ToggleExternalDiscoveryCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_ToggleExternalDiscovery _self;
  final $Res Function(AntennaDomainCommand_ToggleExternalDiscovery) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? toggle = null,}) {
  return _then(AntennaDomainCommand_ToggleExternalDiscovery(
toggle: null == toggle ? _self.toggle : toggle // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_CreateGroupChat extends AntennaDomainCommand {
  const AntennaDomainCommand_CreateGroupChat({required this.chatId, required  Set<String> peerIds, required this.chatName}): _peerIds = peerIds,super._();
  

 final  String chatId;
 final  Set<String> _peerIds;
 Set<String> get peerIds {
  if (_peerIds is EqualUnmodifiableSetView) return _peerIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_peerIds);
}

 final  String chatName;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_CreateGroupChatCopyWith<AntennaDomainCommand_CreateGroupChat> get copyWith => _$AntennaDomainCommand_CreateGroupChatCopyWithImpl<AntennaDomainCommand_CreateGroupChat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_CreateGroupChat&&(identical(other.chatId, chatId) || other.chatId == chatId)&&const DeepCollectionEquality().equals(other.peerIds, _peerIds)&&(identical(other.chatName, chatName) || other.chatName == chatName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId,const DeepCollectionEquality().hash(_peerIds),chatName);
}

@override
String toString() {
    return 'AntennaDomainCommand.createGroupChat(chatId: $chatId, peerIds: $peerIds, chatName: $chatName)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_CreateGroupChatCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_CreateGroupChatCopyWith(AntennaDomainCommand_CreateGroupChat value, $Res Function(AntennaDomainCommand_CreateGroupChat) _then) = _$AntennaDomainCommand_CreateGroupChatCopyWithImpl;
@useResult
$Res call({
 String chatId, Set<String> peerIds, String chatName
});




}
/// @nodoc
class _$AntennaDomainCommand_CreateGroupChatCopyWithImpl<$Res>
    implements $AntennaDomainCommand_CreateGroupChatCopyWith<$Res> {
  _$AntennaDomainCommand_CreateGroupChatCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_CreateGroupChat _self;
  final $Res Function(AntennaDomainCommand_CreateGroupChat) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? peerIds = null,Object? chatName = null,}) {
  return _then(AntennaDomainCommand_CreateGroupChat(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,peerIds: null == peerIds ? _self._peerIds : peerIds // ignore: cast_nullable_to_non_nullable
as Set<String>,chatName: null == chatName ? _self.chatName : chatName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_InviteToGroupChat extends AntennaDomainCommand {
  const AntennaDomainCommand_InviteToGroupChat({required this.chatId, required  Set<String> peerIds, required this.chatName}): _peerIds = peerIds,super._();
  

 final  String chatId;
 final  Set<String> _peerIds;
 Set<String> get peerIds {
  if (_peerIds is EqualUnmodifiableSetView) return _peerIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_peerIds);
}

 final  String chatName;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_InviteToGroupChatCopyWith<AntennaDomainCommand_InviteToGroupChat> get copyWith => _$AntennaDomainCommand_InviteToGroupChatCopyWithImpl<AntennaDomainCommand_InviteToGroupChat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_InviteToGroupChat&&(identical(other.chatId, chatId) || other.chatId == chatId)&&const DeepCollectionEquality().equals(other.peerIds, _peerIds)&&(identical(other.chatName, chatName) || other.chatName == chatName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId,const DeepCollectionEquality().hash(_peerIds),chatName);
}

@override
String toString() {
    return 'AntennaDomainCommand.inviteToGroupChat(chatId: $chatId, peerIds: $peerIds, chatName: $chatName)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_InviteToGroupChatCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_InviteToGroupChatCopyWith(AntennaDomainCommand_InviteToGroupChat value, $Res Function(AntennaDomainCommand_InviteToGroupChat) _then) = _$AntennaDomainCommand_InviteToGroupChatCopyWithImpl;
@useResult
$Res call({
 String chatId, Set<String> peerIds, String chatName
});




}
/// @nodoc
class _$AntennaDomainCommand_InviteToGroupChatCopyWithImpl<$Res>
    implements $AntennaDomainCommand_InviteToGroupChatCopyWith<$Res> {
  _$AntennaDomainCommand_InviteToGroupChatCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_InviteToGroupChat _self;
  final $Res Function(AntennaDomainCommand_InviteToGroupChat) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? peerIds = null,Object? chatName = null,}) {
  return _then(AntennaDomainCommand_InviteToGroupChat(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,peerIds: null == peerIds ? _self._peerIds : peerIds // ignore: cast_nullable_to_non_nullable
as Set<String>,chatName: null == chatName ? _self.chatName : chatName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_SubToTopic extends AntennaDomainCommand {
  const AntennaDomainCommand_SubToTopic({required this.chatId}): super._();
  

 final  String chatId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SubToTopicCopyWith<AntennaDomainCommand_SubToTopic> get copyWith => _$AntennaDomainCommand_SubToTopicCopyWithImpl<AntennaDomainCommand_SubToTopic>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SubToTopic&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId);
}

@override
String toString() {
    return 'AntennaDomainCommand.subToTopic(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SubToTopicCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SubToTopicCopyWith(AntennaDomainCommand_SubToTopic value, $Res Function(AntennaDomainCommand_SubToTopic) _then) = _$AntennaDomainCommand_SubToTopicCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$AntennaDomainCommand_SubToTopicCopyWithImpl<$Res>
    implements $AntennaDomainCommand_SubToTopicCopyWith<$Res> {
  _$AntennaDomainCommand_SubToTopicCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_SubToTopic _self;
  final $Res Function(AntennaDomainCommand_SubToTopic) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(AntennaDomainCommand_SubToTopic(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_SendGroupChatMessage extends AntennaDomainCommand {
  const AntennaDomainCommand_SendGroupChatMessage({required this.chatId, required this.content}): super._();
  

 final  String chatId;
 final  String content;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SendGroupChatMessageCopyWith<AntennaDomainCommand_SendGroupChatMessage> get copyWith => _$AntennaDomainCommand_SendGroupChatMessageCopyWithImpl<AntennaDomainCommand_SendGroupChatMessage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SendGroupChatMessage&&(identical(other.chatId, chatId) || other.chatId == chatId)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId,content);
}

@override
String toString() {
    return 'AntennaDomainCommand.sendGroupChatMessage(chatId: $chatId, content: $content)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SendGroupChatMessageCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SendGroupChatMessageCopyWith(AntennaDomainCommand_SendGroupChatMessage value, $Res Function(AntennaDomainCommand_SendGroupChatMessage) _then) = _$AntennaDomainCommand_SendGroupChatMessageCopyWithImpl;
@useResult
$Res call({
 String chatId, String content
});




}
/// @nodoc
class _$AntennaDomainCommand_SendGroupChatMessageCopyWithImpl<$Res>
    implements $AntennaDomainCommand_SendGroupChatMessageCopyWith<$Res> {
  _$AntennaDomainCommand_SendGroupChatMessageCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_SendGroupChatMessage _self;
  final $Res Function(AntennaDomainCommand_SendGroupChatMessage) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,Object? content = null,}) {
  return _then(AntennaDomainCommand_SendGroupChatMessage(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_QuitGroupChat extends AntennaDomainCommand {
  const AntennaDomainCommand_QuitGroupChat({required this.chatId}): super._();
  

 final  String chatId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_QuitGroupChatCopyWith<AntennaDomainCommand_QuitGroupChat> get copyWith => _$AntennaDomainCommand_QuitGroupChatCopyWithImpl<AntennaDomainCommand_QuitGroupChat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_QuitGroupChat&&(identical(other.chatId, chatId) || other.chatId == chatId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,chatId);
}

@override
String toString() {
    return 'AntennaDomainCommand.quitGroupChat(chatId: $chatId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_QuitGroupChatCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_QuitGroupChatCopyWith(AntennaDomainCommand_QuitGroupChat value, $Res Function(AntennaDomainCommand_QuitGroupChat) _then) = _$AntennaDomainCommand_QuitGroupChatCopyWithImpl;
@useResult
$Res call({
 String chatId
});




}
/// @nodoc
class _$AntennaDomainCommand_QuitGroupChatCopyWithImpl<$Res>
    implements $AntennaDomainCommand_QuitGroupChatCopyWith<$Res> {
  _$AntennaDomainCommand_QuitGroupChatCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_QuitGroupChat _self;
  final $Res Function(AntennaDomainCommand_QuitGroupChat) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? chatId = null,}) {
  return _then(AntennaDomainCommand_QuitGroupChat(
chatId: null == chatId ? _self.chatId : chatId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_SendDirectMessage extends AntennaDomainCommand {
  const AntennaDomainCommand_SendDirectMessage({required this.peerId, required this.messageId, required this.content}): super._();
  

 final  String peerId;
 final  String messageId;
 final  String content;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SendDirectMessageCopyWith<AntennaDomainCommand_SendDirectMessage> get copyWith => _$AntennaDomainCommand_SendDirectMessageCopyWithImpl<AntennaDomainCommand_SendDirectMessage>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SendDirectMessage&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.messageId, messageId) || other.messageId == messageId)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,messageId,content);
}

@override
String toString() {
    return 'AntennaDomainCommand.sendDirectMessage(peerId: $peerId, messageId: $messageId, content: $content)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SendDirectMessageCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SendDirectMessageCopyWith(AntennaDomainCommand_SendDirectMessage value, $Res Function(AntennaDomainCommand_SendDirectMessage) _then) = _$AntennaDomainCommand_SendDirectMessageCopyWithImpl;
@useResult
$Res call({
 String peerId, String messageId, String content
});




}
/// @nodoc
class _$AntennaDomainCommand_SendDirectMessageCopyWithImpl<$Res>
    implements $AntennaDomainCommand_SendDirectMessageCopyWith<$Res> {
  _$AntennaDomainCommand_SendDirectMessageCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_SendDirectMessage _self;
  final $Res Function(AntennaDomainCommand_SendDirectMessage) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? messageId = null,Object? content = null,}) {
  return _then(AntennaDomainCommand_SendDirectMessage(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,messageId: null == messageId ? _self.messageId : messageId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_ToggleListenners extends AntennaDomainCommand {
  const AntennaDomainCommand_ToggleListenners({required this.toggle}): super._();
  

 final  bool toggle;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_ToggleListennersCopyWith<AntennaDomainCommand_ToggleListenners> get copyWith => _$AntennaDomainCommand_ToggleListennersCopyWithImpl<AntennaDomainCommand_ToggleListenners>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_ToggleListenners&&(identical(other.toggle, toggle) || other.toggle == toggle));
}


@override
int get hashCode {
    return Object.hash(runtimeType,toggle);
}

@override
String toString() {
    return 'AntennaDomainCommand.toggleListenners(toggle: $toggle)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_ToggleListennersCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_ToggleListennersCopyWith(AntennaDomainCommand_ToggleListenners value, $Res Function(AntennaDomainCommand_ToggleListenners) _then) = _$AntennaDomainCommand_ToggleListennersCopyWithImpl;
@useResult
$Res call({
 bool toggle
});




}
/// @nodoc
class _$AntennaDomainCommand_ToggleListennersCopyWithImpl<$Res>
    implements $AntennaDomainCommand_ToggleListennersCopyWith<$Res> {
  _$AntennaDomainCommand_ToggleListennersCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_ToggleListenners _self;
  final $Res Function(AntennaDomainCommand_ToggleListenners) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? toggle = null,}) {
  return _then(AntennaDomainCommand_ToggleListenners(
toggle: null == toggle ? _self.toggle : toggle // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_CloseAllConnections extends AntennaDomainCommand {
  const AntennaDomainCommand_CloseAllConnections(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_CloseAllConnections);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AntennaDomainCommand.closeAllConnections()';
}


}




// dart format on
