import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles.dart';

class SuraItem extends StatelessWidget {
  String nameAr;
  String nameEn;
  int versesCount;
  int index;

   SuraItem({super.key,
    required this.nameAr,
     required this.nameEn,
     required this.versesCount,
     required this.index
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        alignment: Alignment.center,
        children: [
        Image.asset("assets/images/sura_number.png"),
        Text("$index",style: AppStyles.large.copyWith(color: Colors.white),)
      ],
    ),

      title:Text(nameEn,style:
      AppStyles.bodystyle.copyWith(color: Colors.white)
      ) ,
      subtitle:Text(
        "$versesCount Verses"
        ,style: AppStyles.large.copyWith(color: Colors.white,fontSize: 14),),
      trailing: Text(
          nameAr,
          style: AppStyles.titelestyle.copyWith(color: Colors.white)),
    );
  }
}
