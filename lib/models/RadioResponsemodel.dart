/// language : [{"id":"1","language":"Arabic","native":"العربية","surah":"https://www.mp3quran.net/api/v3/suwar?language=ar","rewayah":"https://www.mp3quran.net/api/v3/moshaf?language=ar","reciters":"https://www.mp3quran.net/api/v3/reciters?language=ar","radios":"https://www.mp3quran.net/api/v3/radios?language=ar","tafasir":"https://www.mp3quran.net/api/v3/tafasir?language=ar"},{"id":"2","language":"English","native":"English","surah":"https://www.mp3quran.net/api/v3/suwar?language=eng","rewayah":"https://www.mp3quran.net/api/v3/moshaf?language=eng","reciters":"https://www.mp3quran.net/api/v3/reciters?language=eng","radios":"https://www.mp3quran.net/api/v3/radios?language=eng","tafasir":"https://www.mp3quran.net/api/v3/tafasir?language=eng"}]

class RadioResponsemodel {
  RadioResponsemodel({
      List<Language> language,}){
    _language = language;
}

  RadioResponsemodel.fromJson(dynamic json) {
    if (json['language'] != null) {
      _language = [];
      json['language'].forEach((v) {
        _language.add(Language.fromJson(v));
      });
    }
  }
  List<Language> _language;
RadioResponsemodel copyWith({  List<Language> language,
}) => RadioResponsemodel(  language: language ?? _language,
);
  List<Language> get language => _language;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_language != null) {
      map['language'] = _language.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : "1"
/// language : "Arabic"
/// native : "العربية"
/// surah : "https://www.mp3quran.net/api/v3/suwar?language=ar"
/// rewayah : "https://www.mp3quran.net/api/v3/moshaf?language=ar"
/// reciters : "https://www.mp3quran.net/api/v3/reciters?language=ar"
/// radios : "https://www.mp3quran.net/api/v3/radios?language=ar"
/// tafasir : "https://www.mp3quran.net/api/v3/tafasir?language=ar"

class Language {
  Language({
      String id, 
      String language, 
      String native, 
      String surah, 
      String rewayah, 
      String reciters, 
      String radios, 
      String tafasir,}){
    _id = id;
    _language = language;
    _native = native;
    _surah = surah;
    _rewayah = rewayah;
    _reciters = reciters;
    _radios = radios;
    _tafasir = tafasir;
}

  Language.fromJson(dynamic json) {
    _id = json['id'];
    _language = json['language'];
    _native = json['native'];
    _surah = json['surah'];
    _rewayah = json['rewayah'];
    _reciters = json['reciters'];
    _radios = json['radios'];
    _tafasir = json['tafasir'];
  }
  String _id;
  String _language;
  String _native;
  String _surah;
  String _rewayah;
  String _reciters;
  String _radios;
  String _tafasir;
Language copyWith({  String id,
  String language,
  String native,
  String surah,
  String rewayah,
  String reciters,
  String radios,
  String tafasir,
}) => Language(  id: id ?? _id,
  language: language ?? _language,
  native: native ?? _native,
  surah: surah ?? _surah,
  rewayah: rewayah ?? _rewayah,
  reciters: reciters ?? _reciters,
  radios: radios ?? _radios,
  tafasir: tafasir ?? _tafasir,
);
  String get id => _id;
  String get language => _language;
  String get native => _native;
  String get surah => _surah;
  String get rewayah => _rewayah;
  String get reciters => _reciters;
  String get radios => _radios;
  String get tafasir => _tafasir;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['language'] = _language;
    map['native'] = _native;
    map['surah'] = _surah;
    map['rewayah'] = _rewayah;
    map['reciters'] = _reciters;
    map['radios'] = _radios;
    map['tafasir'] = _tafasir;
    return map;
  }

}