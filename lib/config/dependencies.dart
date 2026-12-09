import 'package:antenna/data/repositories/contacts_repository.dart';
import 'package:antenna/data/repositories/conversation_repository.dart';
import 'package:antenna/data/service/webrtc_service.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../data/service/message_dispatcher.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import '../data/repositories/discovery_repository.dart';
import '../data/repositories/meeting_repository.dart';
import '../data/repositories/profile_repository.dart';
import '../data/service/database/app_database.dart';
import '../data/service/network_service.dart';
import '../data/rust/api/antenna_config.dart';
import 'environment.dart';

List<SingleChildWidget> providers({
  required AppConfig config,
  required AppDatabase database,
  required AntennaConfig antennaConfig,
  required ProfileRepository profileRepository,
  required NetworkService networkService,
}) => [
  Provider.value(value: config),
  Provider.value(value: antennaConfig),
  Provider(
    create: (context) => database,
    dispose: (context, database) => database.close(),
  ),
  Provider(
    create: (context) => networkService,
    dispose: (context, service) => service.dispose(),
    lazy: false,
  ),
  Provider.value(value: profileRepository),

  Provider(
    create: (context) => ContactsRepository(context.read(), context.read()),
    dispose: (context, repository) => repository.dispose(),
    lazy: false,
  ),
  Provider(create: (context) => WebRTCService(), lazy: false),
  ListenableProvider(
    create: (context) => DiscoveryRepository(context.read()),
    dispose: (context, repository) => repository.dispose(),
    lazy: false,
  ),
  Provider(
    create: (context) => MeetingRepository(context.read(), context.read()),
    lazy: false,
  ),
  Provider<ConversationRepository>(
    create: (context) => ConversationRepository(
      context.read<AppDatabase>(),
      context.read<NetworkService>(),
      context.read<ProfileRepository>(),
      context.read<ContactsRepository>(),
    ),
    lazy: false,
  ),
  Provider(
    create: (context) => PrivateMessageSender(context.read<NetworkService>()),
  ),
  Provider(
    create: (context) => GroupMessageSender(context.read<NetworkService>()),
  ),
  Provider(
    create: (context) => MessageDispatcher(
      context.read<PrivateMessageSender>(),
      context.read<GroupMessageSender>(),
    ),
  ),
  Provider<MessagesRepository>(
    create: (context) => MessagesRepository(
      context.read<NetworkService>(),
      context.read<ProfileRepository>(),
      context.read<MessageDispatcher>(),
      context.read<AppDatabase>(),
    ),
    lazy: false,
  ),
];
