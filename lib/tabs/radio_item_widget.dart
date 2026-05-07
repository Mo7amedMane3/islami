import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles.dart';
import 'package:provider/provider.dart';

import '../core/app_colors.dart';
import '../provider/radio_manger_provider.dart';

class RadioItemWidget extends StatefulWidget {
  String name;
  String url;
   RadioItemWidget({super.key,required this.name,required this.url});

  @override
  State<RadioItemWidget> createState() => _RadioItemWidgetState();
}

class _RadioItemWidgetState extends State<RadioItemWidget> {
 bool isMute=false;

  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context);
    return Consumer<RadioMangerProvider>(
      builder: (context,RadioMangerProvider provider,child){
        return Container(
          margin: EdgeInsets.only(bottom: size.size.height*0.02),
          width: size.size.width,
          height: size.size.height*0.15,
          decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
              image:DecorationImage(image:AssetImage(!provider.isPlaying?"assets/images/radiomosque.png":
              "assets/images/radiosound.png"),fit: BoxFit.fill)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(widget.name,
                  style: AppStyles.bodystyle.copyWith(color: AppColors.black)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  IconButton(onPressed: (){
                    provider.play(widget.url);
                  },
                      icon: (provider.currentPlayingUrl==widget.url&& provider.isPlaying)?const Icon(
                        Icons.pause,
                        color: Colors.black,
                        size: 35,
                      ):const Icon
                        (Icons.play_arrow,
                        color: Colors.black,size: 35,)),
                  IconButton(onPressed: (){
                    if(provider.currentPlayingUrl==widget.url){
                      provider.stop();
                    }

                  },
                      icon: Icon(Icons.stop,color: Colors.black,size: 35,)),
                  IconButton(onPressed: (){
                    isMute=!isMute;
                    provider.setVolume(isMute?2.0:0.0);
                    setState(() {});
                    },

                      icon: isMute?const Icon(Icons.volume_up,color: Colors.black,size: 35,
                      ):const Icon(Icons.volume_off,
                        color: Colors.black,size: 35,)),
                ],
              )
            ],
          ),
        );
      },
    );

  }
}
