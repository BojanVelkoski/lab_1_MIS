import 'package:flutter/material.dart';
import '../models/ispit_model.dart';
import '../widgets/ispit_grid.dart';

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() {
    return _MyHomePageState();
  }
}

class _MyHomePageState extends State<MyHomePage>{
  final List<Ispit> ispiti = [
    Ispit(id: 1, ime: "Вовед во компјутерските науки", dateTime: DateTime(2027, 1, 11, 9, 0), prostorii: ["Амф МФ", "Амф ТМФ", "112 МФ", "203 ТМФ", "223"]),
    Ispit(id: 2, ime: "Дискретни структури 1", dateTime: DateTime(2027, 1, 11, 13, 0), prostorii: ["Б 2.1", "Б 2.2", "Б 3.1"]),
    Ispit(id: 3, ime: "Калкулус 1", dateTime: DateTime(2027, 1, 12, 9, 0), prostorii: ["Амф МФ", "Амф ТМФ", "112 МФ", "203 ТМФ"]),
    Ispit(id: 4, ime: "Структурно програмирање", dateTime: DateTime(2027, 1, 12, 12, 30), prostorii: ["ЛАБ 117", "ЛАБ 138", "ЛАБ 3"]),
    Ispit(id: 5, ime: "Архитектура и организација на компјутери", dateTime: DateTime(2027, 1, 13, 10, 0), prostorii: ["112 МФ", "203 ТМФ"]),
    Ispit(id: 6, ime: "Дискретни структури 2", dateTime: DateTime(2027, 1, 14, 9, 0), prostorii: ["Б 3.1", "Б 3.2", "Б1", "Б 2.1"]),
    Ispit(id: 7, ime: "Калкулус 2", dateTime: DateTime(2027, 1, 14, 14, 0), prostorii: ["Амф ТМФ"]),
    Ispit(id: 8, ime: "Објектно-ориентирано програмирање", dateTime: DateTime(2027, 1, 15, 11, 0), prostorii: ["ЛАБ 3", "ЛАБ 117", "ЛАБ 138"]),
    Ispit(id: 9, ime: "Алгоритми и податочни структури", dateTime: DateTime(2027, 1, 18, 9, 0), prostorii: ["Амф МФ", "223", "302 ТМФ", "315 ТМФ", "Амф ТМФ"]),
    Ispit(id: 10, ime: "Оперативни системи", dateTime: DateTime(2027, 1, 19, 10, 30), prostorii: ["302 ТМФ", "315 ТМФ", "223"]),
    Ispit(id: 11, ime: "Бази на податоци", dateTime: DateTime(2027, 1, 20, 13, 0), prostorii: ["Б1", "Б 2.1", "Б 2.2", "Б 3.1"]),
    Ispit(id: 12, ime: "Веб програмирање", dateTime: DateTime(2027, 1, 21, 9, 0), prostorii: ["ЛАБ 138"]),
    Ispit(id: 13, ime: "Компјутерски мрежи и безбедност", dateTime: DateTime(2027, 1, 22, 12, 0), prostorii: ["Амф ТМФ", "Б 3.2", "Б1"]),
    Ispit(id: 14, ime: "Вештачка интелигенција", dateTime: DateTime(2027, 1, 25, 10, 0), prostorii: ["112 МФ", "203 ТМФ", "223", "302 ТМФ"]),
    Ispit(id: 15, ime: "Софтверско инженерство", dateTime: DateTime(2027, 1, 26, 15, 0), prostorii: ["Амф МФ", "Б1"]),
    Ispit(id: 16, ime: "Линеарна алгебра и примени", dateTime: DateTime(2026, 9, 1, 9, 0), prostorii: ["Амф МФ", "223", "112 МФ", "203 ТМФ", "Амф ТМФ"]),
    Ispit(id: 17, ime: "Основи на роботиката", dateTime: DateTime(2026, 9, 2, 12, 0), prostorii: ["ЛАБ 3"]),
    Ispit(id: 18, ime: "Мултимедиски системи", dateTime: DateTime(2026, 9, 3, 10, 0), prostorii: ["302 ТМФ", "315 ТМФ", "223"]),
    Ispit(id: 19, ime: "Визуелно програмирање", dateTime: DateTime(2026, 9, 7, 13, 30), prostorii: ["ЛАБ 117", "ЛАБ 138", "ЛАБ 3", "Б 2.1"]),
    Ispit(id: 20, ime: "Напредно програмирање", dateTime: DateTime(2026, 9, 8, 9, 0), prostorii: ["Б 2.2", "Б 3.1"]),
  ];

  @override
  void initState() {
    super.initState();
    ispiti.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(12),
        child: IspitGrid(ispit: ispiti),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Вкупно испити", style: TextStyle(fontSize: 20)),
            const SizedBox(width: 16),
            Badge(
              label: Text("${ispiti.length}"),
              child: const Icon(Icons.event_note, size: 40),
            ),
          ],
        ),
      ),
    );
  }
}