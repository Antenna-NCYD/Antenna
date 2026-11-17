import '../../data/rust/api/antenna_domain_event.dart';

typedef CallAcceptedEvent = AntennaDomainEvent_CallAccepted;
typedef CallEndedEvent = AntennaDomainEvent_CallEnded;
typedef CallingPeerEvent = AntennaDomainEvent_CallingPeer;
typedef GroupJoinedEvent = AntennaDomainEvent_GroupJoined;
typedef GroupMessageReceivedEvent = AntennaDomainEvent_GroupMessageReceived;
typedef OutboundFailureEvent = AntennaDomainEvent_OutboundFailure;
typedef PeerConnectionStatusChangedEvent =
    AntennaDomainEvent_PeerConnectionStatusChanged;
typedef PeerDiscoveredEvent = AntennaDomainEvent_PeerDiscovered;
typedef PeerExpiredEvent = AntennaDomainEvent_PeerExpired;
typedef PeerIsRingingEvent = AntennaDomainEvent_PeerIsRinging;
typedef PrivateMessageAcknowledgedEvent =
    AntennaDomainEvent_PrivateMessageAcknowledged;
typedef PrivateMessageFailedEvent = AntennaDomainEvent_PrivateMessageFailed;
typedef PrivateMessageReceivedEvent = AntennaDomainEvent_PrivateMessageReceived;
typedef ProfileAcquiredEvent = AntennaDomainEvent_ProfileAcquired;
typedef ReceivedCallOfferEvent = AntennaDomainEvent_ReceivedCallOffer;
typedef ReceivedIceCandidateEvent = AntennaDomainEvent_ReceivedIceCandidate;
typedef TextEvent = AntennaDomainEvent_Text;
