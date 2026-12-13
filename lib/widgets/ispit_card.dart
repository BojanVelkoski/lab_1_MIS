import 'package:flutter/material.dart';
import '../models/ispit_model.dart';
import '../functions/formatDateAndTime.dart';

class IspitCard extends StatelessWidget{
  final Ispit ispit;

  const IspitCard({super.key, required this.ispit});


  @override
  Widget build(BuildContext context) {
    MaterialColor color;
    if(ispit.dateTime.isBefore(DateTime.now())){
      color = Colors.red;
    }else{
      color = Colors.lightGreen;
    }
    return GestureDetector(
        onTap: (){
          Navigator.pushNamed(
              context, "/details", arguments: ispit);
        },
        child: Card(
          shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.blue, width: 3),
              borderRadius: BorderRadius.circular(10),
          ),
          color: color,
          child: Padding(
            padding: EdgeInsetsGeometry.all(10),
            child: Column(
              children: [
                Text(
                    ispit.ime,
                    style: TextStyle(fontSize: 15),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_today, size: 20, color: Colors.white),
                    SizedBox(width: 8),
                    Text(formatDate(ispit.dateTime), style: TextStyle(fontSize: 20)),
                  ],
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.meeting_room, size: 20, color: Colors.white),
                        SizedBox(width: 8),
                        Text("Простории за полагање:"),
                      ],
                    ),
                    ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: ispit.prostorii.length,
                      itemBuilder: (context, index) {
                        return Text(ispit.prostorii[index], textAlign: TextAlign.center);
                      },
                    ),
                  ],
                ),

              ],
            ),
          ),
        )
    );
  }


}