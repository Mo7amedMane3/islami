import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles.dart';

import '../core/app_colors.dart';

class RadioItemWidget extends StatefulWidget {
   RadioItemWidget({super.key});

  @override
  State<RadioItemWidget> createState() => _RadioItemWidgetState();
}

class _RadioItemWidgetState extends State<RadioItemWidget> {
 bool isPlay=false;
 bool isFavourite=false;
 bool isMute=false;

  @override
  Widget build(BuildContext context) {
    var size=MediaQuery.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: size.size.height*0.02),
      width: size.size.width,
      height: size.size.height*0.15,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
        image:DecorationImage(image:AssetImage(isPlay?"assets/images/radiosound.png":
        "assets/images/radiomosque.png"),fit: BoxFit.fill)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("Radio Ibrahim Al-Akdar",style: AppStyles.bodystyle.copyWith(color: AppColors.black)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: (){
                isFavourite=!isFavourite;
                setState(() {});
              }, icon: Icon(isFavourite?Icons.favorite_border:Icons.favorite,color: Colors.black,size: 35,)),
              IconButton(onPressed: (){
                isPlay=!isPlay;
                setState(() {});
              }, icon: Icon(Icons.play_arrow,color: Colors.black,size: 35,)),
              IconButton(onPressed: (){
                     isMute=!isMute;
                     setState(() {});
              },
                  icon: Icon(isMute?Icons.volume_off:Icons.volume_up,color: Colors.black,size: 35,)),

            ],
          )
        ],
      ),
    );

  }
}
