import '../../data/rust/api/antenna_domain_event.dart';

typedef CallAcceptedEvent = AntennaDomainEvent_CallAccepted;
typedef CallEndedEvent = AntennaDomainEvent_CallEnded;
typedef CallingPeerEvent = AntennaDomainEvent_CallingPeer;
typedef DirectMessageAcknowledgedEvent =
    AntennaDomainEvent_DirectMessageAcknowledged;
typedef DirectMessageReceivedEvent = AntennaDomainEvent_DirectMessageReceived;
typedef GroupChatJoinedEvent = AntennaDomainEvent_GroupChatJoined;
typedef GroupChatMessageReceivedEvent =
    AntennaDomainEvent_GroupChatMessageReceived;
typedef OutboundFailureEvent = AntennaDomainEvent_OutboundFailure;
typedef PeerConnectionStatusChangedEvent =
    AntennaDomainEvent_PeerConnectionStatusChanged;
typedef PeerDiscoveredEvent = AntennaDomainEvent_PeerDiscovered;
typedef PeerExpiredEvent = AntennaDomainEvent_PeerExpired;
typedef PeerIsRingingEvent = AntennaDomainEvent_PeerIsRinging;
typedef ProfileAcquiredEvent = AntennaDomainEvent_ProfileAcquired;
typedef ReceivedCallOfferEvent = AntennaDomainEvent_ReceivedCallOffer;
typedef ReceivedIceCandidateEvent = AntennaDomainEvent_ReceivedIceCandidate;
typedef TextEvent = AntennaDomainEvent_Text;
