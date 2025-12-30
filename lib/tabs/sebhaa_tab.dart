import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SebhaaTab extends StatelessWidget {
  const SebhaaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(decoration:
    BoxDecoration(
      image: DecorationImage(image: AssetImage("assets/images/sebha_bg.png"),
          fit: BoxFit.cover,opacity: .2),
    ),
    );
  }
}
