import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CounterDownTimer extends StatefulWidget{
  Duration timeRemaining;
  final void Function()getPrayingData;
  final void Function()playAdhan;
  final void Function()stopAdhan;
  CounterDownTimer({
    required this.timeRemaining,
    required this.getPrayingData,
    required this.playAdhan,
    required this.stopAdhan,
  });

  @override
  State<CounterDownTimer> createState() => _CounterDownTimerState();
}

class _CounterDownTimerState extends State<CounterDownTimer> {
  late Timer timer;
  bool isMuted=false;
  @override
  void initState() {
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (widget.timeRemaining.inSeconds > 0) {
          widget.timeRemaining -= Duration(seconds: 1);
        } else {
          timer.cancel();
          widget.getPrayingData();
          widget.playAdhan();
        }
      });
    },
    );
    super.initState();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }
  String _formatDuration(Duration duration) {
    String hours = duration.inHours.toString().padLeft(2, '0');
    String minutes = (duration.inMinutes % 60).toString().padLeft(2, '0');
    String seconds = (duration.inSeconds % 60).toString().padLeft(2, '0');

    return '$hours:$minutes:$seconds';

  }
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Spacer(flex: 2),
       const Text(
          "Next Pray - 02:32",
          style: TextStyle(
              fontWeight: FontWeight.bold,fontSize: 16
          ),
        ),
        AutoSizeText(
          _formatDuration(widget.timeRemaining),
          style: const TextStyle(
              fontWeight: FontWeight.bold,fontSize: 16
          ),
        ),
        Spacer(),
        IconButton(onPressed: (){
          setState(() {
            isMuted=!isMuted;
            if(isMuted){
              widget.stopAdhan();
            }
          });
        },
            icon: Icon(
                isMuted?CupertinoIcons.volume_off:Icons.volume_up,
              size: 25,
            )),
        const Spacer(),
      ],
    );
  }}

