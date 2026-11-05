import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/group_repository.dart';
import 'package:antenna/data/service/contacts_service.dart';
import 'package:antenna/data/service/webrtc_service.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/service/messages_service.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import '../data/repositories/discovery_repository.dart';
import '../data/repositories/example_repository.dart';
import '../data/repositories/meeting_repository.dart';
import '../data/repositories/peer_identity_repository.dart';
import '../data/repositories/profile_repository.dart';
import '../data/service/database/app_database.dart';
import '../data/service/network_service.dart';
import '../data/rust/api/antenna_config.dart';
import '../data/rust/api/antenna_initiator.dart';
import 'environment.dart';

List<SingleChildWidget> providers({
  required AppConfig config,
  required AppDatabase database,
  required AntennaInitiator initiator,
  required AntennaConfig antennaConfig,
}) => [
  Provider.value(value: config),
  Provider.value(value: antennaConfig),
  Provider(
    create: (context) => database,
    dispose: (context, database) => database.close(),
  ),
  Provider(create: (context) => ContactsService()),
  Provider(
    create: (context) => ContactsRepository(context.read<ContactsService>()),
  ),
  Provider(create: (context) => ExampleRepository(context.read())),
  Provider(create: (context) => MessagesService()),
  Provider(create: (context) => NetworkService(initiator), lazy: false),
  Provider(create: (context) => WebRTCService(), lazy: false),
  Provider(
    create: (context) => PeerIdentityRepository(context.read()),
    dispose: (context, repository) => repository.dispose(),
    lazy: false,
  ),
  ListenableProvider(
    create: (context) => DiscoveryRepository(context.read()),
    dispose: (context, repository) => repository.dispose(),
    lazy: false,
  ),
  Provider(
    create: (context) => MeetingRepository(context.read(), context.read()),
    lazy: false,
  ),
  Provider(
    create: (context) =>
        ProfileRepository(context.read(), context.read(), context.read()),
  ),
  ChangeNotifierProvider<MessagesRepository>(
    create: (context) => MessagesRepository(
      context.read<MessagesService>(),
      context.read<NetworkService>(),
      context.read<ProfileRepository>(),
    ),
    lazy: false,
  ),
  ListenableProvider(
    create: (context) => GroupRepository(context.read(), context.read()),
    dispose: (context, repository) => repository.dispose(),
    lazy: false,
  ),
];
