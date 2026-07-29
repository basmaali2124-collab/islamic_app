class PrayerModel {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String maghrib;
  final String isha;

  final String gregorianDay;
  final String gregorianMonth;
  final String weekday;

  final String hijriDay;
  final String hijriMonth;
  final String hijriYear;

  PrayerModel({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.gregorianDay,
    required this.gregorianMonth,
    required this.weekday,
    required this.hijriDay,
    required this.hijriMonth,
    required this.hijriYear,
  });

  factory PrayerModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    final timings = data['timings'];
    final date = data['date'];

    return PrayerModel(
      fajr: timings['Fajr'],
      sunrise: timings['Sunrise'],
      dhuhr: timings['Dhuhr'],
      asr: timings['Asr'],
      maghrib: timings['Maghrib'],
      isha: timings['Isha'],

      gregorianDay: date['gregorian']['day'],
      gregorianMonth: date['gregorian']['month']['en'],
      weekday: date['gregorian']['weekday']['en'],

      hijriDay: date['hijri']['day'],
      hijriMonth: date['hijri']['month']['en'],
      hijriYear: date['hijri']['year'],
    );
  }
}