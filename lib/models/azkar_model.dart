import 'dart:convert';

import 'package:flutter/services.dart';

class AzkarModel {
  List<Zekr>? morning;
  List<Zekr>? evening;

  AzkarModel({this.morning, this.evening});

  AzkarModel.fromJson(Map<String, dynamic> json) {
    if (json['morning'] != null) {
      morning = [];
      json['morning'].forEach((v) {
        morning!.add(Zekr.fromJson(v));
      });
    }

    if (json['evening'] != null) {
      evening = [];
      json['evening'].forEach((v) {
        evening!.add(Zekr.fromJson(v));
      });
    }
  }
}

class Zekr {
  String? text;
  int? count;

  Zekr({this.text, this.count});

  Zekr.fromJson(Map<String, dynamic> json) {
    text = json['text'];
    count = json['count'];
  }
  Future<AzkarModel> loadAzkar() async {
    String data = await rootBundle.loadString('assets/files/azkar.json');
    final jsonResult = json.decode(data);
    return AzkarModel.fromJson(jsonResult);
  }
}