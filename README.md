# Very Good Coffee

Very Good Coffee is a Flutter showcase app that fetches random coffee photos, lets you favorite them for offline access and browse everything in a simple gallery.

## Project Structure
- `lib/random_coffee_image` home page for the app that loads new coffee images.
- `lib/favorite_button` favorite button widget that reacts to changes in saved pictures.
- `lib/favorites_gallery` grid gallery that loads all saved coffee images.
- `packages/data_sources/remote_coffee_image_api/` HTTP client responsible for talking to the public coffee image API.
- `packages/data_sources/sqflite_database/` SQFLite wrapper and schema metadata.
- `packages/repositories/remote_coffee_image_repository/` repository that exposes a simple `fetchRandomCoffeeImageUrl` API to the app.
- `packages/repositories/local_coffee_image_repository/` persists favorites locally and handles image downloads to disk.

## Available Features
- Load random coffee photos.
- Favorite toggling that stores images locally.
- Favorites gallery with grid layout and delete support.
- Offline gallery access because files are saved on disk.

## Run the App
- Install Flutter (3.24+ recommended) and run `flutter pub get`.
- Launch a flavor with one of these commands: `flutter run --flavor development --target lib/main_development.dart`, `flutter run --flavor staging --target lib/main_staging.dart`, or `flutter run --flavor production --target lib/main.dart`.
- Execute the automated test suite with `very_good test --coverage`.
