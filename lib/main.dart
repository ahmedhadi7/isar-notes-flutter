import 'package:flutter/material.dart';
import 'package:isarnote/models/isar_service.dart';
import 'package:isarnote/models/noterepo.dart';
import 'package:isarnote/pages/notes_page.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  //initial note isar database
  WidgetsFlutterBinding.ensureInitialized();
  await IsarService.init();
  runApp(
    ChangeNotifierProvider(
      create: (context) => NoteRepo(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotesPage(),
    );
  }
}
