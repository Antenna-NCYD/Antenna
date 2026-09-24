import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../data/service/messages_service.dart';
import 'package:antenna/data/repositories/messages_repository.dart';
import '../data/repositories/example_repository.dart';
import '../data/service/database/app_database.dart';
import 'environment.dart';

List<SingleChildWidget> providers({
  required AppConfig config,
  required AppDatabase database,
}) => [
  Provider.value(value: config),
  Provider(
    create: (context) => database,
    dispose: (context, database) => database.close(),
  ),
  Provider(create: (context) => ExampleRepository(context.read())),
  Provider(create: (context) => MessagesService()),
  Provider(create: (context) => MessagesRepository(context.read())),
];
