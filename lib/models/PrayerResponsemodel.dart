/// code : 200
/// status : "OK"
/// data : {"timings":{"Fajr":"04:22","Sunrise":"06:04","Dhuhr":"13:01","Asr":"16:38","Sunset":"19:57","Maghrib":"19:57","Isha":"21:28","Imsak":"04:12","Midnight":"01:01","Firstthird":"23:20","Lastthird":"02:42"},"date":{"readable":"16 Jul 2024","timestamp":"1721102400","hijri":{"date":"10-01-1446","format":"DD-MM-YYYY","day":"10","weekday":{"en":"Al Thalaata","ar":"الثلاثاء"},"month":{"number":1,"en":"Muḥarram","ar":"مُحَرَّم","days":29},"year":"1446","designation":{"abbreviated":"AH","expanded":"Anno Hegirae"},"holidays":["Ashura","Urs of Shaykh Shamsuddin Habīb Allah ق","Urs of Shaykh Abū al‑Hassan al‑Kharqāni ق","Birth of Imam Rābbani Ahmad Al-Fāruqi As-Sirhindi ق"],"adjustedHolidays":[],"method":"HJCoSA"},"gregorian":{"date":"16-07-2024","format":"DD-MM-YYYY","day":"16","weekday":{"en":"Tuesday"},"month":{"number":7,"en":"July"},"year":"2024","designation":{"abbreviated":"AD","expanded":"Anno Domini"},"lunarSighting":false}},"meta":{"latitude":8.8888888,"longitude":7.7777777,"timezone":"Africa/Cairo","method":{"id":5,"name":"Egyptian General Authority of Survey","params":{"Fajr":19.5,"Isha":17.5},"location":{"latitude":30.0444196,"longitude":31.2357116}},"latitudeAdjustmentMethod":"ANGLE_BASED","midnightMode":"STANDARD","school":"STANDARD","offset":{"Imsak":0,"Fajr":0,"Sunrise":0,"Dhuhr":0,"Asr":0,"Maghrib":0,"Sunset":0,"Isha":0,"Midnight":0}}}

class PrayerResponsemodel {
  PrayerResponsemodel({
      num code, 
      String status, 
      Data data,}){
    _code = code;
    _status = status;
    _data = data;
}

  PrayerResponsemodel.fromJson(dynamic json) {
    _code = json['code'];
    _status = json['status'];
    _data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
  num _code;
  String _status;
  Data _data;
PrayerResponsemodel copyWith({  num code,
  String status,
  Data data,
}) => PrayerResponsemodel(  code: code ?? _code,
  status: status ?? _status,
  data: data ?? _data,
);
  num get code => _code;
  String get status => _status;
  Data get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = _code;
    map['status'] = _status;
    if (_data != null) {
      map['data'] = _data.toJson();
    }
    return map;
  }

}

/// timings : {"Fajr":"04:22","Sunrise":"06:04","Dhuhr":"13:01","Asr":"16:38","Sunset":"19:57","Maghrib":"19:57","Isha":"21:28","Imsak":"04:12","Midnight":"01:01","Firstthird":"23:20","Lastthird":"02:42"}
/// date : {"readable":"16 Jul 2024","timestamp":"1721102400","hijri":{"date":"10-01-1446","format":"DD-MM-YYYY","day":"10","weekday":{"en":"Al Thalaata","ar":"الثلاثاء"},"month":{"number":1,"en":"Muḥarram","ar":"مُحَرَّم","days":29},"year":"1446","designation":{"abbreviated":"AH","expanded":"Anno Hegirae"},"holidays":["Ashura","Urs of Shaykh Shamsuddin Habīb Allah ق","Urs of Shaykh Abū al‑Hassan al‑Kharqāni ق","Birth of Imam Rābbani Ahmad Al-Fāruqi As-Sirhindi ق"],"adjustedHolidays":[],"method":"HJCoSA"},"gregorian":{"date":"16-07-2024","format":"DD-MM-YYYY","day":"16","weekday":{"en":"Tuesday"},"month":{"number":7,"en":"July"},"year":"2024","designation":{"abbreviated":"AD","expanded":"Anno Domini"},"lunarSighting":false}}
/// meta : {"latitude":8.8888888,"longitude":7.7777777,"timezone":"Africa/Cairo","method":{"id":5,"name":"Egyptian General Authority of Survey","params":{"Fajr":19.5,"Isha":17.5},"location":{"latitude":30.0444196,"longitude":31.2357116}},"latitudeAdjustmentMethod":"ANGLE_BASED","midnightMode":"STANDARD","school":"STANDARD","offset":{"Imsak":0,"Fajr":0,"Sunrise":0,"Dhuhr":0,"Asr":0,"Maghrib":0,"Sunset":0,"Isha":0,"Midnight":0}}

class Data {
  Data({
      Timings timings, 
      Date date, 
      Meta meta,}){
    _timings = timings;
    _date = date;
    _meta = meta;
}

  Data.fromJson(dynamic json) {
    _timings = json['timings'] != null ? Timings.fromJson(json['timings']) : null;
    _date = json['date'] != null ? Date.fromJson(json['date']) : null;
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  Timings _timings;
  Date _date;
  Meta _meta;
Data copyWith({  Timings timings,
  Date date,
  Meta meta,
}) => Data(  timings: timings ?? _timings,
  date: date ?? _date,
  meta: meta ?? _meta,
);
  Timings get timings => _timings;
  Date get date => _date;
  Meta get meta => _meta;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_timings != null) {
      map['timings'] = _timings.toJson();
    }
    if (_date != null) {
      map['date'] = _date.toJson();
    }
    if (_meta != null) {
      map['meta'] = _meta.toJson();
    }
    return map;
  }

}

/// latitude : 8.8888888
/// longitude : 7.7777777
/// timezone : "Africa/Cairo"
/// method : {"id":5,"name":"Egyptian General Authority of Survey","params":{"Fajr":19.5,"Isha":17.5},"location":{"latitude":30.0444196,"longitude":31.2357116}}
/// latitudeAdjustmentMethod : "ANGLE_BASED"
/// midnightMode : "STANDARD"
/// school : "STANDARD"
/// offset : {"Imsak":0,"Fajr":0,"Sunrise":0,"Dhuhr":0,"Asr":0,"Maghrib":0,"Sunset":0,"Isha":0,"Midnight":0}

class Meta {
  Meta({
      num latitude, 
      num longitude, 
      String timezone, 
      Method method, 
      String latitudeAdjustmentMethod, 
      String midnightMode, 
      String school, 
      Offset offset,}){
    _latitude = latitude;
    _longitude = longitude;
    _timezone = timezone;
    _method = method;
    _latitudeAdjustmentMethod = latitudeAdjustmentMethod;
    _midnightMode = midnightMode;
    _school = school;
    _offset = offset;
}

  Meta.fromJson(dynamic json) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _timezone = json['timezone'];
    _method = json['method'] != null ? Method.fromJson(json['method']) : null;
    _latitudeAdjustmentMethod = json['latitudeAdjustmentMethod'];
    _midnightMode = json['midnightMode'];
    _school = json['school'];
    _offset = json['offset'] != null ? Offset.fromJson(json['offset']) : null;
  }
  num _latitude;
  num _longitude;
  String _timezone;
  Method _method;
  String _latitudeAdjustmentMethod;
  String _midnightMode;
  String _school;
  Offset _offset;
Meta copyWith({  num latitude,
  num longitude,
  String timezone,
  Method method,
  String latitudeAdjustmentMethod,
  String midnightMode,
  String school,
  Offset offset,
}) => Meta(  latitude: latitude ?? _latitude,
  longitude: longitude ?? _longitude,
  timezone: timezone ?? _timezone,
  method: method ?? _method,
  latitudeAdjustmentMethod: latitudeAdjustmentMethod ?? _latitudeAdjustmentMethod,
  midnightMode: midnightMode ?? _midnightMode,
  school: school ?? _school,
  offset: offset ?? _offset,
);
  num get latitude => _latitude;
  num get longitude => _longitude;
  String get timezone => _timezone;
  Method get method => _method;
  String get latitudeAdjustmentMethod => _latitudeAdjustmentMethod;
  String get midnightMode => _midnightMode;
  String get school => _school;
  Offset get offset => _offset;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['timezone'] = _timezone;
    if (_method != null) {
      map['method'] = _method.toJson();
    }
    map['latitudeAdjustmentMethod'] = _latitudeAdjustmentMethod;
    map['midnightMode'] = _midnightMode;
    map['school'] = _school;
    if (_offset != null) {
      map['offset'] = _offset.toJson();
    }
    return map;
  }

}

/// Imsak : 0
/// Fajr : 0
/// Sunrise : 0
/// Dhuhr : 0
/// Asr : 0
/// Maghrib : 0
/// Sunset : 0
/// Isha : 0
/// Midnight : 0

class Offset {
  Offset({
      num imsak, 
      num fajr, 
      num sunrise, 
      num dhuhr, 
      num asr, 
      num maghrib, 
      num sunset, 
      num isha, 
      num midnight,}){
    _imsak = imsak;
    _fajr = fajr;
    _sunrise = sunrise;
    _dhuhr = dhuhr;
    _asr = asr;
    _maghrib = maghrib;
    _sunset = sunset;
    _isha = isha;
    _midnight = midnight;
}

  Offset.fromJson(dynamic json) {
    _imsak = json['Imsak'];
    _fajr = json['Fajr'];
    _sunrise = json['Sunrise'];
    _dhuhr = json['Dhuhr'];
    _asr = json['Asr'];
    _maghrib = json['Maghrib'];
    _sunset = json['Sunset'];
    _isha = json['Isha'];
    _midnight = json['Midnight'];
  }
  num _imsak;
  num _fajr;
  num _sunrise;
  num _dhuhr;
  num _asr;
  num _maghrib;
  num _sunset;
  num _isha;
  num _midnight;
Offset copyWith({  num imsak,
  num fajr,
  num sunrise,
  num dhuhr,
  num asr,
  num maghrib,
  num sunset,
  num isha,
  num midnight,
}) => Offset(  imsak: imsak ?? _imsak,
  fajr: fajr ?? _fajr,
  sunrise: sunrise ?? _sunrise,
  dhuhr: dhuhr ?? _dhuhr,
  asr: asr ?? _asr,
  maghrib: maghrib ?? _maghrib,
  sunset: sunset ?? _sunset,
  isha: isha ?? _isha,
  midnight: midnight ?? _midnight,
);
  num get imsak => _imsak;
  num get fajr => _fajr;
  num get sunrise => _sunrise;
  num get dhuhr => _dhuhr;
  num get asr => _asr;
  num get maghrib => _maghrib;
  num get sunset => _sunset;
  num get isha => _isha;
  num get midnight => _midnight;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Imsak'] = _imsak;
    map['Fajr'] = _fajr;
    map['Sunrise'] = _sunrise;
    map['Dhuhr'] = _dhuhr;
    map['Asr'] = _asr;
    map['Maghrib'] = _maghrib;
    map['Sunset'] = _sunset;
    map['Isha'] = _isha;
    map['Midnight'] = _midnight;
    return map;
  }

}

/// id : 5
/// name : "Egyptian General Authority of Survey"
/// params : {"Fajr":19.5,"Isha":17.5}
/// location : {"latitude":30.0444196,"longitude":31.2357116}

class Method {
  Method({
      num id, 
      String name, 
      Params params, 
      Location location,}){
    _id = id;
    _name = name;
    _params = params;
    _location = location;
}

  Method.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _params = json['params'] != null ? Params.fromJson(json['params']) : null;
    _location = json['location'] != null ? Location.fromJson(json['location']) : null;
  }
  num _id;
  String _name;
  Params _params;
  Location _location;
Method copyWith({  num id,
  String name,
  Params params,
  Location location,
}) => Method(  id: id ?? _id,
  name: name ?? _name,
  params: params ?? _params,
  location: location ?? _location,
);
  num get id => _id;
  String get name => _name;
  Params get params => _params;
  Location get location => _location;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    if (_params != null) {
      map['params'] = _params.toJson();
    }
    if (_location != null) {
      map['location'] = _location.toJson();
    }
    return map;
  }

}

/// latitude : 30.0444196
/// longitude : 31.2357116

class Location {
  Location({
      num latitude, 
      num longitude,}){
    _latitude = latitude;
    _longitude = longitude;
}

  Location.fromJson(dynamic json) {
    _latitude = json['latitude'];
    _longitude = json['longitude'];
  }
  num _latitude;
  num _longitude;
Location copyWith({  num latitude,
  num longitude,
}) => Location(  latitude: latitude ?? _latitude,
  longitude: longitude ?? _longitude,
);
  num get latitude => _latitude;
  num get longitude => _longitude;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    return map;
  }

}

/// Fajr : 19.5
/// Isha : 17.5

class Params {
  Params({
      num fajr, 
      num isha,}){
    _fajr = fajr;
    _isha = isha;
}

  Params.fromJson(dynamic json) {
    _fajr = json['Fajr'];
    _isha = json['Isha'];
  }
  num _fajr;
  num _isha;
Params copyWith({  num fajr,
  num isha,
}) => Params(  fajr: fajr ?? _fajr,
  isha: isha ?? _isha,
);
  num get fajr => _fajr;
  num get isha => _isha;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Fajr'] = _fajr;
    map['Isha'] = _isha;
    return map;
  }

}

/// readable : "16 Jul 2024"
/// timestamp : "1721102400"
/// hijri : {"date":"10-01-1446","format":"DD-MM-YYYY","day":"10","weekday":{"en":"Al Thalaata","ar":"الثلاثاء"},"month":{"number":1,"en":"Muḥarram","ar":"مُحَرَّم","days":29},"year":"1446","designation":{"abbreviated":"AH","expanded":"Anno Hegirae"},"holidays":["Ashura","Urs of Shaykh Shamsuddin Habīb Allah ق","Urs of Shaykh Abū al‑Hassan al‑Kharqāni ق","Birth of Imam Rābbani Ahmad Al-Fāruqi As-Sirhindi ق"],"adjustedHolidays":[],"method":"HJCoSA"}
/// gregorian : {"date":"16-07-2024","format":"DD-MM-YYYY","day":"16","weekday":{"en":"Tuesday"},"month":{"number":7,"en":"July"},"year":"2024","designation":{"abbreviated":"AD","expanded":"Anno Domini"},"lunarSighting":false}

class Date {
  Date({
      String readable, 
      String timestamp, 
      Hijri hijri, 
      Gregorian gregorian,}){
    _readable = readable;
    _timestamp = timestamp;
    _hijri = hijri;
    _gregorian = gregorian;
}

  Date.fromJson(dynamic json) {
    _readable = json['readable'];
    _timestamp = json['timestamp'];
    _hijri = json['hijri'] != null ? Hijri.fromJson(json['hijri']) : null;
    _gregorian = json['gregorian'] != null ? Gregorian.fromJson(json['gregorian']) : null;
  }
  String _readable;
  String _timestamp;
  Hijri _hijri;
  Gregorian _gregorian;
Date copyWith({  String readable,
  String timestamp,
  Hijri hijri,
  Gregorian gregorian,
}) => Date(  readable: readable ?? _readable,
  timestamp: timestamp ?? _timestamp,
  hijri: hijri ?? _hijri,
  gregorian: gregorian ?? _gregorian,
);
  String get readable => _readable;
  String get timestamp => _timestamp;
  Hijri get hijri => _hijri;
  Gregorian get gregorian => _gregorian;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['readable'] = _readable;
    map['timestamp'] = _timestamp;
    if (_hijri != null) {
      map['hijri'] = _hijri.toJson();
    }
    if (_gregorian != null) {
      map['gregorian'] = _gregorian.toJson();
    }
    return map;
  }

}

/// date : "16-07-2024"
/// format : "DD-MM-YYYY"
/// day : "16"
/// weekday : {"en":"Tuesday"}
/// month : {"number":7,"en":"July"}
/// year : "2024"
/// designation : {"abbreviated":"AD","expanded":"Anno Domini"}
/// lunarSighting : false

class Gregorian {
  Gregorian({
      String date, 
      String format, 
      String day, 
      Weekday weekday, 
      Month month, 
      String year, 
      Designation designation, 
      bool lunarSighting,}){
    _date = date;
    _format = format;
    _day = day;
    _weekday = weekday;
    _month = month;
    _year = year;
    _designation = designation;
    _lunarSighting = lunarSighting;
}

  Gregorian.fromJson(dynamic json) {
    _date = json['date'];
    _format = json['format'];
    _day = json['day'];
    _weekday = json['weekday'] != null ? Weekday.fromJson(json['weekday']) : null;
    _month = json['month'] != null ? Month.fromJson(json['month']) : null;
    _year = json['year'];
    _designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
    _lunarSighting = json['lunarSighting'];
  }
  String _date;
  String _format;
  String _day;
  Weekday _weekday;
  Month _month;
  String _year;
  Designation _designation;
  bool _lunarSighting;
Gregorian copyWith({  String date,
  String format,
  String day,
  Weekday weekday,
  Month month,
  String year,
  Designation designation,
  bool lunarSighting,
}) => Gregorian(  date: date ?? _date,
  format: format ?? _format,
  day: day ?? _day,
  weekday: weekday ?? _weekday,
  month: month ?? _month,
  year: year ?? _year,
  designation: designation ?? _designation,
  lunarSighting: lunarSighting ?? _lunarSighting,
);
  String get date => _date;
  String get format => _format;
  String get day => _day;
  Weekday get weekday => _weekday;
  Month get month => _month;
  String get year => _year;
  Designation get designation => _designation;
  bool get lunarSighting => _lunarSighting;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['format'] = _format;
    map['day'] = _day;
    if (_weekday != null) {
      map['weekday'] = _weekday.toJson();
    }
    if (_month != null) {
      map['month'] = _month.toJson();
    }
    map['year'] = _year;
    if (_designation != null) {
      map['designation'] = _designation.toJson();
    }
    map['lunarSighting'] = _lunarSighting;
    return map;
  }

}

/// abbreviated : "AD"
/// expanded : "Anno Domini"

class Designation {
  Designation({
      String abbreviated, 
      String expanded,}){
    _abbreviated = abbreviated;
    _expanded = expanded;
}

  Designation.fromJson(dynamic json) {
    _abbreviated = json['abbreviated'];
    _expanded = json['expanded'];
  }
  String _abbreviated;
  String _expanded;
Designation copyWith({  String abbreviated,
  String expanded,
}) => Designation(  abbreviated: abbreviated ?? _abbreviated,
  expanded: expanded ?? _expanded,
);
  String get abbreviated => _abbreviated;
  String get expanded => _expanded;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['abbreviated'] = _abbreviated;
    map['expanded'] = _expanded;
    return map;
  }

}

/// number : 7
/// en : "July"

class Month {
  Month({
      num number, 
      String en,}){
    _number = number;
    _en = en;
}

  Month.fromJson(dynamic json) {
    _number = json['number'];
    _en = json['en'];
  }
  num _number;
  String _en;
Month copyWith({  num number,
  String en,
}) => Month(  number: number ?? _number,
  en: en ?? _en,
);
  num get number => _number;
  String get en => _en;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['number'] = _number;
    map['en'] = _en;
    return map;
  }

}

/// en : "Tuesday"

class Weekday {
  Weekday({
      String en,}){
    _en = en;
}

  Weekday.fromJson(dynamic json) {
    _en = json['en'];
  }
  String _en;
Weekday copyWith({  String en,
}) => Weekday(  en: en ?? _en,
);
  String get en => _en;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['en'] = _en;
    return map;
  }

}

/// date : "10-01-1446"
/// format : "DD-MM-YYYY"
/// day : "10"
/// weekday : {"en":"Al Thalaata","ar":"الثلاثاء"}
/// month : {"number":1,"en":"Muḥarram","ar":"مُحَرَّم","days":29}
/// year : "1446"
/// designation : {"abbreviated":"AH","expanded":"Anno Hegirae"}
/// holidays : ["Ashura","Urs of Shaykh Shamsuddin Habīb Allah ق","Urs of Shaykh Abū al‑Hassan al‑Kharqāni ق","Birth of Imam Rābbani Ahmad Al-Fāruqi As-Sirhindi ق"]
/// adjustedHolidays : []
/// method : "HJCoSA"

class Hijri {
  Hijri({
      String date, 
      String format, 
      String day, 
      Weekday weekday, 
      Month month, 
      String year, 
      Designation designation, 
      List<String> holidays, 
      List<dynamic> adjustedHolidays, 
      String method,}){
    _date = date;
    _format = format;
    _day = day;
    _weekday = weekday;
    _month = month;
    _year = year;
    _designation = designation;
    _holidays = holidays;
    _adjustedHolidays = adjustedHolidays;
    _method = method;
}

  Hijri.fromJson(dynamic json) {
    _date = json['date'];
    _format = json['format'];
    _day = json['day'];
    _weekday = json['weekday'] != null ? Weekday.fromJson(json['weekday']) : null;
    _month = json['month'] != null ? Month.fromJson(json['month']) : null;
    _year = json['year'];
    _designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
    _holidays = json['holidays'] != null ? json['holidays'].cast<String>() : [];
    if (json['adjustedHolidays'] != null) {
      _adjustedHolidays = [];
      json['adjustedHolidays'].forEach((v) {
        _adjustedHolidays.add(Dynamic.fromJson(v));
      });
    }
    _method = json['method'];
  }
  String _date;
  String _format;
  String _day;
  Weekday _weekday;
  Month _month;
  String _year;
  Designation _designation;
  List<String> _holidays;
  List<dynamic> _adjustedHolidays;
  String _method;
Hijri copyWith({  String date,
  String format,
  String day,
  Weekday weekday,
  Month month,
  String year,
  Designation designation,
  List<String> holidays,
  List<dynamic> adjustedHolidays,
  String method,
}) => Hijri(  date: date ?? _date,
  format: format ?? _format,
  day: day ?? _day,
  weekday: weekday ?? _weekday,
  month: month ?? _month,
  year: year ?? _year,
  designation: designation ?? _designation,
  holidays: holidays ?? _holidays,
  adjustedHolidays: adjustedHolidays ?? _adjustedHolidays,
  method: method ?? _method,
);
  String get date => _date;
  String get format => _format;
  String get day => _day;
  Weekday get weekday => _weekday;
  Month get month => _month;
  String get year => _year;
  Designation get designation => _designation;
  List<String> get holidays => _holidays;
  List<dynamic> get adjustedHolidays => _adjustedHolidays;
  String get method => _method;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['date'] = _date;
    map['format'] = _format;
    map['day'] = _day;
    if (_weekday != null) {
      map['weekday'] = _weekday.toJson();
    }
    if (_month != null) {
      map['month'] = _month.toJson();
    }
    map['year'] = _year;
    if (_designation != null) {
      map['designation'] = _designation.toJson();
    }
    map['holidays'] = _holidays;
    if (_adjustedHolidays != null) {
      map['adjustedHolidays'] = _adjustedHolidays.map((v) => v.toJson()).toList();
    }
    map['method'] = _method;
    return map;
  }

}

/// abbreviated : "AH"
/// expanded : "Anno Hegirae"

class Designation {
  Designation({
      String abbreviated, 
      String expanded,}){
    _abbreviated = abbreviated;
    _expanded = expanded;
}

  Designation.fromJson(dynamic json) {
    _abbreviated = json['abbreviated'];
    _expanded = json['expanded'];
  }
  String _abbreviated;
  String _expanded;
Designation copyWith({  String abbreviated,
  String expanded,
}) => Designation(  abbreviated: abbreviated ?? _abbreviated,
  expanded: expanded ?? _expanded,
);
  String get abbreviated => _abbreviated;
  String get expanded => _expanded;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['abbreviated'] = _abbreviated;
    map['expanded'] = _expanded;
    return map;
  }

}

/// number : 1
/// en : "Muḥarram"
/// ar : "مُحَرَّم"
/// days : 29

class Month {
  Month({
      num number, 
      String en, 
      String ar, 
      num days,}){
    _number = number;
    _en = en;
    _ar = ar;
    _days = days;
}

  Month.fromJson(dynamic json) {
    _number = json['number'];
    _en = json['en'];
    _ar = json['ar'];
    _days = json['days'];
  }
  num _number;
  String _en;
  String _ar;
  num _days;
Month copyWith({  num number,
  String en,
  String ar,
  num days,
}) => Month(  number: number ?? _number,
  en: en ?? _en,
  ar: ar ?? _ar,
  days: days ?? _days,
);
  num get number => _number;
  String get en => _en;
  String get ar => _ar;
  num get days => _days;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['number'] = _number;
    map['en'] = _en;
    map['ar'] = _ar;
    map['days'] = _days;
    return map;
  }

}

/// en : "Al Thalaata"
/// ar : "الثلاثاء"

class Weekday {
  Weekday({
      String en, 
      String ar,}){
    _en = en;
    _ar = ar;
}

  Weekday.fromJson(dynamic json) {
    _en = json['en'];
    _ar = json['ar'];
  }
  String _en;
  String _ar;
Weekday copyWith({  String en,
  String ar,
}) => Weekday(  en: en ?? _en,
  ar: ar ?? _ar,
);
  String get en => _en;
  String get ar => _ar;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['en'] = _en;
    map['ar'] = _ar;
    return map;
  }

}

/// Fajr : "04:22"
/// Sunrise : "06:04"
/// Dhuhr : "13:01"
/// Asr : "16:38"
/// Sunset : "19:57"
/// Maghrib : "19:57"
/// Isha : "21:28"
/// Imsak : "04:12"
/// Midnight : "01:01"
/// Firstthird : "23:20"
/// Lastthird : "02:42"

class Timings {
  Timings({
      String fajr, 
      String sunrise, 
      String dhuhr, 
      String asr, 
      String sunset, 
      String maghrib, 
      String isha, 
      String imsak, 
      String midnight, 
      String firstthird, 
      String lastthird,}){
    _fajr = fajr;
    _sunrise = sunrise;
    _dhuhr = dhuhr;
    _asr = asr;
    _sunset = sunset;
    _maghrib = maghrib;
    _isha = isha;
    _imsak = imsak;
    _midnight = midnight;
    _firstthird = firstthird;
    _lastthird = lastthird;
}

  Timings.fromJson(dynamic json) {
    _fajr = json['Fajr'];
    _sunrise = json['Sunrise'];
    _dhuhr = json['Dhuhr'];
    _asr = json['Asr'];
    _sunset = json['Sunset'];
    _maghrib = json['Maghrib'];
    _isha = json['Isha'];
    _imsak = json['Imsak'];
    _midnight = json['Midnight'];
    _firstthird = json['Firstthird'];
    _lastthird = json['Lastthird'];
  }
  String _fajr;
  String _sunrise;
  String _dhuhr;
  String _asr;
  String _sunset;
  String _maghrib;
  String _isha;
  String _imsak;
  String _midnight;
  String _firstthird;
  String _lastthird;
Timings copyWith({  String fajr,
  String sunrise,
  String dhuhr,
  String asr,
  String sunset,
  String maghrib,
  String isha,
  String imsak,
  String midnight,
  String firstthird,
  String lastthird,
}) => Timings(  fajr: fajr ?? _fajr,
  sunrise: sunrise ?? _sunrise,
  dhuhr: dhuhr ?? _dhuhr,
  asr: asr ?? _asr,
  sunset: sunset ?? _sunset,
  maghrib: maghrib ?? _maghrib,
  isha: isha ?? _isha,
  imsak: imsak ?? _imsak,
  midnight: midnight ?? _midnight,
  firstthird: firstthird ?? _firstthird,
  lastthird: lastthird ?? _lastthird,
);
  String get fajr => _fajr;
  String get sunrise => _sunrise;
  String get dhuhr => _dhuhr;
  String get asr => _asr;
  String get sunset => _sunset;
  String get maghrib => _maghrib;
  String get isha => _isha;
  String get imsak => _imsak;
  String get midnight => _midnight;
  String get firstthird => _firstthird;
  String get lastthird => _lastthird;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['Fajr'] = _fajr;
    map['Sunrise'] = _sunrise;
    map['Dhuhr'] = _dhuhr;
    map['Asr'] = _asr;
    map['Sunset'] = _sunset;
    map['Maghrib'] = _maghrib;
    map['Isha'] = _isha;
    map['Imsak'] = _imsak;
    map['Midnight'] = _midnight;
    map['Firstthird'] = _firstthird;
    map['Lastthird'] = _lastthird;
    return map;
  }

}