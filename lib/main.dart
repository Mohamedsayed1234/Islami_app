import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islami_app/Homepage/HomeSreen.dart';

import 'AppThem.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:HomeScreen.routename ,
      routes: {HomeScreen.routename : (context)=> HomeScreen()},
      theme: AppThem.darkthem,
      darkTheme: AppThem.darkthem,

    );
  }
}