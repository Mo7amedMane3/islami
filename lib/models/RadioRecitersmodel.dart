class RadioRecitersModel {
  RadioRecitersModel({
    this.reciters,
  });

  RadioRecitersModel.fromJson(dynamic json) {
    if (json['reciters'] != null) {
      reciters = [];
      json['reciters'].forEach((v) {
        reciters?.add(Reciters.fromJson(v));
      });
    }
  }

  List<Reciters>? reciters;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (reciters != null) {
      map['reciters'] = reciters?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Reciters {
  Reciters({
    this.id,
    this.name,
    this.letter,
    this.moshaf,
  });

  Reciters.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    letter = json['letter'];
    if (json['moshaf'] != null) {
      moshaf = [];
      json['moshaf'].forEach((v) {
        moshaf?.add(Moshaf.fromJson(v));
      });
    }
  }

  num? id;
  String? name;
  String? letter;
  List<Moshaf>? moshaf;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['letter'] = letter;
    if (moshaf != null) {
      map['moshaf'] = moshaf?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Moshaf {
  Moshaf({
    this.id,
    this.name,
    this.server,
    this.surahTotal,
    this.surahList,
    this.moshafType,
  });

  Moshaf.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    server = json['server'];
    surahTotal = json['surah_total'];
    surahList = json['surah_list'];
    moshafType = json['moshaf_type'];
  }

  num? id;
  String? name;
  String? server;
  num? surahTotal;
  String? surahList;
  num? moshafType;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['server'] = server;
    map['surah_total'] = surahTotal;
    map['surah_list'] = surahList;
    map['moshaf_type'] = moshafType;
    return map;
  }
}