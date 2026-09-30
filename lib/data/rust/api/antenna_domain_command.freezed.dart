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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,TResult Function( AntennaDomainCommand_StartCall value)?  startCall,TResult Function( AntennaDomainCommand_EndCall value)?  endCall,TResult Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult Function( AntennaDomainCommand_FetchDiscoveredPeers value)?  fetchDiscoveredPeers,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_FetchDiscoveredPeers() when fetchDiscoveredPeers != null:
return fetchDiscoveredPeers(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AntennaDomainCommand_SyncProfile value)  syncProfile,required TResult Function( AntennaDomainCommand_StartCall value)  startCall,required TResult Function( AntennaDomainCommand_EndCall value)  endCall,required TResult Function( AntennaDomainCommand_PublishIdentity value)  publishIdentity,required TResult Function( AntennaDomainCommand_FetchDiscoveredPeers value)  fetchDiscoveredPeers,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile():
return syncProfile(_that);case AntennaDomainCommand_StartCall():
return startCall(_that);case AntennaDomainCommand_EndCall():
return endCall(_that);case AntennaDomainCommand_PublishIdentity():
return publishIdentity(_that);case AntennaDomainCommand_FetchDiscoveredPeers():
return fetchDiscoveredPeers(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AntennaDomainCommand_SyncProfile value)?  syncProfile,TResult? Function( AntennaDomainCommand_StartCall value)?  startCall,TResult? Function( AntennaDomainCommand_EndCall value)?  endCall,TResult? Function( AntennaDomainCommand_PublishIdentity value)?  publishIdentity,TResult? Function( AntennaDomainCommand_FetchDiscoveredPeers value)?  fetchDiscoveredPeers,}){
final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that);case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity(_that);case AntennaDomainCommand_FetchDiscoveredPeers() when fetchDiscoveredPeers != null:
return fetchDiscoveredPeers(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String displayName)?  syncProfile,TResult Function( String peerId,  String address)?  startCall,TResult Function( String peerId)?  endCall,TResult Function()?  publishIdentity,TResult Function()?  fetchDiscoveredPeers,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.displayName);case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.address);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_FetchDiscoveredPeers() when fetchDiscoveredPeers != null:
return fetchDiscoveredPeers();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String displayName)  syncProfile,required TResult Function( String peerId,  String address)  startCall,required TResult Function( String peerId)  endCall,required TResult Function()  publishIdentity,required TResult Function()  fetchDiscoveredPeers,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile():
return syncProfile(_that.displayName);case AntennaDomainCommand_StartCall():
return startCall(_that.peerId,_that.address);case AntennaDomainCommand_EndCall():
return endCall(_that.peerId);case AntennaDomainCommand_PublishIdentity():
return publishIdentity();case AntennaDomainCommand_FetchDiscoveredPeers():
return fetchDiscoveredPeers();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String displayName)?  syncProfile,TResult? Function( String peerId,  String address)?  startCall,TResult? Function( String peerId)?  endCall,TResult? Function()?  publishIdentity,TResult? Function()?  fetchDiscoveredPeers,}) {final _that = this;
switch (_that) {
case AntennaDomainCommand_SyncProfile() when syncProfile != null:
return syncProfile(_that.displayName);case AntennaDomainCommand_StartCall() when startCall != null:
return startCall(_that.peerId,_that.address);case AntennaDomainCommand_EndCall() when endCall != null:
return endCall(_that.peerId);case AntennaDomainCommand_PublishIdentity() when publishIdentity != null:
return publishIdentity();case AntennaDomainCommand_FetchDiscoveredPeers() when fetchDiscoveredPeers != null:
return fetchDiscoveredPeers();case _:
  return null;

}
}

}

/// @nodoc


class AntennaDomainCommand_SyncProfile extends AntennaDomainCommand {
  const AntennaDomainCommand_SyncProfile({required this.displayName}): super._();
  

 final  String displayName;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_SyncProfileCopyWith<AntennaDomainCommand_SyncProfile> get copyWith => _$AntennaDomainCommand_SyncProfileCopyWithImpl<AntennaDomainCommand_SyncProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_SyncProfile&&(identical(other.displayName, displayName) || other.displayName == displayName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,displayName);
}

@override
String toString() {
    return 'AntennaDomainCommand.syncProfile(displayName: $displayName)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_SyncProfileCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_SyncProfileCopyWith(AntennaDomainCommand_SyncProfile value, $Res Function(AntennaDomainCommand_SyncProfile) _then) = _$AntennaDomainCommand_SyncProfileCopyWithImpl;
@useResult
$Res call({
 String displayName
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
@pragma('vm:prefer-inline') $Res call({Object? displayName = null,}) {
  return _then(AntennaDomainCommand_SyncProfile(
displayName: null == displayName ? _self.displayName : displayName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AntennaDomainCommand_StartCall extends AntennaDomainCommand {
  const AntennaDomainCommand_StartCall({required this.peerId, required this.address}): super._();
  

 final  String peerId;
 final  String address;

/// Create a copy of AntennaDomainCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AntennaDomainCommand_StartCallCopyWith<AntennaDomainCommand_StartCall> get copyWith => _$AntennaDomainCommand_StartCallCopyWithImpl<AntennaDomainCommand_StartCall>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_StartCall&&(identical(other.peerId, peerId) || other.peerId == peerId)&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,peerId,address);
}

@override
String toString() {
    return 'AntennaDomainCommand.startCall(peerId: $peerId, address: $address)';
}


}

/// @nodoc
abstract mixin class $AntennaDomainCommand_StartCallCopyWith<$Res> implements $AntennaDomainCommandCopyWith<$Res> {
  factory $AntennaDomainCommand_StartCallCopyWith(AntennaDomainCommand_StartCall value, $Res Function(AntennaDomainCommand_StartCall) _then) = _$AntennaDomainCommand_StartCallCopyWithImpl;
@useResult
$Res call({
 String peerId, String address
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
@pragma('vm:prefer-inline') $Res call({Object? peerId = null,Object? address = null,}) {
  return _then(AntennaDomainCommand_StartCall(
peerId: null == peerId ? _self.peerId : peerId // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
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


class AntennaDomainCommand_FetchDiscoveredPeers extends AntennaDomainCommand {
  const AntennaDomainCommand_FetchDiscoveredPeers(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AntennaDomainCommand_FetchDiscoveredPeers);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AntennaDomainCommand.fetchDiscoveredPeers()';
}


}




// dart format on
