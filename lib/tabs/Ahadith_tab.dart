import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/styles.dart';
import 'package:islami/models/hadeth_model.dart';
import 'package:islami/screens/hadeth_detailes/hadeth_details.dart';

class AhadithTab extends StatefulWidget {
  const AhadithTab({super.key});

  @override
  State<AhadithTab> createState() => _AhadithTabState();
}

class _AhadithTabState extends State<AhadithTab> {
 List<HadethModel>allAhadeth=[];
 @override
  void initState() {
    super.initState();
    loadHadethFile();
  }

  @override
  Widget build(BuildContext context) {
    return Container(decoration:
    BoxDecoration(
      image: DecorationImage(image: AssetImage("assets/images/hadith_bg.png"),
          fit: BoxFit.cover,opacity: .2),
    ),
      child: CarouselSlider(
        options: CarouselOptions(height: double.infinity,autoPlay: true),
        items: allAhadeth.map((model) {
          return Builder(
            builder: (BuildContext context) {
              return Padding(
                padding: const EdgeInsets.only(top: 250,bottom: 30),
                child: Stack(
                  alignment: Alignment.center,
                 children: [
                    Image.asset("assets/images/hadeth_bg.png"),
                    Column(

                      children: [
                        SizedBox(height: 50),
                        Text(model.title,style:TextStyle
                          (fontSize: 24,color: AppColors.black
                        ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            itemCount: model.content.length,
                            itemBuilder: (context,index)=>InkWell(
                              onTap: (){
                                Navigator.pushNamed(context, HadethDetails.routeName,
                                arguments: model);
                              },
                              child: Padding(
                              padding: const EdgeInsets.all(30),
                              child: Text(
                                maxLines: 6,
                                textAlign: TextAlign.center,
                                  model.content[index]

                                ,style: TextStyle(
                                  fontSize: 18,color: AppColors.black),
                              ),
                                                        ),
                            ),
                          ),
                        )

                      ],
                    )
                  ],
                ),
              );
            },
          );
        }).toList(),
      ),

    );


  }

  loadHadethFile()async{
    String HadethFile=await  rootBundle.loadString("assets/files/ahadeth.txt");
    List<String>ahadeth=HadethFile.split("#");
    for(int i =0; i<ahadeth.length;i++)
    {String hadethone = ahadeth[i];
    List<String>lines=hadethone.trim().split("\n");
    String title =lines[0];
    lines.removeAt(0);
    List<String>content=lines;
    HadethModel model= HadethModel(title, content);
    print(title);
    allAhadeth.add(model);

    }
setState(() {

});
  }
}

