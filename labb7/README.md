# Lab 7: Working with APIs and Networking

## Author
Abdusamad Nigmatov (220063)

## Project Structure
```
lab-7/
├── lib/
│   └── main.dart          # Main application file with all tasks
├── pubspec.yaml           # Dependencies configuration
└── README.md              # This file
```

## Dependencies
- `http: ^1.1.0` - For making HTTP requests

## Tasks Implementation

### Part A: Basic API Requests (Optional)
- ✅ **Task 1**: Flutter project created with http package
- ✅ **Task 2**: GET request to jsonplaceholder.typicode.com/posts with console output
- ✅ **Task 3**: JSON decoding and printing first post's title
- ✅ **Task 4**: Display all post titles in a ListView

### Part B: Loading & Error Handling (20 points)
- ✅ **Task 5**: CircularProgressIndicator while loading
- ✅ **Task 6**: Error message with Retry button

### Part C: Navigation & Details (25 points)
- ✅ **Task 7**: Navigate to details screen on tap, showing title and body
- ✅ **Task 8**: Back button on details screen

### Part D: POST Request (25 points)
- ✅ **Task 9**: Create post screen with title and body TextFields, POST to reqres.in/api/posts
- ✅ **Task 10**: Success SnackBar after submission

### Part E: Currency API (CBU.uz) (30 points)
- ✅ **Task 11**: 
  - TextField for date (YYYY-MM-DD)
  - TextField for currency code (USD, RUB, EUR, or all)
  - Fetch Rates button
  - Display results in ListView with currency name, code, and rate

## How to Run

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Features

- **Home Screen**: Navigation hub to access all parts
- **Posts Screen**: 
  - Fetches posts from JSONPlaceholder API
  - Shows loading indicator
  - Error handling with retry
  - Tap to view details
  - Floating action button to create new post
- **Post Details Screen**: Shows full post information
- **Create Post Screen**: Form to submit new posts
- **Currency Screen**: Fetch and display currency rates from CBU.uz API

## API Endpoints Used

1. **JSONPlaceholder**:
   - GET: `https://jsonplaceholder.typicode.com/posts`

2. **ReqRes**:
   - POST: `https://reqres.in/api/posts`

3. **Central Bank of Uzbekistan (CBU)**:
   - Base: `https://cbu.uz/ru/arkhiv-kursov-valyut/json/`
   - All currencies today: `{baseUrl}`
   - All currencies for date: `{baseUrl}all/{date}/`
   - Specific currency for date: `{baseUrl}{code}/{date}/`

