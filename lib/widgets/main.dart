import 'package:flutter/material.dart';
import 'package:islami/core/cache_helper.dart';
import 'package:islami/screens/home/home.dart';
import 'package:islami/widgets/intro_screen.dart';
import 'package:provider/provider.dart' show ChangeNotifierProvider;

import '../provider/radio_manger_provider.dart';
import '../screens/hadeth_detailes/hadeth_details.dart';
import '../screens/home/sura_details/sura_details.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHlper.init();
  runApp(ChangeNotifierProvider(create: (context)=>RadioMangerProvider(),child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
       bool?value= CacheHlper.getBool("IntroScreen");
    return MaterialApp(debugShowCheckedModeBanner: false,

          initialRoute: value == true  ?
          HomeScreen.routeName:IntroScreen.routeName,

      routes: {HomeScreen.routeName:(context)=>HomeScreen(),
        IntroScreen.routeName:(context)=>IntroScreen(),
        SuraDetails.routeName:(context)=>SuraDetails(),
        HadethDetails.routeName:(context)=>HadethDetails(),

      },

    );
  }
}
