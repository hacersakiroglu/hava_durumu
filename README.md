# Weather

A Flutter app that shows the current weather for your location. The city is determined from the device's location, and weather data is fetched from the [CollectAPI](https://collectapi.com/) Weather API.

## Screenshots

<p align="center">
  <img src="screenshots/forecast-1.png" width="250" alt="Monday - Wednesday forecast" />
  <img src="screenshots/forecast-2.png" width="250" alt="Friday - Sunday forecast" />
</p>

## Features

- Automatic city detection from the device location
- Weather forecast in Turkish
- Written with Flutter (works on Android, iOS, web, and desktop)

## Installation

1. [Flutter SDK](https://docs.flutter.dev/get-started/install) must be installed.
2. Clone the repository:
   ```bash
   git clone https://github.com/<kullanici-adi>/hava_durumu.git
   cd hava_durumu
   flutter pub get
   ```
3. Create a [CollectAPI](https://collectapi.com/) account and get your own API key for the Weather API.
4. Run the app with your key:
   ```bash
   flutter run --dart-define=COLLECTAPI_KEY=your_key
   ```

> The API key is not stored in the repository. Never commit your key.

## Project structure

```
lib/
├── main.dart
├── models/weather_model.dart
├── screens/home_page.dart
└── services/weather_service.dart
```

## Packages used

- `dio`
- `geolocator`
- `geocoding`
