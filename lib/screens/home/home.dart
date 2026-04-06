import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/tabs/sebhaa_tab.dart';
import 'package:islami/tabs/sebhaa_tab.dart';
import 'package:islami/tabs/quran_tab.dart';
import 'package:islami/tabs/radio_tab.dart';
import 'package:islami/tabs/sebhaa_tab.dart';
import 'package:islami/tabs/Ahadith_tab.dart';
import 'package:islami/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName="Home";
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectedIndex=0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xFF202020),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (value){
          selectedIndex=value;
          setState(() {

          });
        },
        backgroundColor: AppColors.primary,
        showSelectedLabels: true,
            showUnselectedLabels: false,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.black,
         type:BottomNavigationBarType.shifting ,


            items:[
              BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                icon:getImageIcon("quran0", 0),
              label: 'Quran',

              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                  icon:getImageIcon("hadeth1", 1),
                label:'Ahadeth'
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                  icon:getImageIcon("sebha2", 2),
                label:'Sebha'
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                  icon:getImageIcon("radio3", 3),
                label:'Radio'
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.primary,
                  icon:getImageIcon("time4", 4),

                  label:'Time'
              ),

    ],
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          taps[selectedIndex
          ],

        SafeArea(child: Image.asset("assets/images/islami_top.png",height: 150,)),
      ],
      ),
    );

  }
  List<Widget>taps=[
    QuranTab(),
    AhadithTab(),
    SebhaaTab(),
    RadioTab(),
    TimeTab(),
  ];
  Widget getImageIcon(String imageName,int index){
    return selectedIndex==index? Container(
      margin: EdgeInsets.only(top:5),
      padding: EdgeInsets.symmetric(vertical: 4,horizontal: 19),
      decoration: BoxDecoration(
          color: Color.fromARGB(30, 30, 36, 6),
          borderRadius: BorderRadius.circular(66)
      ),
      child: ImageIcon(AssetImage('assets/images/$imageName.png'),),
    ):ImageIcon(AssetImage('assets/images/$imageName.png'),
    );
  }
}
