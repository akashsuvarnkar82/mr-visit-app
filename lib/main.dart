import 'package:flutter/material.dart';
import 'data.dart';
import 'doctor_list_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MR Visit App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
      home: const DoctorListPage(),
    );
  }
}
