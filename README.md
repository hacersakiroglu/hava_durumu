# Hava Durumu

Konumunuza göre güncel hava durumunu gösteren Flutter uygulaması. Şehir bilgisi cihazın konumundan alınır, hava durumu verisi [CollectAPI](https://collectapi.com/) Weather API'sinden çekilir.

## Ekran Görüntüleri

<p align="center">
  <img src="screenshots/forecast-1.png" width="250" alt="Pazartesi - Çarşamba tahmini" />
  <img src="screenshots/forecast-2.png" width="250" alt="Cuma - Pazar tahmini" />
</p>

## Özellikler

- Cihaz konumundan otomatik şehir tespiti
- Türkçe hava durumu tahmini
- Flutter ile yazıldı (Android, iOS, web ve masaüstü için çalışır)

## Kurulum

1. [Flutter SDK](https://docs.flutter.dev/get-started/install) kurulu olmalı.
2. Depoyu klonlayın:
   ```bash
   git clone https://github.com/<kullanici-adi>/hava_durumu.git
   cd hava_durumu
   flutter pub get
   ```
3. [CollectAPI](https://collectapi.com/) hesabı açıp Weather API için kendi API anahtarınızı alın.
4. Uygulamayı anahtarla çalıştırın:
   ```bash
   flutter run --dart-define=COLLECTAPI_KEY=senin_anahtarin
   ```

> API anahtarı depoda tutulmaz. Anahtarınızı asla commit etmeyin.

## Proje yapısı

```
lib/
├── main.dart
├── models/weather_model.dart
├── screens/home_page.dart
└── services/weather_service.dart
```

## Kullanılan paketler

- `dio`
- `geolocator`
- `geocoding`
