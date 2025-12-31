import 'package:flutter/material.dart';
import 'package:islami/screens/home/home.dart';
import 'package:islami/widgets/intro_screen.dart';

import '../screens/home/sura_details/sura_details.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
          initialRoute: IntroScreen.routeName,
      routes: {HomeScreen.routeName:(context)=>HomeScreen(),
        IntroScreen.routeName:(context)=>IntroScreen(),
        SuraDetails.routeName:(context)=>SuraDetails(),
      },

    );
  }
}
