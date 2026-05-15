# Camera-First Expense Tracker

A Flutter + Node.js assessment project where the camera/gallery is the primary way to log expenses. Users can capture receipts, add amount/category/date/note, save locally, sync to backend, view details, zoom images, search, and delete expenses.

## Assessment Coverage

- Camera/gallery-first expense capture
- Receipt image preview before saving
- Amount, category, note, and editable date fields
- Scrollable expense feed
- Expense detail page
- Local persistence using Hive
- Sync-ready backend integration
- JWT authentication
- REST API with controllers, services, models, routes, middleware
- Cloudinary image storage
- Delete confirmation
- Bonus: summary cards, search, pinch-to-zoom

## Tech Stack

### Flutter
- Flutter
- Provider
- Hive / Hive Flutter
- Dio
- Image Picker
- Shared Preferences
- Photo View
- Cached Network Image

### Backend
- Node.js
- Express.js
- MongoDB Atlas
- Mongoose
- JWT
- Bcrypt
- Multer
- Cloudinary

## Folder Structure

```txt
camera_expense_tracker/
├── backend/
│   ├── config/
│   ├── controllers/
│   ├── middleware/
│   ├── models/
│   ├── routes/
│   ├── services/
│   ├── package.json
│   └── server.js
│
└── flutter_app/
    ├── lib/
    │   ├── local_db/
    │   ├── models/
    │   ├── providers/
    │   ├── screens/
    │   ├── services/
    │   └── main.dart
    └── pubspec.yaml
```

## Backend Setup

```bash
cd backend
npm install
cp .env.example .env
```

Update `.env`:

```env
PORT=5000
MONGO_URI=your_mongodb_atlas_url
JWT_SECRET=your_secret_key
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

Run backend:

```bash
npm run dev
```

Base URL:

```txt
http://localhost:5000
```

## Backend APIs

### Signup

```http
POST /auth/signup
```

Body:

```json
{
  "name": "Kunal",
  "email": "kunal@example.com",
  "password": "123456"
}
```

### Login

```http
POST /auth/login
```

Body:

```json
{
  "email": "kunal@example.com",
  "password": "123456"
}
```

### Create Expense

```http
POST /expenses
Authorization: Bearer <token>
Content-Type: multipart/form-data
```

Fields:

```txt
amount: 250
category: Food
note: Lunch
date: 2026-05-15T10:00:00.000Z
image: receipt.jpg
```

### Get Expenses

```http
GET /expenses
Authorization: Bearer <token>
```

### Delete Expense

```http
DELETE /expenses/:id
Authorization: Bearer <token>
```

## Flutter Setup

```bash
cd flutter_app
flutter pub get
flutter run
```

### Backend URL Setup

In:

```txt
lib/services/api_service.dart
```

Default URL is:

```dart
static const String baseUrl = 'http://10.0.2.2:5000';
```

Use this for Android emulator. If using a physical phone, replace it with your laptop IP address, for example:

```dart
static const String baseUrl = 'http://192.168.1.5:5000';
```

## Build APK

```bash
cd flutter_app
flutter build apk --release
```

APK path:

```txt
build/app/outputs/flutter-apk/app-release.apk
```

## Demo Recording Checklist

Show these in the screen recording:

1. Signup/Login
2. Add receipt using camera or gallery
3. Fill amount, category, note, and date
4. Save expense
5. Show expense in list
6. Open detail screen and zoom image
7. Search/filter expense
8. Delete with confirmation
9. Sync by refreshing

## Notes

This project intentionally does not include OCR or AI-based receipt scanning because the assessment asks for camera-first expense entry, not automatic receipt extraction.
