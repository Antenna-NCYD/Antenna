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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainCommand_StartCall value)?  startCall,TResult Function( AntennaDomainCommand_AcceptCall value)?  acceptCall,TResult Function( AntennaDomainCommand_RefuseCall value)?  refuseCall,TResult Function( AntennaDomainCommand_CancelCall value)?  cancelCall,TResult Function( AntennaDomainCommand_EndCall value)?  endCall,TResult Function( AntennaDomainCommand_SendIceCandidate value)?  sendIceCandidate,TResult Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that);case AntennaDomainCommand_RefuseCall() when refuseCall != null:
return refuseCall(_that);case AntennaDomainCommand_CancelCall() when cancelCall != null:
return cancelCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainCommand_StartCall value)  startCall,required TResult Function( AntennaDomainCommand_AcceptCall value)  acceptCall,required TResult Function( AntennaDomainCommand_RefuseCall value)  refuseCall,required TResult Function( AntennaDomainCommand_CancelCall value)  cancelCall,required TResult Function( AntennaDomainCommand_EndCall value)  endCall,required TResult Function( AntennaDomainCommand_SendIceCandidate value)  sendIceCandidate,required TResult Function( AntennaDomainCommand_PublishIdentity value)  publishIdentity,required TResult Function( AntennaDomainCommand_SyncProfile value)  syncProfile,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall():
return startCall(_that);case AntennaDomainCommand_AcceptCall():
return acceptCall(_that);case AntennaDomainCommand_RefuseCall():
return refuseCall(_that);case AntennaDomainCommand_CancelCall():
return cancelCall(_that);case AntennaDomainCommand_EndCall():
return endCall(_that);case AntennaDomainCommand_SendIceCandidate():
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity():
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile():
return syncProfile(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainCommand_StartCall value)?  startCall,TResult? Function( AntennaDomainCommand_AcceptCall value)?  acceptCall,TResult? Function( AntennaDomainCommand_RefuseCall value)?  refuseCall,TResult? Function( AntennaDomainCommand_CancelCall value)?  cancelCall,TResult? Function( AntennaDomainCommand_EndCall value)?  endCall,TResult? Function( AntennaDomainCommand_SendIceCandidate value)?  sendIceCandidate,TResult? Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult? Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that);case AntennaDomainCommand_RefuseCall() when refuseCall != null:
return refuseCall(_that);case AntennaDomainCommand_CancelCall() when cancelCall != null:
return cancelCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String peerId,  String sdp)?  startCall,TResult Function( String peerId,  String sdp)?  acceptCall,TResult Function( String peerId)?  refuseCall,TResult Function( String peerId)?  cancelCall,TResult Function( String peerId)?  endCall,TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  sendIceCandidate,TResult Function()?  publishIdentity,TResult Function( PeerInfo info)?  syncProfile,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_RefuseCall() when refuseCall != null:
return refuseCall(_that.peerId);case AntennaDomainCommand_CancelCall() when cancelCall != null:
return cancelCall(_that.peerId);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.info);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String peerId,  String sdp)  startCall,required TResult Function( String peerId,  String sdp)  acceptCall,required TResult Function( String peerId)  refuseCall,required TResult Function( String peerId)  cancelCall,required TResult Function( String peerId)  endCall,required TResult Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)  sendIceCandidate,required TResult Function()  publishIdentity,required TResult Function( PeerInfo info)  syncProfile,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall():
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall():
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_RefuseCall():
return refuseCall(_that.peerId);case AntennaDomainCommand_CancelCall():
return cancelCall(_that.peerId);case AntennaDomainCommand_EndCall():
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate():
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity():
return publishIdentity();case AntennaDomainCommand_SyncProfile():
return syncProfile(_that.info);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String peerId,  String sdp)?  startCall,TResult? Function( String peerId,  String sdp)?  acceptCall,TResult? Function( String peerId)?  refuseCall,TResult? Function( String peerId)?  cancelCall,TResult? Function( String peerId)?  endCall,TResult? Function( String peerId,  String candidate,  int sdpMLineIndex,  String sdpMId)?  sendIceCandidate,TResult? Function()?  publishIdentity,TResult? Function( PeerInfo info)?  syncProfile,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.sdp);case AntennaDomainCommand_AcceptCall() when acceptCall != null:
return acceptCall(_that.peerId,_that.sdp);case AntennaDomainCommand_RefuseCall() when refuseCall != null:
return refuseCall(_that.peerId);case AntennaDomainCommand_CancelCall() when cancelCall != null:
return cancelCall(_that.peerId);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_SendIceCandidate() when sendIceCandidate != null:
return sendIceCandidate(_that.peerId,_that.candidate,_that.sdpMLineIndex,_that.sdpMId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.info);case _:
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


class AntennaDomainCommand_RefuseCall extends AntennaDomainCommand {
  const AntennaDomainCommand_RefuseCall({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_RefuseCallCopyWith<AntennaDomainCommand_RefuseCall> get copyWith => _$AntennaDomainCommand_RefuseCallCopyWithImpl<AntennaDomainCommand_RefuseCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_RefuseCall&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainCommand.refuseCall(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_RefuseCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_RefuseCallCopyWith(AntennaDomainCommand_RefuseCall value, $Res Function(AntennaDomainCommand_RefuseCall) _then) = _$AntennaDomainCommand_RefuseCallCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainCommand_RefuseCallCopyWithImpl<$Res>
    implements $AntennaDomainCommand_RefuseCallCopyWith<$Res> {
  _$AntennaDomainCommand_RefuseCallCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_RefuseCall _self;
  final $Res Function(AntennaDomainCommand_RefuseCall) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainCommand_RefuseCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_CancelCall extends AntennaDomainCommand {
  const AntennaDomainCommand_CancelCall({required this.peerId}): super._();
  

 final  String peerId;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_CancelCallCopyWith<AntennaDomainCommand_CancelCall> get copyWith => _$AntennaDomainCommand_CancelCallCopyWithImpl<AntennaDomainCommand_CancelCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_CancelCall&&(identical(other.peerId, peerId) || other.peerId == peerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId);
}

@override
String toString() {
    return 'AntennaDomainCommand.cancelCall(peerId: $peerId)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_CancelCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_CancelCallCopyWith(AntennaDomainCommand_CancelCall value, $Res Function(AntennaDomainCommand_CancelCall) _then) = _$AntennaDomainCommand_CancelCallCopyWithImpl;
@useResult
$Res call({
 String peerId
});




}
/// @nodoc
class _$AntennaDomainCommand_CancelCallCopyWithImpl<$Res>
    implements $AntennaDomainCommand_CancelCallCopyWith<$Res> {
  _$AntennaDomainCommand_CancelCallCopyWithImpl(this._self, this._then);

  final AntennaDomainCommand_CancelCall _self;
  final $Res Function(AntennaDomainCommand_CancelCall) _then;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,}) {
  return _then(AntennaDomainCommand_CancelCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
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
  const AntennaDomainCommand_SyncProfile({required this.info}): super._();
  

 final  PeerInfo info;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SyncProfileCopyWith<AntennaDomainCommand_SyncProfile> get copyWith => _$AntennaDomainCommand_SyncProfileCopyWithImpl<AntennaDomainCommand_SyncProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SyncProfile&&(identical(other.info, info) || other.info == info));
}


@override
int get hashCode {
    return Object.hash(runtimeType,info);
}

@override
String toString() {
    return 'AntennaDomainCommand.syncProfile(info: $info)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SyncProfileCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SyncProfileCopyWith(AntennaDomainCommand_SyncProfile value, $Res Function(AntennaDomainCommand_SyncProfile) _then) = _$AntennaDomainCommand_SyncProfileCopyWithImpl;
@useResult
$Res call({
 PeerInfo info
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
@pragma('vm:prefer-inline') $Res call({Object? info = null,}) {
  return _then(AntennaDomainCommand_SyncProfile(
info: null == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PeerInfo,
  ));
}


}

// dart format on
