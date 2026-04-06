import 'package:shared_preferences/shared_preferences.dart';

class CacheHlper{
  static late final SharedPreferences prefs ;
  static Future<void> init() async {
    prefs= await SharedPreferences.getInstance();
  }
  static Future<bool>saveBool(String key,flag){
    return prefs.setBool(key, flag);
  }
  static bool? getBool(String key){
    return prefs.getBool(key);
  }
 static Future <bool> saveSuraslist(int index){
    List <String> SurasList=getSurasList()??[];
    SurasList.remove("$index");
    SurasList.add(index.toString());
    return prefs.setStringList("SurasList", SurasList);
  }

static List<String>?getSurasList(){
    return prefs.getStringList("SurasList")?.toSet().toList()??[];
 }



}