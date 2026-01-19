import 'package:flutter/material.dart';
import 'package:task_one/widgets/current_date.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20)
        ),
        boxShadow: [
          BoxShadow(
            color:Colors.black12,
            blurRadius:10,
            offset: Offset(0, 2),
          )
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
             Text(
                'Hello Sanjeet !',
              style:TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              
            ),
          ),
          SizedBox(width: 50,),
                    CurrentDateWidget() 
            ],
          ),
          Column(
            children: [
                        Text(
            'Welcome to Task Manager Pro',
            style:TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              
            ),
          ),


            ],
          ),

         
        ],
      ),

    );
  }
}