import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/models/hadeth_model.dart';

import '../../core/app_colors.dart';
import '../../core/styles.dart';

class HadethDetails extends StatelessWidget {
  static const String routeName="hadethDetails";
  const HadethDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var model=ModalRoute.of(context)?.settings.arguments as HadethModel;
    return Scaffold(
      backgroundColor: Color(0xFF202020),
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: AppColors.primary,
        ),
        backgroundColor: Color(0xFF202020),
        title:
        Text(model.title,style: AppStyles.bodystyle,),
        centerTitle: true,
      ),
      body: Stack(
        alignment: Alignment.topCenter,

        children: [
          Image.asset("assets/images/sura_details.png",fit: BoxFit.fill,),
          Padding(
            padding: const EdgeInsets.all(50),
            child: Column(

              children: [

                SizedBox(height: 30),

                Expanded(
                  child: ListView.builder(
                      itemCount: model.content.length,
                      itemBuilder: (context,index){

                        return Directionality(
                          textDirection: TextDirection.rtl,
                          child: Text(
                            model.content[index],
                            style: AppStyles.large,
                            textAlign: TextAlign.center,),
                        );

                      }),
                ),
                SizedBox(height: 130)



              ],
            ),
          )

        ],
      ),
    );
  }
}

