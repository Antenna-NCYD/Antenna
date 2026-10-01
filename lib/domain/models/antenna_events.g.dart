import '../../data/rust/api/antenna_domain_event.dart';

typedef AllDiscoveredPeersEvent = AntennaDomainEvent_AllDiscoveredPeers;
typedef CallAcceptedEvent = AntennaDomainEvent_CallAccepted;
typedef CallCanceledEvent = AntennaDomainEvent_CallCanceled;
typedef CallEndedEvent = AntennaDomainEvent_CallEnded;
typedef CallRefusedEvent = AntennaDomainEvent_CallRefused;
typedef CallingPeerEvent = AntennaDomainEvent_CallingPeer;
typedef OutboundFailureEvent = AntennaDomainEvent_OutboundFailure;
typedef PeerDiscoveredEvent = AntennaDomainEvent_PeerDiscovered;
typedef PeerExpireMultiaddrEvent = AntennaDomainEvent_PeerExpireMultiaddr;
typedef PeerExpiredEvent = AntennaDomainEvent_PeerExpired;
typedef PeerIdentifiedEvent = AntennaDomainEvent_PeerIdentified;
typedef PeerInfoAcquiredEvent = AntennaDomainEvent_PeerInfoAcquired;
typedef PeerIsRingingEvent = AntennaDomainEvent_PeerIsRinging;
typedef ReceivedCallOfferEvent = AntennaDomainEvent_ReceivedCallOffer;
typedef TextEvent = AntennaDomainEvent_Text;
