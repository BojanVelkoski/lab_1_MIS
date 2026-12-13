import 'package:flutter/material.dart';
import '../models/ispit_model.dart';
import 'ispit_card.dart';

class IspitGrid extends StatefulWidget{
  final List<Ispit> ispit;

  const IspitGrid({super.key, required this.ispit});

  @override
  State<IspitGrid> createState() {
    return _IspitGridState();
  }
}

class _IspitGridState extends State<IspitGrid> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: widget.ispit.length,
        itemBuilder: (context, index){
          return IspitCard(ispit: widget.ispit[index]);
        }
    );
  }

}