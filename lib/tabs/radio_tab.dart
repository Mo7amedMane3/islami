import 'package:flutter/material.dart';
import 'package:islami/Api/api_manger.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/tabs/radio_item_widget.dart';

import '../models/RadioRecitersmodel.dart';
import '../models/radioresponsemodel.dart';




class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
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
                    // ✅ Radio Tab
                    FutureBuilder<RadioResponseModel>(
                      future: ApiManager.getRadioData(),
                      builder: (context, snapshot) {
                        // Loading State
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          );
                        }

                        // Error State
                        else if (snapshot.hasError) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 60,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Error: ${snapshot.error}',
                                  style: const TextStyle(color: Colors.white),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: () {
                                    // Rebuild to retry
                                    (context as Element).markNeedsBuild();
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          );
                        }

                        // Success State
                        else if (snapshot.hasData && snapshot.data!.radios != null) {
                          RadioResponseModel data = snapshot.data!;

                          if (data.radios!.isEmpty) {
                            return const Center(
                              child: Text(
                                'No radios available',
                                style: TextStyle(color: Colors.white),
                              ),
                            );
                          }

                          return ListView.builder(
                            itemCount: data.radios!.length,
                            padding: const EdgeInsets.all(16),
                            itemBuilder: (context, index) {
                              return RadioItemWidget(
                                name: data.radios![index].name ?? "Unknown",
                                url: data.radios![index].url ?? "",
                              );
                            },
                          );
                        }

                        // No Data
                        else {
                          return const Center(
                            child: Text(
                              'No data available',
                              style: TextStyle(color: Colors.white),
                            ),
                          );
                        }
                      },
                    ),

                    // ✅ Reciters Tab
                    FutureBuilder<RadioRecitersModel>(
                      future: ApiManager.getRadioReciters(),
                      builder: (context, snapshot) {
                        // Loading State
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          );
                        }

                        // Error State
                        else if (snapshot.hasError) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 60,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Error: ${snapshot.error}',
                                  style: const TextStyle(color: Colors.white),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton(
                                  onPressed: () {
                                    (context as Element).markNeedsBuild();
                                  },
                                  child: const Text('Retry'),
                                ),
                              ],
                            ),
                          );
                        }

                        // Success State
                        else if (snapshot.hasData && snapshot.data!.reciters != null) {
                          RadioRecitersModel data = snapshot.data!;

                          if (data.reciters!.isEmpty) {
                            return const Center(
                              child: Text(
                                'No reciters available',
                                style: TextStyle(color: Colors.white),
                              ),
                            );
                          }

                          return ListView.builder(
                            itemCount: data.reciters!.length,
                            padding: const EdgeInsets.all(16),
                            itemBuilder: (context, index) {
                              final reciter = data.reciters![index];

                              // Check if moshaf exists
                              String url = "";
                              if (reciter.moshaf != null &&
                                  reciter.moshaf!.isNotEmpty &&
                                  reciter.moshaf![0].server != null) {
                                url = "${reciter.moshaf![0].server}112.mp3";
                              }

                              return RadioItemWidget(
                                name: reciter.name ?? "Unknown",
                                url: url,
                              );
                            },
                          );
                        }

                        // No Data
                        else {
                          return const Center(
                            child: Text(
                              'No data available',
                              style: TextStyle(color: Colors.white),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}