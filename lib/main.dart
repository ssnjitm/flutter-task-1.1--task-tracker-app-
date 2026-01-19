import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_one/provider/task_provider.dart';
import 'package:task_one/screens/home/home.dart';



// void main() => runApp(MaterialApp(home: InternshipTest()));
void main()=>
   runApp(
    MyApp()
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  ChangeNotifierProvider(
      create:(context)=>TaskProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Task Manager Pro",
        
        //routes
        initialRoute: '/',
        routes:{
          "/":(context)=>HomeScreen(),
         
        },
      
        //for theme
        theme: ThemeData(
          primaryColor: Color(0xFF5B6AFF),
          scaffoldBackgroundColor: Colors.white,
        ),
      ),
    ) ;
  }
}
