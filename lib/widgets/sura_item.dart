import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles.dart';
import 'package:islami/models/sura_model.dart';

class SuraItem extends StatelessWidget {
 SuraModel model;

   SuraItem({
 super.key,
 required this.model,

  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        alignment: Alignment.center,
        children: [
        Image.asset("assets/images/sura_number.png"),
        Text("${model.index}",style: AppStyles.large.copyWith(color: Colors.white),)
      ],
    ),

      title:Text(model.nameEn,style:
      AppStyles.bodystyle.copyWith(color: Colors.white)
      ) ,
      subtitle:Text(
        "${model.verses }Verses"
        ,style: AppStyles.large.copyWith(color: Colors.white,fontSize: 14),),
      trailing: Text(
         model.nameAr,
          style: AppStyles.titelestyle.copyWith(color: Colors.white)),
    );
  }
}
