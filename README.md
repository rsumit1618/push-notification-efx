# 🚀 Firebase Installation ID (FID) Push Notification App

A modern, production-ready **Flutter** application and **Node.js** backend demonstrating pure **Firebase Installation ID (FID)** push notification targeting architecture using **Firebase Cloud Messaging (FCM)** and **Firebase Admin SDK**.

---

## 📸 Screenshots

<p align="center">
  <img src="assets/screenshots/app_dashboard.png" width="380" alt="FID Dashboard Screen" style="border-radius: 12px; margin-right: 15px;" />
  <img src="assets/screenshots/notification_shade.png" width="380" alt="Notification Shade Received" style="border-radius: 12px;" />
</p>

<p align="center">
  <b>Figure 1:</b> FID Status Dashboard (Left) | <b>Figure 2:</b> Received FID Push Notification Banner (Right)
</p>

---

## ✨ Key Features

- **Pure FID Targeting Architecture**: Targets device instances directly using **Firebase Installation ID (FID)** without manual FCM token handling.
- **Automatic Topic Subscription**: On startup, client devices subscribe to a unique topic formatted as `fid_<FID>` (e.g. `fid_eVdKFXWWQE2_Z3h75oaKYY`).
- **Rich Foreground Notifications**: Custom heads-up alerts powered by `flutter_local_notifications` featuring Deep Purple accent styling, sound, vibration, and `BigTextStyleInformation`.
- **Complete Node.js Backend**: Includes both a command-line script (`send_notification.js`) and an Express REST API server (`server.js`) using `firebase-admin`.
- **In-App Step Guide & WebView**: Includes interactive step-by-step setup guides and an embedded WebView (`webview_flutter`) for browsing official Firebase Cloud Messaging documentation directly inside the app.
- **Security & Git Ready**: Sensitive files (`google-services.json` and `serviceAccountKey.json`) are completely excluded via `.gitignore` with template files provided for safe open-source sharing.

---

## 🏗️ System Architecture

```mermaid
sequenceDiagram
    autonumber
    participant App as Flutter Mobile App
    participant FIS as Firebase Installations (FIS)
    participant Backend as Node.js Backend (Admin SDK)
    participant FCM as Firebase Cloud Messaging (FCM)

    App->>FIS: 1. Request Firebase Installation ID (FID)
    FIS-->>App: 2. Return FID (e.g., eVdKFXWWQE2_Z3h75oaKYY)
    App->>FCM: 3. Subscribe to Topic: "fid_eVdKFXWWQE2_Z3h75oaKYY"
    Backend->>FCM: 4. Send Message to Topic: "fid_eVdKFXWWQE2_Z3h75oaKYY"
    FCM-->>App: 5. Deliver Push Notification (Foreground / Background)
```

---

## 📁 Repository Structure

```text
push_notification_efx/
├── android/                             # Android Native Configurations
│   └── app/
│       ├── build.gradle                 # Core library desugaring & dependencies
│       └── google-services.json.template# Template for Google Services credentials
├── assets/
│   └── screenshots/                     # App Documentation Screenshots
│       ├── app_dashboard.png
│       └── notification_shade.png
├── fcm_node_server/                     # Node.js Firebase Admin Backend
│   ├── package.json                     # Dependencies (firebase-admin, express, cors)
│   ├── send_notification.js             # CLI script for sending FID push notifications
│   ├── server.js                        # Express REST API server (http://localhost:3000)
│   ├── serviceAccountKey.json.template  # Template for Firebase Admin Service Account Key
│   └── README.md                        # Backend Documentation
├── lib/
│   ├── firebase_options.dart            # Firebase Platform Options
│   ├── main.dart                        # Main App Entry & Navigation (Material 3)
│   ├── services/
│   │   └── push_notification_service.dart# FCM & FID Local Notification Engine
│   └── views/
│       ├── docs_web_view_tab.dart       # In-App Documentation WebView
│       ├── fid_dashboard_tab.dart       # Main FID Status Dashboard Screen
│       └── step_by_step_guide_tab.dart  # Interactive Setup & Code Guide Screen
└── pubspec.yaml                         # Flutter Dependencies
```

---

## 🛠️ Step-by-Step Setup Guide

### Step 1: Firebase Project Setup
1. Go to [Firebase Console](https://console.firebase.google.com/) and create a new project named **`push-notification-efx`**.
2. Enable **Firebase Cloud Messaging** and **Firebase Installations** in your project settings.
3. Download your Admin Service Account Key:
   - Go to **Project Settings (⚙️)** -> **Service accounts** tab.
   - Click **Generate new private key**.
   - Save the downloaded JSON file into `fcm_node_server/` as **`serviceAccountKey.json`**.

---

### Step 2: Configure Flutter App via FlutterFire CLI
Run FlutterFire CLI in your project terminal to link Android and iOS apps:

```bash
dart pub global run flutterfire_cli:flutterfire configure --project=push-notification-efx
```

This automatically generates `lib/firebase_options.dart` and places `google-services.json` into `android/app/`.

---

### Step 3: Install Node.js Backend Dependencies

```bash
cd fcm_node_server
npm install
```

---

## 🚀 How to Run and Test

### 1. Launch the Flutter App

```bash
flutter run
```

When launched:
- The app initializes Firebase Core and requests notification permissions.
- It displays your device's unique **Firebase Installation ID (FID)** (e.g. `eVdKFXWWQE2_Z3h75oaKYY`).
- It automatically subscribes the device to topic `fid_<FID>`.

---

### 2. Send Push Notification via Node.js CLI Script

Open a terminal and run the CLI script targeting your FID:

```bash
cd fcm_node_server
node send_notification.js "FID Push Alert" "Hello! Push notification sent to your FID" --fid=eVdKFXWWQE2_Z3h75oaKYY
```

---

### 3. Send Push Notification via Express REST API

Start the Express API server:

```bash
cd fcm_node_server
npm start
```

Send a `POST` request to `http://localhost:3000/send-by-fid`:

#### PowerShell:
```powershell
Invoke-RestMethod -Uri "http://localhost:3000/send-by-fid" -Method Post -ContentType "application/json" -Body '{"fid":"eVdKFXWWQE2_Z3h75oaKYY", "title":"REST API Alert", "body":"Notification sent via Node.js Express API!"}'
```

#### cURL:
```bash
curl -X POST http://localhost:3000/send-by-fid \
  -H "Content-Type: application/json" \
  -d '{"fid":"eVdKFXWWQE2_Z3h75oaKYY", "title":"REST API Alert", "body":"Notification sent via Node.js Express API!"}'
```

---

## 🔐 Security Notice

This repository uses template files (`google-services.json.template` and `serviceAccountKey.json.template`). Real credentials and private keys are ignored via `.gitignore` to ensure security when pushing code to GitHub.

---

## 📜 License

This project is open-source and available under the [MIT License](LICENSE).
