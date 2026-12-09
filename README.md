# Tala

A Flutter app for meeting people through shared music taste and events, and for browsing and booking events.

The app has four tabs: **Home** (events feed), **Tala** (people matching you, as swipeable cards), **Chat**, and **Profile**. Firebase is the backend: Auth, Firestore, Storage, Realtime Database, Cloud Messaging and Cloud Functions. Stripe handles event payments.

The app is not published. The Android application id is still the Flutter default, `com.example.tala_app`.

## Features

### Accounts

- Register and sign in with email and password.
- Google sign-in.
- After registering, an email verification screen blocks the app until the address is verified. It re-checks every 3 seconds, resends with a growing cooldown, and stops after 5 resends. The file is called `otp_screen` but this is Firebase email verification, not an SMS code.
- Password reset by email.
- The splash screen decides where to go on launch: onboarding, login, profile setup, or home, based on whether the user is signed in and whether their profile is complete.

### Profile onboarding

Five screens, with the answers collected in one form cubit that is passed along the route chain:

1. Intro slides and a tags page.
2. Basic info: name, date of birth, gender, location, photo, bio.
3. Music preferences: genres, event types, favourite artists, usual venue, whether you like discovering new music.
4. Passions: gaming, dance, arts, nature, photography, concerts, travel, music.
5. Personality: how far you travel, who you go with, how you discover music, personality type.

On the last step the answers are turned into a paragraph of text, embedded, stored as a vector (see How matching works), the photo is uploaded, the profile is written to Firestore, and the user lands on Home.

### Matching

- The Tala tab shows other users as cards built from vector search results.
- Each swipe calls a server function that counts against a daily limit. When the limit is reached the function returns `permission-denied` and the app shows a "limit reached" dialog.
- Requesting a connection creates a `chats/{chatId}` document with status `Pending`. The other person can accept or reject, and chat opens after acceptance.

### Chat

- Text, image and voice messages, replies, a full-screen image viewer.
- Messages load 20 at a time with pagination, and are cached locally in Hive.
- Typing indicator (an `isTyping` map on the chat document) and online/offline presence (Realtime Database).
- Unread counts per chat.
- Push notifications for new messages, new connection requests, and accepted or rejected requests, plus an in-app notification inbox.
- Message reactions: the UI is wired to `chatview`, but the call that sends a reaction is commented out, so reactions do not send.

### Events

- Home lists events from Firestore where `status == 'active'`, with pull-to-refresh.
- Search filters the loaded list by event name or location, on the client.
- Favourites are stored on the device in Hive, not on the server.
- Event details show date, location, price, capacity and booked seats, then a booking flow: the app creates a booking through a server function, then opens the Stripe payment sheet. The Stripe publishable key is read from Firestore (`publisher_keys/stripe`, field `publishKey`).

## Architecture

Feature-first layout with three layers per feature:

- `data`: remote data sources (Firestore, Storage, Cloud Functions), repository implementations, models.
- `domain`: entities, params, repository contracts, and use cases extending `UseCase<Type, Param>`.
- `presentation`: Cubits and states, screens and widgets.

Details:

- State management: `flutter_bloc` (Cubit) with `dartz` `Either<Failure, T>` results folded into success and failure states. A few screens use local `setState`.
- Dependency injection: `get_it`, registered in `lib/core/utils/service_locator.dart`. Cubits are created per route.
- Routing: `go_router`, with every route declared in `lib/core/utils/routes.dart`.
- Localisation: `easy_localization`, English and German (`assets/translate/en.json`, `de.json`).
- Error handling: data sources throw, repositories convert exceptions into `AppFailure` (`lib/core/errors/failure.dart`), and cubits emit failure states that screens show as snackbars or dialogs.

`lib/` holds 349 Dart files, about 18.8k lines.

## How matching works

1. `buildUserProfileText` (`lib/core/model/build_user_profile_text.dart`) turns the onboarding answers into one paragraph: name, location, age, music taste, favourite artists, passions, travel and company preferences.
2. The app sends that text to a Firebase callable named `createEmbedding` in `us-central1`, and gets back a `List<double>` embedding. See `lib/feature/profile/data/data_source/profile_remote_data_source.dart`.
3. The vector is written with metadata through a second callable, `storeVector`, which receives `values`, `id` (the user's uid) and `metadata`. The metadata comes from `UserModel.toMapPinecone()` (`lib/core/model/user_model.dart`), which flattens name, gender, date of birth, location, passions, music and personality fields so they can be stored alongside the vector and used as filters.
4. On the Tala tab the app fetches the current user's vector (`getUserVector`) and queries for similar users (`queryMatches`) using a slightly noised copy of that vector, where every component gets a random value below 0.001 added (`AppConstant.addNoise`). The query also carries the interest filter, ids to exclude, and the user's gender. Matches are shuffled on the client so the order is not the raw similarity order, and each match's metadata becomes a card.
5. Sending a message and swiping each call a server function (`checkAndConsumeMessage`, `checkAndConsumeScroll`) that enforces the daily limits.

The OpenAI and Pinecone calls are made by the server, not by the app, and no OpenAI or Pinecone package is used: they are plain HTTPS calls to the REST APIs. The endpoints and request shapes from the earlier version that called them straight from the app are still in the repository:

- OpenAI embeddings: `POST https://api.openai.com/v1/embeddings` with `{"model": "text-embedding-3-small", "input": prompt}`, reading `data[0].embedding` (`lib/core/network/dio_end_piont.dart`).
- Pinecone index `user-matching-imfi51t.svc.aped-4627-b74a.pinecone.io`:
  - `POST /vectors/upsert` with `{"vectors": [{"id", "values", "metadata"}], "namespace": "match_user"}`
  - `POST /query` with `{"vector", "topK": 15, "includeMetadata": true, "filter": {"passions": {"$eq": ...}, "uid": {"$nin": [...]}, "profile_gender": {"$ne": ...}}, "namespace": "match_user"}`
  - `POST /vectors/fetch` with `{"ids": [...], "includeValues": true, "includeMetadata": true}`
- Namespace constant: `AppConstant.kPineconeNameSpaceMatchUser = 'match_user'` (`lib/core/utils/constants.dart`).

Those direct calls are now commented out in the client and replaced by the callables above. The commented code is still visible in `profile_remote_data_source.dart` and `dating_remote_data_source.dart`.

## How to run

Requirements:

- Flutter with Dart 3.8 or newer (`environment: sdk: ^3.8.0` in `pubspec.yaml`). Flutter 3.32 shipped with Dart 3.8.
- A Firebase project, and the Firebase CLI (`npm i -g firebase-tools`).

Steps:

1. `flutter pub get`
2. Firebase config for the existing project `tala-app-e8f0e` is committed: `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`, `lib/firebase_options.dart`. To run against your own project, run `flutterfire configure` and replace those three files.
3. In the Firebase console, enable Authentication (Email/Password and Google), Cloud Firestore, Storage, Realtime Database, and Cloud Messaging.
4. Deploy the functions: `cd functions && npm install && cd .. && firebase deploy --only functions`. The functions in this repo only send push notifications (see Current status).
5. The app calls Cloud Functions in `us-central1`. These callables have to exist in the project for the app to work end to end: `createEmbedding`, `storeVector`, `getUserVector`, `queryMatches`, `checkAndConsumeScroll`, `checkAndConsumeMessage`, `createEventBooking`, `createEventBookingCheckout`.
6. Keys: no OpenAI, Pinecone or Stripe secret is in the app code. The Stripe publishable key is read at runtime from Firestore. The OpenAI and Pinecone keys belong to the functions' environment.
7. `flutter run`

Platform settings: Android `minSdk` 23, application id `com.example.tala_app`; iOS bundle id `com.example.talaApp`. Change both before publishing.

Firestore and Realtime Database paths used by the app:

- `users/{uid}`: profile, passions, music, personality, `usage`, `fcmTokens`.
- `chats/{chatId}`: `members`, `names`, `photos`, `status` (`Pending`, `Accepted`, `Rejected`), `isConnection`, `lastMessage`, `unreadCounts`, `isTyping`, `updatedAt`. The chat id is the two uids sorted and joined with `_`.
- `chats/{chatId}/messages/{messageId}`: message body, type (text, image, voice), reply, timestamps.
- `users/{uid}/notifications/{id}`: in-app notification inbox.
- `events/{eventId}`: `name`, `location`, `image`, `price`, `capacity`, `bookedSeats`, `dateTime`, `bookingEndAt`, `status`.
- `app_content/privacy_policy`, `app_content/terms_conditions`: legal text shown in the app.
- Realtime Database `status/{uid}`: online/offline presence with `onDisconnect` handling.

## Current status

Working against the existing Firebase project: onboarding, embedding and vector storage, matching cards, connection requests, chat with text, image and voice messages, event list and search, event details, booking and Stripe payment.

Unfinished or missing:

- The Cloud Functions source in this repo is only the notification triggers (`functions/index.js`: new message, new request, request accepted or rejected). The functions the app calls for embeddings, vector search, usage limits, bookings and payments are not in this repository.
- Editing the profile after signup updates Firestore but does not regenerate the embedding, so the stored vector keeps the values from signup.
- Message reactions are wired in the UI but the send call is commented out.
- `Endpoints.baseUrl` is empty, and `DioHelper` is initialised in `main.dart` but no longer used by the matching code, since the direct calls are commented out.
- Some placeholder images are hot-linked from stock photo sites, and some strings are hard-coded in English instead of using the translation files.
- `test/widget_test.dart` is still the generated counter test from `flutter create` and does not test the app.
- Only Android and iOS are configured. `firebase_options.dart` throws on web, desktop and macOS.
- Android application id and iOS bundle id are the Flutter defaults.

## History

Started June 2025, last commit May 2026. Contributors: Islam Ramadan and KiiYou.
