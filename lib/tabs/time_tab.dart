import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/Api/api_manger.dart';
import 'package:just_audio/just_audio.dart';

import '../core/app_colors.dart';
import '../core/counter_timer.dart';
import '../core/date_utlis.dart' show DateFormatter, TimeConverter, PrayerTimes;
import '../core/styles.dart';
import '../models/PrayerResponsemodel.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  AudioPlayer audioPlayer = AudioPlayer();
  void playAdhan()  {
    audioPlayer.setUrl("https://cdn.aladhan.com/audio/adhans/a4.mp3");
    audioPlayer.play();
  }
  void stopAdhan() {
    audioPlayer.stop();
  }
  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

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
              FutureBuilder(future: ApiManager.getPrayerTimes(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator(
                        color: Colors.amber,));
                    }

                    else if (snapshot.hasError) {
                      return Column(
                        children: [
                          const Center(child: Text("something went wrong")),
                          ElevatedButton(onPressed: (){
                            setState(() {
                              ApiManager.getPrayerTimes();

                            });
                          },
                              child: const Text("try again"))
                        ],
                      );}
                    PrayerResponseModel data = snapshot.data!;
                   Map<String, dynamic>prayerTimes = PrayerTimes.SortPrayerTimes(data.data!.timings!.toJson());
                   Map<String, Duration>prayerTimes2=PrayerTimes.SortPrayerTimes2(prayerTimes);
                    return Container(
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
                              children:  [
                                Text(
                                  DateFormatter.fromGregorianDate(data.data!.date!.gregorian!),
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
                                      data.data!.date!.gregorian!.weekday!.en!,
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,fontSize: 20),
                                    ),
                                  ],
                                ),

                                Text(
                                  DateFormatter.fromHijriDate(data.data!.date!.hijri!),
                                  style: TextStyle(color: Colors.white,fontSize: 20),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// 🔴 Prayer Times
                          SizedBox(
                            height: 100,
                            child: ListView.builder(
                              itemCount: prayerTimes.length,
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              itemBuilder: (context, index) {
                                String prayerName = prayerTimes.keys.elementAt(index);
                                String prayerTime = prayerTimes.values.elementAt(index);

                                return prayerItem(
                                  prayerName,
                                  prayerTime,
                                  active: index == 2, // ✅ ASR is active (index 2)
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 15),

                          /// ⏳ Footer
                           Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CounterDownTimer(
                                timeRemaining: prayerTimes2[prayerTimes.keys.first]!,
                                getPrayingData: (){ApiManager.getPrayerTimes();
                                  },
                                playAdhan: playAdhan,
                                stopAdhan: stopAdhan,
                              ),
                              SizedBox(width: 20),
                              Icon(Icons.volume_off,),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),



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
            TimeConverter.to12Hour(time),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFFFFFFF),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          // const Text(
          //   "PM",
          //   style: TextStyle(color: Color(0xFFFFFFFF)),
          // ),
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