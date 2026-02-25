import 'package:flutter/material.dart';
import 'package:ramadan_app_ui/pages/tasbihCounterPage.dart';

void main() {

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ramadan App',
      theme: ThemeData(


        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
        home: TasbihCounterPage(),

    );
  }
}

