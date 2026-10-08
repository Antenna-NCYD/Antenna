import '../../data/rust/api/antenna_domain_event.dart';

typedef CallAcceptedEvent = AntennaDomainEvent_CallAccepted;
typedef CallCanceledEvent = AntennaDomainEvent_CallCanceled;
typedef CallEndedEvent = AntennaDomainEvent_CallEnded;
typedef CallRefusedEvent = AntennaDomainEvent_CallRefused;
typedef CallingPeerEvent = AntennaDomainEvent_CallingPeer;
typedef GroupChatJoinedEvent = AntennaDomainEvent_GroupChatJoined;
typedef GroupChatMessageReceivedEvent =
    AntennaDomainEvent_GroupChatMessageReceived;
typedef GroupChatMessageSentEvent = AntennaDomainEvent_GroupChatMessageSent;
typedef OutboundFailureEvent = AntennaDomainEvent_OutboundFailure;
typedef PeerDiscoveredEvent = AntennaDomainEvent_PeerDiscovered;
typedef PeerExpiredEvent = AntennaDomainEvent_PeerExpired;
typedef PeerIdentifiedEvent = AntennaDomainEvent_PeerIdentified;
typedef PeerInfoAcquiredEvent = AntennaDomainEvent_PeerInfoAcquired;
typedef PeerIsRingingEvent = AntennaDomainEvent_PeerIsRinging;
typedef ReceivedCallOfferEvent = AntennaDomainEvent_ReceivedCallOffer;
typedef ReceivedIceCandidateEvent = AntennaDomainEvent_ReceivedIceCandidate;
typedef TextEvent = AntennaDomainEvent_Text;
