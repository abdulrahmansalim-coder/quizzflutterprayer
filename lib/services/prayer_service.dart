import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class PrayerTime {
  final String name;
  final String arabicName;
  final String displayName;
  final String time;
  final bool isCurrent;

  PrayerTime({
    required this.name,
    required this.arabicName,
    required this.displayName,
    required this.time,
    this.isCurrent = false,
  });
}

class PrayerTimesData {
  final List<PrayerTime> prayers;
  final String city;
  final String country;
  final String date;
  final PrayerTime? nextPrayer;
  final String? timeUntilNext;
  final double? qiblaDirection;

  PrayerTimesData({
    required this.prayers,
    required this.city,
    required this.country,
    required this.date,
    this.nextPrayer,
    this.timeUntilNext,
    this.qiblaDirection,
  });
}

class PrayerService {
  static const String _baseUrl = 'https://api.aladhan.com/v1';

  static Future<Position?> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }
    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.medium,
    );
  }

  static Future<PrayerTimesData?> getPrayerTimes({
    double? lat,
    double? lng,
    String? city,
    String? country,
  }) async {
    try {
      final now = DateTime.now();
      final dateStr = DateFormat('dd-MM-yyyy').format(now);

      String url;
      if (lat != null && lng != null) {
        url = '$_baseUrl/timings/$dateStr?latitude=$lat&longitude=$lng&method=11';
      } else {
        final c = city ?? 'Jakarta';
        final co = country ?? 'Indonesia';
        url = '$_baseUrl/timingsByCity/$dateStr?city=$c&country=$co&method=11';
      }

      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body);
      final timings = data['data']['timings'];
      final meta = data['data']['meta'];
      final dateInfo = data['data']['date'];

      final prayerNames = [
        {'key': 'Fajr', 'arabic': 'الفجر', 'display': 'DAWN'},
        {'key': 'Sunrise', 'arabic': 'الشروق', 'display': 'SHURUQ'},
        {'key': 'Dhuhr', 'arabic': 'الظهر', 'display': 'NOON'},
        {'key': 'Asr', 'arabic': 'العصر', 'display': 'AFTERNOON'},
        {'key': 'Maghrib', 'arabic': 'المغرب', 'display': 'SUNSET'},
        {'key': 'Isha', 'arabic': 'العشاء', 'display': 'NIGHT'},
      ];

      // Determine current prayer
      final currentTime = DateTime.now();
      int currentIdx = -1;

      List<DateTime> prayerDateTimes = [];
      for (var p in prayerNames) {
        final timeStr = timings[p['key']]?.split(' ')[0] ?? '00:00';
        final parts = timeStr.split(':');
        prayerDateTimes.add(DateTime(
          now.year, now.month, now.day,
          int.parse(parts[0]), int.parse(parts[1]),
        ));
      }

      // Find current prayer window
      for (int i = prayerNames.length - 1; i >= 0; i--) {
        if (currentTime.isAfter(prayerDateTimes[i])) {
          if (i < 5) {
            // Check if next prayer hasn't started
            currentIdx = i;
          }
          break;
        }
      }

      // Find next prayer
      int nextIdx = (currentIdx + 1) % prayerNames.length;
      DateTime nextPrayerTime = prayerDateTimes[nextIdx];
      if (nextIdx <= currentIdx) {
        // Next day
        nextPrayerTime = nextPrayerTime.add(const Duration(days: 1));
      }

      final diff = nextPrayerTime.difference(currentTime);
      final hours = diff.inHours;
      final minutes = diff.inMinutes % 60;
      String timeUntil = hours > 0 ? 'Ends in ${hours}h ${minutes}m' : 'Ends in ${minutes}m';

      List<PrayerTime> prayers = [];
      for (int i = 0; i < prayerNames.length; i++) {
        final p = prayerNames[i];
        final timeStr = timings[p['key']]?.split(' ')[0] ?? '--:--';
        final parts = timeStr.split(':');
        final hour = int.tryParse(parts[0]) ?? 0;
        final minute = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;
        final dt = DateTime(now.year, now.month, now.day, hour, minute);
        final formatted = DateFormat('hh:mm a').format(dt);

        prayers.add(PrayerTime(
          name: p['key']!,
          arabicName: p['arabic']!,
          displayName: p['display']!,
          time: formatted,
          isCurrent: i == currentIdx,
        ));
      }

      // Get Qibla direction
      double? qibla;
      if (lat != null && lng != null) {
        qibla = await _getQiblaDirection(lat, lng);
      }

      final cityName = meta['timezone']?.toString().split('/').last?.replaceAll('_', ' ') ?? 'Your City';
      final readable = dateInfo['readable'] ?? DateFormat('MMMM d, yyyy').format(now);

      return PrayerTimesData(
        prayers: prayers,
        city: cityName,
        country: meta['country'] ?? '',
        date: readable,
        nextPrayer: prayers[nextIdx],
        timeUntilNext: timeUntil,
        qiblaDirection: qibla,
      );
    } catch (e) {
      return null;
    }
  }

  static Future<double?> _getQiblaDirection(double lat, double lng) async {
    try {
      final url = '$_baseUrl/qibla/$lat/$lng';
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) return null;
      final data = jsonDecode(response.body);
      return data['data']['direction']?.toDouble();
    } catch (e) {
      return null;
    }
  }
}