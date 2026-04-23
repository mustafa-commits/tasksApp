# TaskFlow - Daily Task Management App

## Productive Clarity for your Daily Life

A beautiful, feature-rich Flutter task management application designed to help you stay organized and productive.

## Features

### Core Functionality
- **Task Management**: Create, edit, delete, and complete tasks with ease
- **Priority Levels**: Mark tasks as Low, Medium, High, or Urgent with visual indicators
- **Categories**: Organize tasks into customizable, color-coded categories (Work, Personal, Health, Shopping, Study, Finance)
- **Recurring Tasks**: Set up daily, weekly, monthly, or yearly recurring tasks
- **Due Dates & Times**: Schedule tasks with specific deadlines

### Smart Reminders
- **Time-Based Triggers**: Traditional scheduled notifications
- **Location-Based Triggers**: Get reminded when entering/leaving specific locations
- **Context-Aware Triggers**: Reminders based on digital contexts

### Insights & Analytics
- **Completion Rate Dashboard**: Visual representation of your productivity
- **Weekly Progress Charts**: Track your task completion over the week
- **Category Distribution**: See how tasks are distributed across categories
- **Streak Tracking**: Monitor your daily completion streaks

### Gamification
- **Achievements System**: Unlock badges for milestones like:
  - Week Warrior (7-day streak)
  - Monthly Master (30-day streak)
  - Task Master (100 tasks completed)
  - Early Bird (Complete tasks before deadline)
  - Category Explorer (Use all categories)

### Design Features
- **Modern UI**: Clean, minimal design with soft colors and rounded corners
- **Manrope Font**: Modern, highly readable typography
- **RTL Support**: Full Arabic language support with right-to-left layout
- **Responsive**: Mobile-first design optimized for thumb interaction

## Project Structure

```
taskflow/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/
│   │   ├── task.dart            # Task data model
│   │   ├── category.dart        # Category data model
│   │   └── achievement.dart     # Achievement & stats models
│   ├── providers/
│   │   └── task_provider.dart   # State management
│   ├── screens/
│   │   ├── home_screen.dart     # Main task list view
│   │   ├── insights_screen.dart # Analytics dashboard
│   │   ├── achievements_screen.dart # Achievements view
│   │   └── categories_screen.dart # Categories management
│   ├── widgets/
│   │   └── task_tile.dart       # Reusable task card widget
│   └── utils/
│       ├── app_theme.dart       # Theme configuration
│       └── app_routes.dart      # Navigation routes
├── assets/
│   ├── fonts/                   # Manrope font files
│   └── images/                  # App images and icons
└── pubspec.yaml                 # Dependencies configuration
```

## Getting Started

### Prerequisites
- Flutter SDK (version 3.5.0 or higher)
- Dart SDK
- Android Studio / VS Code
- iOS Xcode (for iOS development)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd taskflow
```

2. Install dependencies:
```bash
flutter pub get
```

3. Add Manrope font files to `assets/fonts/`:
   - Download from: https://fonts.google.com/specimen/Manrope
   - Place `Manrope-Regular.ttf`, `Manrope-Bold.ttf`, and `Manrope-SemiBold.ttf` in the folder

4. Run the app:
```bash
flutter run
```

## Dependencies

- **provider**: State management
- **hive** & **hive_flutter**: Local database storage
- **fl_chart**: Beautiful charts for analytics
- **geolocator**: Location services for smart reminders
- **permission_handler**: Handle runtime permissions
- **flutter_local_notifications**: Push notifications
- **intl**: Internationalization and date formatting
- **flutter_staggered_animations**: Smooth list animations

## Configuration

### Arabic Language Support
To enable RTL (Right-to-Left) layout for Arabic:

1. In `lib/main.dart`, change:
```dart
textDirection: TextDirection.ltr, // Change to:
textDirection: TextDirection.rtl,
```

2. Add Arabic translations (not included in this version)

### Notifications Setup

#### Android
Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
<uses-permission android:name="android.permission.VIBRATE"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

#### iOS
Add to `ios/Runner/Info.plist`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location for location-based reminders</string>
<key>UIBackgroundModes</key>
<array>
    <string>fetch</string>
    <string>remote-notification</string>
</array>
```

## Future Enhancements

- [ ] Full Hive integration for persistent storage
- [ ] Complete add/edit task forms
- [ ] Task detail screen
- [ ] Search and filter functionality
- [ ] Task sharing
- [ ] Cloud sync
- [ ] Widget support
- [ ] Dark mode
- [ ] Multiple language support
- [ ] Email/password authentication
- [ ] Integration with calendar apps

## Screenshots

*(Add screenshots here once the app is running)*

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License.

## Support

For issues and feature requests, please create an issue in the repository.

---

**Built with ❤️ using Flutter**
