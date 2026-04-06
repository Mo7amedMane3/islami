import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles.dart';

class SebhaaTab extends StatefulWidget {
   SebhaaTab({super.key});
  List<String>zekrList=[
    "سبحان الله",
    "الحمدلله",
    "الله اكبر",
    "لااله الاالله",
    "استغفرالله",
  ];
  int index=0;
  int counter=0;
  int angle=0;

  @override
  State<SebhaaTab> createState() => _SebhaaTabState();
}

class _SebhaaTabState extends State<SebhaaTab> {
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
          SizedBox(height: 10),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 155),
                    child: Image.asset("assets/images/sebhahead.png"),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 30),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(widget.zekrList[widget.index],style: AppStyles.boldWhite),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 570),
            child: Column(
              children: [
                Text(("${widget.counter}"),style: AppStyles.boldWhite,)
              ],
            ),
          ),
          Stack(),

          Positioned(
            bottom: 0,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  widget.counter++;
                  widget.angle++;

                  if (widget.counter ==33) {
                    widget.index++;
                    widget.counter=0;
                  }

                  if (widget.index == widget.zekrList.length) {
                    widget.index = 0;
                  }
                }

                );
              },
              child: Transform.rotate(
               angle: widget.angle/2,
                child: Image.asset(
                  "assets/images/sebhabody1.png",
                  width: 550,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
