import 'package:flutter/material.dart';

class RadioTab extends StatelessWidget {
  const RadioTab({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> radioStations = [
      'Radio Ibrahim Al-Akdar',
      'Radio Al-Qaria Yassen',
      'Radio Ahmed Al-trabulsi',
      'Addokali Mohammad Alalim',
    ];

    return Stack(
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

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 70),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE2BE7F),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Radio',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 70),
                const Text(
                  'Reciters',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: radioStations.length,
                itemBuilder: (context, index) {
                  return RadioStationItem(
                    name: radioStations[index],
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class RadioStationItem extends StatelessWidget {
  final String name;

  const RadioStationItem({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    bool isPausedItem = name == 'Radio Al-Qaria Yassen';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE2BE7F),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            name,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black),
          ),
          const SizedBox(height: 15),

          if (isPausedItem)
            const Text(
              '|||ılılıılılılılılılılılılılılılılılılıılılıılılı|ılılı|ılılılı',
              style: TextStyle(
                  color: Color(0xFF202020),
                  fontSize: 24,
                  letterSpacing: -1.5),
            ),

          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: Icon(
                  isPausedItem ? Icons.pause : Icons.play_arrow,
                  size: 35,
                  color: const Color(0xFF202020),
                ),
                onPressed: () {},
              ),
              const SizedBox(width: 20),
              IconButton(
                icon: Icon(
                  isPausedItem ? Icons.volume_off : Icons.volume_up,
                  size: 35,
                  color: const Color(0xFF202020),
                ),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }
}

