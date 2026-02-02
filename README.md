# QuotesApp

QuotesApp is a Flutter application designed to provide users with a collection of inspiring and motivational quotes. The app allows users to browse, save, and manage their favorite quotes. It also integrates Firebase for authentication and data management.

## Features

- **Browse Quotes**: Explore a wide range of motivational and inspiring quotes.
- **Save Favorites**: Mark quotes as favorites and access them easily.
- **User Authentication**: Sign in using Firebase Authentication with Google Sign-In.
- **Settings Page**: Customize app preferences.
- **Offline Support**: Cached images for a seamless experience.

## Dependencies

The app uses the following key dependencies:

- `firebase_core`: Core Firebase functionalities.
- `firebase_auth`: Firebase Authentication for user sign-in.
- `google_sign_in`: Google Sign-In integration.
- `provider`: State management solution.
- `cached_network_image`: Efficient image caching.
- `http`: HTTP requests for fetching data.

## Assets

- **Images**: Includes an image asset `images/boy.png`.
- **Fonts**: Custom fonts like Pacifico and Roboto are used to enhance the UI.

## Folder Structure

- `lib/`: Contains the main application code.
  - `pages/`: Includes different screens like Home, Sign-In, and Settings.
  - `providers/`: State management logic for quotes and favorites.
  - `models/`: Data models such as `QuoteModel`.
- `assets/`: Contains images and other static resources.
- `fonts/`: Custom fonts used in the app.

## Getting Started

1. Clone the repository.
2. Run `flutter pub get` to fetch dependencies.
3. Use `flutter run` to launch the app on a connected device.

## Firebase Setup

Ensure you have Firebase configured for your project. Add your `google-services.json` (for Android) and `GoogleService-Info.plist` (for iOS) files to the respective directories.

## Screenshots

Add screenshots of the app here to showcase its UI and features.
![alt text](<Screenshot (47).png>) ![alt text](<Screenshot (48).png>) ![alt text](<Screenshot (49).png>) ![alt text](<Screenshot (50).png>) ![alt text](<Screenshot (51).png>) new devs