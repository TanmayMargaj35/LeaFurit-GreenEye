# LeaFruit GreenEye - AI Plant Disease Detection App

Your AI-powered plant health companion for early disease detection and treatment recommendations.

## 🚀 Features

- **Disease Scanner**: AI-powered disease detection using TFLite model
- **Analytics Dashboard**: Visual charts and statistics of disease scans
- **Scan History**: Complete history with filtering by date and severity
- **Weather & Market**: Weather forecasts and crop market prices
- **Government Schemes**: Information about agricultural support programs
- **Offline Support**: Works completely offline with local AI model
- **Profile Management**: User settings and preferences

## 📋 Setup Instructions

### 1. Add Your TFLite Model Files

**IMPORTANT**: You need to replace the placeholder model files with your actual trained model:

1. Navigate to `assets/model/` directory
2. Replace `disease_model.tflite` with your actual TensorFlow Lite model file
3. Verify `label_map.json` contains the correct disease labels matching your model's output indices

**Expected label_map.json format**:
```json
{
  "healthy": 0,
  "bacterial_spot": 1,
  "early_blight": 2,
  ...
}
```

### 2. Model Requirements

Your TFLite model should have:
- **Input Shape**: [1, 224, 224, 3] (or adjust `modelInputSize` in `lib/services/model_service.dart`)
- **Input Type**: Float32 or UInt8
- **Output Shape**: [1, num_classes]
- **Output**: Class probabilities or logits

### 3. Run the App

```bash
flutter pub get
flutter run -d linux
```

For other platforms (requires additional setup):
```bash
flutter run -d web          # Web
flutter run -d android      # Android (requires Android SDK)
flutter run -d ios          # iOS (requires Xcode, macOS only)
```

## 🛠️ Current Status

✅ **Working Features**:
- Complete UI with all 8 screens
- Image picker (camera/gallery)
- Data persistence with SharedPreferences
- Disease database with 12+ diseases
- Analytics with charts (fl_chart)
- Scan history with filtering
- Profile and settings management
- Navigation system

⚠️ **Requires User Action**:
- Add actual TFLite model file to `assets/model/disease_model.tflite`
- Verify label_map.json matches your model's output

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/                            # Data models
│   ├── disease.dart
│   ├── scan_history.dart
│   └── user_profile.dart
├── services/                          # Business logic
│   ├── model_service.dart            # TFLite model inference
│   ├── storage_service.dart          # Data persistence
│   └── disease_database.dart         # Disease information
└── screens/                           # UI screens
    ├── home_screen.dart
    ├── disease_scanner_screen.dart
    ├── analytics_screen.dart
    ├── reports_screen.dart
    ├── profile_screen.dart
    ├── weather_market_screen.dart
    ├── govt_schemes_screen.dart
    └── offline_support_screen.dart
```

## 🔧 Configuration

### Adjust Model Input Size

If your model uses a different input size, update:

```dart
// lib/services/model_service.dart
final int modelInputSize = 224;  // Change to your model's input size
```

### Add More Diseases

Edit `lib/services/disease_database.dart` to add disease information:

```dart
'new_disease_name': {
  'scientificName': 'Scientific name',
  'severity': 'Mild/Moderate/Severe',
  'description': 'Description...',
  'symptoms': ['Symptom 1', 'Symptom 2'],
  'treatments': ['Treatment 1', 'Treatment 2'],
}
```

## 🐛 Troubleshooting

### Model Not Loading
- Ensure `disease_model.tflite` is a valid TensorFlow Lite model (not a text file)
- Check that the file path in pubspec.yaml is correct
- Run `flutter clean && flutter pub get`

### Build Errors
- Run `flutter doctor -v` to check setup
- Ensure all dependencies are compatible
- Try `flutter pub upgrade` if package conflicts occur

### Image Picker Not Working
- Android: Add camera permissions to AndroidManifest.xml
- iOS: Add camera/photo library usage descriptions to Info.plist

## 📦 Dependencies

Key packages used:
- `tflite_flutter: ^0.11.0` - TensorFlow Lite inference
- `image: ^4.0.15` - Image processing
- `image_picker: ^1.2.0` - Camera/gallery access
- `fl_chart: ^0.65.0` - Charts and graphs
- `shared_preferences: ^2.5.3` - Local storage
- `intl: ^0.18.1` - Date formatting

## 🚀 Next Steps

1. **Add Your Model**: Replace the placeholder TFLite model
2. **Test Scanning**: Capture/upload a plant image to test AI detection
3. **Customize**: Add more diseases, adjust UI colors, add features
4. **Deploy**: Build for production with `flutter build`

## 📱 Running on Different Platforms

### Android
```bash
flutter build apk --release        # Build APK
flutter build appbundle --release  # Build App Bundle for Play Store
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 📄 License

Your AI-powered plant health companion.
© 2024 LeaFruit GreenEye
