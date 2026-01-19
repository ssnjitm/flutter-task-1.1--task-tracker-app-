import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CurrentDateWidget extends StatefulWidget {
  const CurrentDateWidget({super.key});

  @override
  State<CurrentDateWidget> createState() => _CurrentDateWidgetState();
}

class _CurrentDateWidgetState extends State<CurrentDateWidget> {
  
  //class to extract curr date
    DateTime _currentDate =DateTime.now();
    
    @override
    void initState(){
      super.initState();
      Future.delayed(Duration(seconds: 1),(){
        if(mounted){
          setState((){
            _currentDate=DateTime.now();
          });
        }
      });
    }
 
  
  
  @override
  Widget build(BuildContext context) {
  
  String formattedDate = DateFormat('MMMM d, yyyy').format(_currentDate);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          formattedDate,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Color(0xFF4F43F8)),
        ),
      ],
    );
  }
}