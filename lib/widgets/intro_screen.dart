import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/cache_helper.dart';
import 'package:islami/core/styles.dart';
import 'package:islami/screens/home/home.dart';

class IntroScreen extends StatelessWidget {
  static const String routeName ='IntroScreen';
   IntroScreen({super.key});
 List<PageViewModel>listPageViewModel=[
   PageViewModel(

     titleWidget:Text("Welcome To Islmi App",
       style: AppStyles.titelestyle,
     ),
     body: "",
     image:  Image.asset("assets/images/intro1.png"),
     ),

   PageViewModel(
     titleWidget:Text("Welcome To Islmi ",

       style: AppStyles.titelestyle,
         textAlign: TextAlign.center
     ),
     bodyWidget: Text("We Are Very Excited To Have You In Our Community",
       style: AppStyles.bodystyle,
         textAlign: TextAlign.center),

     image:  Image.asset("assets/images/intro2.png"),
     ),

   PageViewModel(
     titleWidget:Text("Reading the Quran",
       style: AppStyles.titelestyle,
     ),
     bodyWidget: Text("Read, and your Lord is the Most Generous",
       style: AppStyles.bodystyle,
         textAlign: TextAlign.center),

     image:  Image.asset("assets/images/introquran3.png"),
     ),

   PageViewModel(
     titleWidget:Text("Bearish",
       style: AppStyles.titelestyle,
     ),
     bodyWidget: Text("Praise the name of your Lord, the Most High",style: AppStyles.bodystyle,
       textAlign: TextAlign.center),
     image:  Image.asset("assets/images/intro3.png"),
     ),

   PageViewModel(
     titleWidget:Text("Holy Quran Radio",
       style: AppStyles.titelestyle,
     ),
     bodyWidget: Text("You can listen to the Holy Quran Radio through the application for free and easily",
       style: AppStyles.bodystyle,
         textAlign: TextAlign.center),
     image:Image.asset("assets/images/intro4.png"),
     ),

 ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IntroductionScreen(
        pages: listPageViewModel,
        showNextButton: true,
        bodyPadding: EdgeInsets.only(top: 266),
        showSkipButton: true,
        onSkip:() async{
         await CacheHlper.saveBool("IntroScreen", true);

          Navigator.pushReplacementNamed(context, HomeScreen.routeName);
        },
        skip: Text('Skip',style:AppStyles.bodystyle),
        showBackButton: true,
        back: Text('Back',style:AppStyles.bodystyle),

        dotsDecorator: DotsDecorator(
          color:AppColors.grey,
          activeColor: AppColors.primary,
            activeSize: Size(22,7),
          activeShape: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color:Colors.transparent),
          ),

        ),
        globalHeader: Image.asset("assets/images/islami_top.png"),

        globalBackgroundColor: AppColors.black,
        next: Text('Next',style:AppStyles.bodystyle),

        done:  Text("Done",style:AppStyles.bodystyle),
        onDone: ()async {
       await   CacheHlper.saveBool("IntroScreen", true);
          Navigator.pushReplacementNamed(context, HomeScreen.routeName);
        },
      ),
    );


  }
}
