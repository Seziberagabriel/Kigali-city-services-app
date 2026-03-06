# Kigali City Services App

A Flutter application demonstrating Firebase Authentication and Cloud Firestore
integration with a clean Riverpod-based architecture. Users can sign up,
log in, and manage service/place listings (create, edit, delete) then view
and search/filter them on a map with navigation support.

---

## 🔧 Features

1. **User authentication flow** (email/password sign-up, login, logout, email
   verification).
2. **Create/Edit/Delete listings** stored in Firestore under a `listings`
   collection. Each listing has a name, category, address, contact number,
   description, latitude/longitude, owner UID and timestamp.
3. **Search & filtering** over available listings with real-time updates.
4. **Listing detail page** showing information and embedded Google Map with a
   marker.
5. **Map integration** displaying location and a button that launches
directions in Google Maps.
6. Clean state management using **Riverpod** providers for auth, listings and
   search/filter logic.
7. Firebase console visibility for monitored real-time changes (useful for
demo video).

---

## 🗂 Firestore Database Structure

- **Collection:** `listings`
  - **Document fields:**
    - `id` (string) – document ID
    - `name` (string)
    - `category` (string)
    - `address` (string)
    - `contactNumber` (string)
    - `description` (string)
    - `latitude` (double)
    - `longitude` (double)
    - `ownerId` (string) – UID of the user who created the listing
    - `createdAt` (Timestamp)
    - `updatedAt` (Timestamp)

Authentication is managed by Firebase Authentication (Email/Password).

---

## 🏗 Architecture & State Management

- **`services/`** – contains wrappers around Firebase (e.g. `AuthService`,
  `ListingService`) that perform CRUD operations and expose streams.
- **`providers/`** – Riverpod providers:
  - `authStateProvider` watches Firebase auth state
  - `listingServiceProvider` exposes the listing service instance
  - `listingsStreamProvider` and `filteredListingsProvider` handle the list
    data and apply search filters
  - `searchProvider` & `filterProvider` track the current query/category
- **`models/`** – data classes such as `Listing` and `UserProfile`.
- **`screens/`** – UI pages for authentication, listing management, map,
  details, etc.
- **`widgets/`** – reusable components like `ListingTile` and `SearchBar`.

The `AuthGate` in `main.dart` routes users to either the login/signup flow or
straight into the app depending on their authentication state.

---

## 🚀 Running the App

Prerequisites:
- Flutter SDK installed and added to PATH
- Android SDK / emulator configured (or a physical device)
- A Firebase project with Authentication (Email/Password) and Firestore
  enabled.

1. Clone the repository:
   ```bash
   git clone <your-repo-url>
   cd kigalicityservicesapp
   ```
2. Add your `google-services.json` (Android) and/or `GoogleService-Info.plist`
   (iOS) obtained from the Firebase console.
3. Run pub get:
   ```bash
   flutter pub get
   ```
4. Start an emulator (Pixel 5 example):
   ```bash
   flutter emulators --launch Pixel_5
   flutter devices   # ensure emulator appears (emulator-5554)
   ```
5. Launch the app:
   ```bash
   flutter run -d emulator-5554
   ```
   or simply `flutter run` if only the mobile emulator is connected.
