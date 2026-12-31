## 📝 Pull Request Overview

Brief description of the changes made in this PR.

---

## ✅ Quality & Security Checklist (14/14 Completed)

- [x] **Firebase Core Initialization**: Verified Firebase initializes safely on startup.
- [x] **FID Retrieval**: Verified Firebase Installation ID (FID) is fetched without extra packages.
- [x] **FID Topic Subscription**: Device subscribes automatically to `fid_<FID>` topic on startup.
- [x] **Foreground Notification Handling**: Verified heads-up alerts with `flutter_local_notifications`.
- [x] **Background Notification Handling**: Verified top-level isolate background handler.
- [x] **App Launch & Tap Handling**: Verified notification click listener for background & terminated states.
- [x] **Node.js Backend CLI Script**: `send_notification.js` tested and delivered push notifications by FID.
- [x] **Express REST API Server**: `POST /send-by-fid` endpoint tested and operational.
- [x] **Material 3 Theme & UI**: Redesigned FID Dashboard with clean cards & gradient styling.
- [x] **In-App Step Guide**: Interactive step-by-step configuration guide view created.
- [x] **Documentation WebView**: Embedded `webview_flutter` tab loading local/online docs.
- [x] **Static Code Analysis**: Ran `flutter analyze` with 0 errors or warnings.
- [x] **Security & Credentials**: Excluded `google-services.json` & `serviceAccountKey.json` from git tracking.
- [x] **Husky Git Hooks**: Configured `.husky/pre-commit` and `.husky/pre-push` hooks.

---

## 📸 Screenshots & Proof

| FID Status Dashboard | Notification Delivered |
| :---: | :---: |
| ![FID Dashboard](assets/screenshots/app_dashboard.png) | ![Notification Shade](assets/screenshots/notification_shade.png) |

---

## 🧪 How to Test

1. Run `flutter run`.
2. Observe FID `eVdKFXWWQE2_Z3h75oaKYY` on the Dashboard tab.
3. Execute `cd fcm_node_server && node send_notification.js "Title" "Body" --fid=eVdKFXWWQE2_Z3h75oaKYY`.
