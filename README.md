# Movie Recommender

A visually engaging Flutter application that provides movie recommendations based on user search queries. The app features a modern, dark-themed UI with smooth animations and interactive elements.

## Features

-   **Smart Search**: Type a movie title to get instant recommendations.
-   **Visual Recommendations**: View results in a clean grid layout with movie posters and titles.
-   **Dark Mode UI**: Sleek, eye-friendly interface designed for an immersive experience.
-   **Smooth Animations**: Enjoy fluid transitions and animated headers.
-   **Autocomplete**: (Backend supported) Suggestions as you type.

## Tech Stack

-   **Frontend**: Flutter (Dart)
-   **Networking**: `http` package for API calls
-   **Backend**: Python/FastAPI (presumed based on endpoints)
-   **Design**: Custom dark theme, transparent sliver app bars, and responsive grids.

## Prerequisites

> [!IMPORTANT]
> **Backend Connectivity**: This application requires a backend server running locally to fetch movie data and recommendations.
>
> By default, the app is configured to connect to: `http://172.20.10.7:8000`
>
> You **MUST** update the `baseUrl` in `lib/services/api_service.dart` to match your backend's IP address or hostname if it differs.

## Getting Started

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/yourusername/test_android.git
    cd test_android
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Configure Backend URL**:
    Open `lib/services/api_service.dart` and update the `baseUrl` constant:
    ```dart
    static const String baseUrl = "http://YOUR_BACKEND_IP:8000";
    ```

4.  **Run the App**:
    ```bash
    flutter run
    ```

## Project Structure

```
lib/
├── models/         # Data models (e.g., Movie)
├── screens/        # Main UI screens (e.g., HomeScreen)
├── services/       # API handling (ApiService)
├── theme/          # App theming and styling
├── widgets/        # Reusable UI components
└── main.dart       # App entry point
```

## Contributing

Contributions are welcome! Please open an issue or submit a pull request for any improvements or bug fixes.
