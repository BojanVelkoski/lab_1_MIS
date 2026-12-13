import 'package:flutter/material.dart';

import '../models/ispit_model.dart';
import "../widgets/detail_data.dart";


class DetailsPage extends StatelessWidget{
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ispit = ModalRoute.of(context)!.settings.arguments as Ispit;

    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        title: Text(ispit.ime.toUpperCase()),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            DetailData(ispit: ispit),
          ],
        ),
      ),
    );
  }
}