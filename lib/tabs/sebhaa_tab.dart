import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SebhaaTab extends StatelessWidget {
  const SebhaaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/sebha_bg.png"),
          fit: BoxFit.cover,
          opacity: .2,
        ),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: 600,
            child: Text(
              "سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى",
              style: TextStyle(
                fontSize: 40,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            child: Image.asset(
              "assets/images/sebha.png",
              width: 550,
            ),
          ),
        ],
      ),
    );
  }
}
