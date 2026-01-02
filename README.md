# AI Chat App

A Flutter mobile application where users can log in using Firebase Authentication and chat with an AI assistant powered by Google Gemini. All chat messages are stored in Firebase Firestore.

## Features

### User Authentication (Firebase)
- ✅ Email & Password Login
- ✅ User Registration
- ✅ Logout functionality
- ✅ User data stored in Firestore
- ✅ Form validation

### Profile Screen
- ✅ Display user information:
  - Name
  - Email
  - Account creation date
- ✅ Edit user details

### AI Chat Feature
- ✅ Clean chat interface with:
  - User messages (right aligned)
  - AI messages (left aligned)
- ✅ Send user messages to Gemini AI API
- ✅ Show time below each message (HH:MM AM/PM)
- ✅ Display AI response
- ✅ Save chat history in Firestore

### Chat History
- ✅ Store messages with:
  - userId
  - message
  - sender (user / AI)
  - timestamp
- ✅ Load previous chats when user logs in
- ✅ Clear chat history button

## Setup Instructions

### 1. Prerequisites

- Flutter SDK (3.10.4 or higher)
- Dart SDK
- Firebase account
- Google Gemini API key

### 2. Firebase Setup

1. **Create a Firebase Project**
   - Go to [Firebase Console](https://console.firebase.google.com/)
   - Click "Add project" and follow the setup wizard

2. **Add Firebase to Flutter**

   **Option 1: Using FlutterFire CLI (Recommended)**
   - Install FlutterFire CLI: `dart pub global activate flutterfire_cli`
   - Run: `flutterfire configure`
   - Select your Firebase project and platforms (Android, iOS, etc.)
   - This will generate `firebase_options.dart` automatically
   - Update `lib/main.dart` to use the generated options:
     ```dart
     import 'firebase_options.dart';
     // In main():
     await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
     ```

   **Option 2: Manual Configuration**
   - For Android: Download `google-services.json` from Firebase Console and place it in `android/app/`
   - For iOS: Download `GoogleService-Info.plist` from Firebase Console and place it in `ios/Runner/`
   - The app will work with the default `Firebase.initializeApp()` call

3. **Enable Authentication**
   - In Firebase Console, go to Authentication > Sign-in method
   - Enable "Email/Password" provider

4. **Set up Firestore**
   - In Firebase Console, go to Firestore Database
   - Click "Create database"
   - Start in test mode (or set up security rules as needed)
   - The app will automatically create the required collections (`users` and `chats`)

5. **Firestore Security Rules** (Recommended)
   ```javascript
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       // Users collection - users can read/write their own data
       match /users/{userId} {
         allow read, write: if request.auth != null && request.auth.uid == userId;
       }
       
       // Chats collection - users can read/write their own messages
       match /chats/{chatId} {
         allow read, write: if request.auth != null && resource.data.userId == request.auth.uid;
         allow create: if request.auth != null && request.resource.data.userId == request.auth.uid;
       }
     }
   }
   ```

6. **Create Firestore Index** (Required for chat queries)
   - Firebase Console > Firestore Database > Indexes
   - Create a composite index:
     - Collection: `chats`
     - Fields:
       - `userId` (Ascending)
       - `timestamp` (Ascending)
   - Or the app will prompt you with a link when you first run it

### 3. Gemini API Setup

1. **Get Gemini API Key**
   - Go to [Google AI Studio](https://makersuite.google.com/app/apikey)
   - Sign in with your Google account
   - Click "Create API Key"
   - Copy your API key

2. **Configure API Key**
   - Open `lib/config/app_config.dart`
   - Replace `YOUR_GEMINI_API_KEY_HERE` with your actual API key:
   ```dart
   static const String geminiApiKey = 'your-actual-api-key-here';
   ```

   **Note:** For production apps, consider using environment variables or secure storage instead of hardcoding the API key.

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── config/
│   └── app_config.dart          # Configuration (API keys)
├── models/
│   ├── user_model.dart          # User data model
│   └── chat_message_model.dart  # Chat message model
├── screens/
│   ├── login_screen.dart        # Login screen
│   ├── register_screen.dart     # Registration screen
│   ├── chat_screen.dart         # Main chat interface
│   └── profile_screen.dart      # User profile screen
├── services/
│   ├── auth_service.dart        # Firebase Authentication service
│   ├── chat_service.dart        # Firestore chat service
│   └── gemini_service.dart      # Gemini AI service
└── main.dart                    # App entry point
```

## Application Flow

1. User opens app
2. Login / Register using Firebase
3. Chat screen appears
4. User sends message
5. AI replies (via Gemini API)
6. Messages saved in Firestore

## Dependencies

- `firebase_core`: Firebase core functionality
- `firebase_auth`: Firebase Authentication
- `cloud_firestore`: Firebase Firestore database
- `google_generative_ai`: Google Gemini AI integration
- `provider`: State management (optional, for future enhancements)
- `intl`: Date/time formatting

## Troubleshooting

### Firebase Connection Issues
- Ensure `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) is properly configured
- Check that Firebase is initialized in `main.dart`

### Firestore Query Errors
- Make sure you've created the composite index for the `chats` collection
- Check Firestore security rules allow read/write access

### Gemini API Errors
- Verify your API key is correct in `lib/config/app_config.dart`
- Check your API key has proper permissions in Google AI Studio
- Ensure you have internet connectivity

### Build Errors
- Run `flutter clean` and `flutter pub get`
- Ensure all Firebase configuration files are in place
- Check that your Flutter SDK version is compatible

## License

This project is provided as-is for educational purposes.
