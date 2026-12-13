import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../models/ispit_model.dart';
import '../functions/formatDateAndTime.dart';
import '../functions/getRemainingTime.dart';

class DetailData extends StatelessWidget{
  final Ispit ispit;

  const DetailData({super.key, required this.ispit});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 550,
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Information", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),
          const SizedBox(height: 16),
          _infoRow('Име на предметот:', ispit.ime),
          _infoRow('Датум и време на полагање:', formatDate(ispit.dateTime)),
          Text("Простории за полагање:", style: const TextStyle(color: Colors.grey, fontSize: 18)),
          ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: ispit.prostorii.length,
                itemBuilder: (context, index) {
                  return Text("- "+ispit.prostorii[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18));
                },
              ),
          _infoRow('Преостанато време до полагање:', getRemainingTime(ispit.dateTime)),
        ],
      ),
    );
  }
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 18)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        ],
      ),
    );
  }


}