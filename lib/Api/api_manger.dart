import 'dart:convert';
import 'package:intl/intl.dart';
import '../models/PrayerResponsemodel.dart';
import 'package:http/http.dart' as http;
import '../models/RadioRecitersmodel.dart';
import '../models/radioresponsemodel.dart'; // ✅ الموديل الجديد

class ApiManager {
  static const String baseUrlQuran = "https://mp3quran.net/api/v3";
  static const String baseUrlPrayer = "https://api.aladhan.com/v1";

  static Future<PrayerResponseModel> getPrayerTimes() async {
    try {
      String date = DateFormat("dd-MM-yyyy").format(DateTime.now());
      Uri url = Uri.parse(
          "$baseUrlPrayer/timingsByCity/$date?city=cairo&country=egypt"
      );

      var response = await http.get(url);

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return PrayerResponseModel.fromJson(json);
      } else {
        throw Exception("Failed to load prayer times: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error getting prayer times: $e");
    }
  }

  static Future<RadioRecitersModel> getRadioReciters() async {
    try {
      Uri uri = Uri.parse("$baseUrlQuran/reciters?language=ar");
      var response = await http.get(uri);

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return RadioRecitersModel.fromJson(json);
      } else {
        throw Exception("Failed to load reciters: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error getting reciters: $e");
    }
  }

  static Future<RadioResponseModel> getRadioData() async {
    try {
      Uri uri = Uri.parse("$baseUrlQuran/radios?language=ar");
      var response = await http.get(uri);

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return RadioResponseModel.fromJson(json);
      } else {
        throw Exception("Failed to load radios: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error getting radios: $e");
    }
  }
}