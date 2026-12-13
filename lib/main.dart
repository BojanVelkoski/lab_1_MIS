import 'package:lab_1/screens/home.dart';
import 'package:flutter/material.dart';
import 'widgets/ispit_card.dart';
import 'models/ispit_model.dart';
import 'screens/details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити - 216005',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red)),
      initialRoute: '/',
      routes: {
        "/": (context) => const MyHomePage(title: "Распоред за испити - 216005"),
        "/details": (context) => const DetailsPage()
      },
    );
  }
}
