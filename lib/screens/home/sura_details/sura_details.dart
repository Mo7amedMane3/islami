import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/styles.dart';
import 'package:islami/models/sura_model.dart';

class SuraDetails extends StatefulWidget {
  static const String routeName= "SuraDetails";

   SuraDetails({super.key});

  @override
  State<SuraDetails> createState() => _SuraDetailsState();
}

class _SuraDetailsState extends State<SuraDetails> {
  List<String> verses =[];

  @override
  Widget build(BuildContext context) {
    var model=ModalRoute.of(context)!.settings.arguments as SuraModel;
    if (verses.isEmpty){
    localSuraFile(model.index);
    }
    return Scaffold(
      backgroundColor: Color(0xFF202020),
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppColors.primary,
        ),
        backgroundColor: Color(0xFF202020),
        title:
        Text(model.nameEn,style: AppStyles.bodystyle,),
        centerTitle: true,
      ),
      body: Stack(
        alignment: Alignment.topCenter,

        children: [
          Image.asset("assets/images/sura_details.png",fit: BoxFit.fill,),
          Column(
            children: [
              SizedBox(height: 30),
              Text(model.nameAr,style: AppStyles.bodystyle,),
              SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: verses.length,
                    itemBuilder: (context,index){

                  return Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      "${verses[index]} (${index+1})",
                      style: AppStyles.large,
                    textAlign: TextAlign.center,),
                  );

                }),
              ),
              SizedBox(height: 130,)



            ],
          )

        ],
      ),
    );
  }
  Future <void> localSuraFile(int index) async {
    String suraFile = await rootBundle.loadString(
        "assets/files/${index+1 }.txt",
    );
    List<String> lines = suraFile.split('\n');
        verses = lines;
    print(verses);
    setState(() {

    });
  }
}




