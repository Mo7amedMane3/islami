import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/tabs/radio_item_widget.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});
  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context);
    return DefaultTabController(
      length: 2, // عدد الـ Tabs
      child: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/radio_bg.png"),
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
          ),

          Column(
            children: [
              const SizedBox(height: 220),
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: const Color(0xFFE2BE7F),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.white,
                  labelStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  unselectedLabelStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  tabs: const [
                    Tab(text: 'Radio'),
                    Tab(text: 'Reciters'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    ListView.builder(itemBuilder: (context,index)=>RadioItemWidget(),itemCount: 10,),
                    ListView.builder(itemBuilder: (context,index)=>RadioItemWidget(),itemCount: 10,),
                 ]
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}