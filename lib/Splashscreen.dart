import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'main.dart';

class splashScreen extends StatefulWidget {
  @override
  State<splashScreen> createState() => _splashScreenState();
}

class _splashScreenState extends State<splashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>MyHomePage()));
    } );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF141e28),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SizedBox(
        height: 400,
        width: 400,
        child:Image.asset("assets/images/bmicalculator.png"),

      ),
      
      Text(
          "Getting Started...",
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            color: Color(0xFFebf3d0),
          ),
        ),
        ]
        ),
      ),
    );
  }
}


