import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/styles.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Stack(
      children: [
        /// 🔥 Background
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/more_bg.png"),
              fit: BoxFit.cover,
              opacity: .2
            ),
          ),
        ),


        SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 160),

              /// 🟡 Pray Time Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 15),
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFFD6B37A),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    /// 🔝 Header
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: const [
                          Text(
                            "16 Jul,\n2024",
                            style: TextStyle(color: Colors.white,fontSize: 20),
                          ),

                          Column(
                            children: [
                              Text(
                                "Pray Time",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,fontSize: 20),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Tuesday",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,fontSize: 20),
                              ),
                            ],
                          ),

                          Text(
                            "09 Muh,\n1446",
                            style: TextStyle(color: Colors.white,fontSize: 20),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// 🔴 Prayer Times
                    SizedBox(
                      height: 100,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding:
                        const EdgeInsets.symmetric(horizontal: 5),
                        children: [
                          prayerItem("Fajr", "04:00"),
                          prayerItem("Dhuhr", "01:01"),
                          prayerItem("ASR", "04:38", active: true),
                          prayerItem("Maghrib", "07:57"),
                          prayerItem("Isha", "09:00"),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    /// ⏳ Footer
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 100),
                          child: Text(
                            "Next Pray - 02:32",
                            style: TextStyle(

                              fontWeight: FontWeight.bold,fontSize: 16
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Padding(
                          padding: EdgeInsets.only(left: 50),
                          child: Icon(Icons.volume_off,),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// 🔥 Azkar Title
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Azkar",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),



              /// 🔥 Azkar Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    azkarItem(
                      "assets/images/carousel.png",
                      "Evening Azkar",
                    ),
                    const SizedBox(width: 10),
                    azkarItem(
                      "assets/images/morningazkar.png",
                      "Morning Azkar",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 🔴 Prayer Item (تم تحسين الشكل)
  Widget prayerItem(String title, String time,
      {bool active = false}) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xff202020),Color(0xffB19768)])),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(color: Color(0xFFFFFFFF)),
          ),
          const SizedBox(height: 6),
          Text(
            time,
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "PM",
            style: TextStyle(color: Color(0xFFFFFFFF)),
          ),
        ],
      ),
    );
  }

  /// 🟡 Azkar Item (تم تحسين الشكل)
  Widget azkarItem(String image, String title) {
    return Expanded(
      child: Container(
        height: 280,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Image.asset(image),
              ),
            ),
          ],
        ),
      ),
    );
  }
}