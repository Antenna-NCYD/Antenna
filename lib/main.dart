import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'config/dependencies.dart';
import 'config/environment.dart';
import 'data/service/database/app_database.dart';
import 'data/rust/api/antenna_config.dart';
import 'data/rust/api/antenna_initiator.dart';
import 'data/rust/frb_generated.dart';
import 'ui/core/ui/app_start.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = AppConfig.current();
  final database = AppDatabase.defaults(config);
  await database.executor.ensureOpen(database);

  final appDataDir = await getApplicationSupportDirectory();

  await RustLib.init();
  final antennaConfig = AntennaConfig(appDataDir: appDataDir.path);
  final initiator = await AntennaInitiator.newInstance(config: antennaConfig);

  runApp(
    MultiProvider(
      providers: providers(
        config: config,
        database: database,
        initiator: initiator,
        antennaConfig: antennaConfig,
      ),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const AppStart(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
        ),
      ),
    );
  }
}

//
// import 'dart:async';
//
// import 'package:antenna/src/rust/api/antenna_initiator.dart';
// import 'package:flutter/material.dart';
// import 'package:antenna/src/rust/frb_generated.dart';
//
// Future<void> main() async {
//   await RustLib.init();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatefulWidget {
//   const MyApp({super.key});
//
//   @override
//   State<MyApp> createState() => _MyAppState();
// }
//
// class _MyAppState extends State<MyApp> {
//   final List<String> _logs = [];
//   AntennaInitiator? _signaling;
//
//   StreamSubscription<dynamic>? _listenSubscription;
//   final TextEditingController ipAddrDestController = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     WidgetsFlutterBinding.ensureInitialized();
//     //initBridge().whenComplete(() => _startP2P());
//     _startP2P();
//   }
//
//   @override
//   void dispose() {
//     _listenSubscription?.cancel();
//
//     ipAddrDestController.dispose();
//     super.dispose();
//   }
//
//   void _startP2P() async {
//     try {
//       _signaling ??= await AntennaInitiator.newInstance();
//
//       await _listenSubscription?.cancel();
//       _listenSubscription = _signaling!.initialize().listen((event) {
//         if (mounted) {
//           setState(() {
//             _logs.add(event.toString());
//           });
//         }
//       },
//         onError: (e) {
//           if (mounted) {
//             setState(() {
//               _logs.add("Error: $e");
//             });
//           }
//         },
//       );
//     } catch (e) {
//       if (mounted) {
//         setState(() {
//           _logs.add("Error: $e");
//         });
//       }
//     }
//   }
//
//   void dialPeer() {
//     String multiaddr = ipAddrDestController.value.text;
//     String peerId = multiaddr.split('/').last;
//     _signaling?.dial(addr: multiaddr, peerId: peerId);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//           appBar: AppBar(title: const Text('Antenna P2P Discovery Demo')),
//           body: Center(
//               child: Container(
//                 padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Expanded(
//                       child: ListView.builder(
//                           itemCount: _logs.length,
//                           itemBuilder: (context, index) {
//                             return ListTile(
//                               title: SelectableText(_logs[index]),
//                             );
//                           }
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         const Text('Ton IP adresse :')
//                       ],
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Expanded(
//                             child: TextFormField(
//                               controller: ipAddrDestController,
//                               decoration: const InputDecoration(
//                                   border: OutlineInputBorder(),
//                                   labelText: 'IP addr destinataire',
//                                   constraints: BoxConstraints()
//                               ),
//                             )
//                         ),
//                         const SizedBox(width: 10),
//                         TextButton(
//                           onPressed: () => dialPeer(),
//                           child: const Text('Signaler'),
//                         )
//                       ],
//                     )
//                   ],
//                 ),
//               )
//           )
//       ),
//     );
//   }
// }
