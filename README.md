
# Task Manager App

A modern, feature-rich Flutter task management application built with Firebase backend and Material Design 3 UI. Stay organized with intuitive task tracking, status management, and daily motivational quotes.

# Demo video
https://github.com/user-attachments/assets/24f41ce3-5dd2-4508-960f-da16cbdcd019

## ✨ Features

- **🔐 User Authentication**
  - Email/password signup and login
  - Secure authentication with Firebase Auth
  - Password reset functionality
  - Automatic session management

- **📋 Task Management**
  - Create, read, update, and delete tasks
  - Set task status: Pending, In Progress, or Completed
  - Mark tasks as complete with checkbox
  - Real-time task synchronization with Firestore
  - Task date and time scheduling
  - Quick status dropdown on each task card

- **📊 Dashboard**
  - Live task summary showing total, completed, and pending counts
  - Beautiful gradient header with user greeting
  - Status-based color coding (green for completed, orange for in-progress, blue for pending)
  - One-click status dropdown on each task card for quick updates

- **💡 Daily Quotes**
  - Fetch random motivational quotes
  - Refresh quotes anytime
  - Display quote with author attribution
  - Integrated into dashboard for daily inspiration

- **🎨 Modern UI**
  - Material Design 3 components
  - Responsive card-based layout
  - Smooth animations and transitions
  - Gradient backgrounds and modern color scheme

## 🛠️ Tech Stack

| Layer | Technology |
|-------|------------|
| **Frontend** | Flutter (Dart) |
| **Backend** | Firebase (Auth + Firestore) |
| **State Management** | Provider |
| **REST API** | DummyJSON (quotes) |
| **Build** | Android (APK) |

## 📦 Dependencies

```yaml
- firebase_core: Core Firebase functionality
- firebase_auth: User authentication
- cloud_firestore: Real-time database
- provider: State management
- http: HTTP requests for quotes
- intl: Date/time formatting
```

## 🚀 Quick Start

### Prerequisites
- Flutter SDK installed
- Firebase project created
- Android emulator or physical device
- Text editor or IDE (VS Code, Android Studio)

### Installation

1. **Setup Flutter Project**
   ```bash
   cd c:\Users\Lenovo\task_management\task_manager_app
   flutter pub get
   ```

2. **Configure Firebase**
   - Create Firebase project
   - Enable Email/Password authentication
   - Create Firestore database
   - Download google-services.json
   - Place in android/app/google-services.json
   - Update lib/firebase_options.dart with your credentials

3. **Run the App**
   ```bash
   flutter run
   ```

4. **Test the App**
   - Sign up with test email
   - Create and manage tasks
   - Change task status with dropdown menu
   - View daily quotes
   - Logout

---

## ✅ What's Complete (12 Files)

### Core Files
- ✅ `main.dart` - App initialization with Firebase and Provider
- ✅ `firebase_options.dart` - Firebase configuration template

### Models (2)
- ✅ `task.dart` - Task with Firestore serialization
- ✅ `quote.dart` - Quote with JSON deserialization

### Services (3)
- ✅ `auth_service.dart` - Firebase Auth (signup, login, logout, reset)
- ✅ `firestore_service.dart` - CRUD operations for tasks
- ✅ `quote_service.dart` - REST API client for quotes

### Screens (5)
- ✅ `login_screen.dart` - Login with email/password
- ✅ `signup_screen.dart` - Registration with validation
- ✅ `home_screen.dart` - Dashboard with live task counts and status dropdown
- ✅ `add_task_screen.dart` - Create new tasks
- ✅ `edit_task_screen.dart` - Update task details

---

## 📂 Project Structure

```
task_manager_app/
├── lib/
│   ├── main.dart                    # App initialization & routing
│   ├── firebase_options.dart        # Firebase config (Android)
│   │
│   ├── models/
│   │   ├── task.dart                # Task model + Firestore methods
│   │   └── quote.dart               # Quote model + JSON parsing
│   │
│   ├── services/
│   │   ├── auth_service.dart        # Firebase Auth (signup, login, logout)
│   │   ├── firestore_service.dart   # CRUD for tasks (add, get, update, delete)
│   │   └── quote_service.dart       # REST API for random quotes
│   │
│   └── screens/
│       ├── auth/
│       │   ├── login_screen.dart    # Email/password login
│       │   └── signup_screen.dart   # Account registration
│       │
│       └── home/
│           ├── home_screen.dart     # Dashboard (tasks + quotes + metrics)
│           ├── add_task_screen.dart # Add task form
│           └── edit_task_screen.dart # Edit task form
│
├── android/
│   ├── app/
│   │   ├── google-services.json     # Firebase config (download from console)
│   │   └── build.gradle.kts         # App-level Gradle config
│   │
│   ├── settings.gradle.kts          # Gradle plugin management
│   └── build.gradle.kts             # Root Gradle config
│
├── pubspec.yaml                     # Flutter dependencies
└── README.md                        # App documentation
```

---

## 🔐 Authentication

### Flow
```
User → Sign Up/Login → Firebase Auth → authStateChanges Stream
                                              ↓
                                    ├─ Authenticated → HomeScreen
                                    └─ Not Auth → LoginScreen
```

### Methods
- `signUp(email, password)` - Create new account
- `signIn(email, password)` - Login to account
- `signOut()` - Logout
- `resetPassword(email)` - Password recovery
- `authStateChanges()` - Listen to auth changes

---

## 💾 Task Management

### Data Model
```dart
Task {
  id: String              # Unique task ID
  title: String           # Task name
  description: String     # Task details
  date: DateTime          # Due date + time
  status: String          # "Pending", "In Progress", "Completed"
  isCompleted: bool       # Checkbox state (syncs with status)
  userId: String          # Owner's UID
}
```

### Firestore Collection Path
```
users/{userId}/tasks/{taskId}
```

### Operations
- **Create**: `addTask(userId, title, description, date, status)`
- **Read**: `getTasks(userId)` - Returns Stream<List<Task>>
- **Update**: `updateTask(userId, taskId, title, description, date, status, isCompleted)`
- **Delete**: `deleteTask(userId, taskId)`
- **Toggle**: `toggleTaskCompletion(userId, taskId, isCompleted)`

---

## 🎯 Home Dashboard

### Header Metrics
- **Total**: Count of all tasks
- **Completed**: Tasks with status = "Completed"
- **Pending**: Tasks with status ≠ "Completed"

### Task Card
- Title (with strikethrough if completed)
- Description (2-line preview)
- Date/time
- Checkbox to mark complete
- **Status dropdown** - Tap to change status instantly
- Popup menu (Edit/Delete)

### Quote Card
- Daily motivational quote
- Author attribution
- Refresh button for new quote

---

## 📡 Quote API

### Provider
DummyJSON (https://dummyjson.com/quotes/random)

### Endpoint
```
GET /quotes/random?limit=1
```

### Response
```json
[
  {
    "id": 1,
    "quote": "The only way to do great work is to love what you do.",
    "author": "Steve Jobs"
  }
]
```

### Methods
- `getRandomQuote()` - Single random quote
- `getRandomQuotes(limit, maxLength, minLength, tags, author)` - Multiple quotes with filters
- `getRandomQuoteByTag(tag)` - Quotes matching a tag

---

## 🎨 UI Components

### Colors
- **Primary**: Blue (auth, add button, metrics)
- **Success**: Green (completed status)
- **Warning**: Orange (in-progress status)
- **Background**: Light blue-gray (#F4F7FB)

### Typography
- **Headline**: 32px, weight 800 (app title)
- **Title Large**: 22px, weight 800 (section titles)
- **Title Medium**: 16px, weight 800 (task title)
- **Body**: 14px, weight 400 (descriptions)

### Spacing
- Small: 8px
- Medium: 16px
- Large: 24px
- XL: 32px

---

## 🔧 Configuration

### Firebase Setup
1. Go to https://console.firebase.google.com
2. Create new project
3. Register Android app (package: `com.example.task_manager_app`)
4. Download `google-services.json`
5. Place in `android/app/google-services.json`
6. Enable Email/Password auth in Auth section
7. Create Firestore database in production mode
8. Set security rules:
   ```javascript
   match /users/{userId} {
     allow read, write: if request.auth.uid == userId;
   }
   ```

### Update firebase_options.dart
```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_API_KEY',
  appId: '1:YOUR_SENDER_ID:android:YOUR_APP_ID',
  messagingSenderId: 'YOUR_SENDER_ID',
  projectId: 'your-project-id',
  storageBucket: 'your-project-id.appspot.com',
);
```

---

## 🚀 Build & Run

### Development
```bash
# Get dependencies
flutter pub get

# Run on emulator
flutter run

# Run on specific device
flutter run -d <device-id>

# Run in verbose mode (debugging)
flutter run -v
```

### Production
```bash
# Build APK
flutter build apk --release

# Output location
# build/app/outputs/flutter-apk/app-release.apk

# Build APK split by ABI (smaller file size)
flutter build apk --release --split-per-abi
```

### Analysis
```bash
# Check code
flutter analyze

# Format code
dart format lib/

# Run tests
flutter test
```

---

## 📱 User Walkthrough

### 1. Sign Up
- Tap "Sign Up" link
- Enter email
- Enter password
- Confirm password
- Tap "Register"
- Auto-login and navigate to Home

### 2. Create Task
- Tap "Add Task" button (bottom-right)
- Fill Title and Description
- Select Status (Pending/In Progress/Completed)
- Pick date using date picker
- Pick time using time picker
- Tap "Save Task"

### 3. Manage Tasks
- **Checkbox**: Mark complete
- **Status Chip**: Tap to change status
- **Task Card**: Tap to edit
- **Menu (⋮)**: Delete option

### 4. Refresh Quote
- Tap refresh icon in quote card
- Fetches new random quote

### 5. Logout
- Tap logout icon (top-right)
- Confirm logout
- Return to login screen

---




## 🎯 Features Checklist

- [x] User Authentication (signup/login/logout)
- [x] Real-time Task Management (CRUD)
- [x] Task Status System (Pending/In Progress/Completed)
- [x] Completion Checkbox
- [x] Task Date/Time Scheduling
- [x] Live Task Metrics (Total/Completed/Pending)
- [x] Status Dropdown Menu on Cards
- [x] Motivational Quotes Integration
- [x] REST API Integration (DummyJSON)
- [x] Material Design 3 UI
- [x] Error Handling & Validation
- [x] Loading States & Indicators

---

## 📝 Security

- ✅ Firebase Auth for secure login
- ✅ User ID-based data isolation
- ✅ Firestore security rules
- ✅ Input validation on all forms
- ✅ Password confirmation on signup
- ✅ Logout confirmation dialog
- ✅ Delete confirmation dialog

---

## 🤝 Code Architecture

```
Presentation Layer (Screens)
         ↓
State Management (Provider)
         ↓
Business Logic Layer (Services)
         ↓
Data Layer (Firebase + REST API)
```

### Separation of Concerns
- **Screens**: UI only
- **Services**: Business logic
- **Models**: Data structures
- **Firebase**: Backend services




