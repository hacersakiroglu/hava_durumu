import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hava_durumu/models/weather_model.dart';

class WeatherService {
  Future<String> _getLocation() async {
    // Konum servisi açık mı
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error("Konum servisiniz kapalı");
    }

    // Konum izni var mı
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Konum izni vermelisiniz");
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error("Konum izni kalıcı olarak reddedildi");
    }

    // Konumu al
    final Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Şehri bul
    final List<Placemark> placemark = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    final String? city = placemark.first.administrativeArea;

    if (city == null || city.isEmpty) {
      return Future.error("Şehir bilgisi alınamadı");
    }

    // SADECE BİR KEZ encode
    final String formattedCity = Uri.encodeComponent(
      city
          .toLowerCase()
          .replaceAll('ı', 'i')
          .replaceAll('ğ', 'g')
          .replaceAll('ş', 's')
          .replaceAll('ö', 'o')
          .replaceAll('ü', 'u')
          .replaceAll('ç', 'c')
          .trim(),
    );
    return formattedCity;
  }

  Future<List<WeatherModel>> getWeatherData() async {
    final String city = await _getLocation();

    final String url =
        "https://api.collectapi.com/weather/getWeather?lang=tr&city=$city";

    // Anahtar koda yazılmaz, çalıştırırken verilir:
    // flutter run --dart-define=COLLECTAPI_KEY=anahtariniz
    const String apiKey = String.fromEnvironment('COLLECTAPI_KEY');
    if (apiKey.isEmpty) {
      return Future.error("COLLECTAPI_KEY tanımlı değil");
    }

    final Map<String, String> headers = {
      "authorization": "apikey $apiKey",
      "content-type": "application/json",
    };

    final dio = Dio();

    final response = await dio.get(url, options: Options(headers: headers));

    if (response.statusCode != 200) {
      return Future.error("Bir sorun oluştu");
    }

    final List list = response.data;

    final List<WeatherModel> weatherList =
        list.map((e) => WeatherModel.fromJson(e)).toList();

    return weatherList;
  }
}
