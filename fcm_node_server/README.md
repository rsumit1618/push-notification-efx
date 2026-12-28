# Pure Firebase Installation ID (FID) Backend Server & Script

This backend server and CLI script allow you to send push notifications targeting specific **Firebase Installation IDs (FID)** using the **Firebase Admin SDK** (`firebase-admin`).

---

## 🏗️ Architecture Overview

1. **Client App Startup**:
   The Flutter app fetches its **Firebase Installation ID (FID)** using `FirebaseInstallations.instance.getId()`.
2. **FID Topic Subscription**:
   The app automatically subscribes to an FCM topic formatted as `fid_<FID>` (e.g. `fid_eVdKFXWWQE2_Z3h75oaKYY`).
3. **Pure FID Backend Targeting**:
   The backend server sends notifications directly targeting `topic: fid_<FID>`. No FCM tokens are needed in your send requests!

---

## 🛠️ Setup Instructions

### Step 1: Install Node.js Dependencies
Open terminal inside `fcm_node_server` directory and run:

```bash
cd fcm_node_server
npm install
```

---

### Step 2: Service Account Key
Ensure your `serviceAccountKey.json` is placed inside `fcm_node_server/serviceAccountKey.json`.

---

## 🚀 Usage Guide

### Option 1: CLI Script (Direct FID Target)

Run CLI script specifying your target `--fid`:

```bash
cd fcm_node_server
node send_notification.js "FID Notification" "Message Body sent to FID" --fid=eVdKFXWWQE2_Z3h75oaKYY
```

---

### Option 2: Express REST API Server (`server.js`)

Start the REST API server:
```bash
npm start
```
The server runs on `http://localhost:3000`.

#### Endpoint: Send Push Notification by FID (`POST /send-by-fid`)

**PowerShell:**
```powershell
Invoke-RestMethod -Uri "http://localhost:3000/send-by-fid" -Method Post -ContentType "application/json" -Body '{"fid":"eVdKFXWWQE2_Z3h75oaKYY", "title":"FID Notification Title", "body":"Push notification body sent via FID!"}'
```

**cURL:**
```bash
curl -X POST http://localhost:3000/send-by-fid \
  -H "Content-Type: application/json" \
  -d '{"fid":"eVdKFXWWQE2_Z3h75oaKYY", "title":"FID Title", "body":"Message Body"}'
```
