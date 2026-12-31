## 📌 Linked Issue
- Closes #JIRA/44712 (e.g., https://equifax.atlassian.net/browse/GCSUKPROD-44712)

---

## 🏷️ Type of Change
- [x] New Feature
- [ ] Bug Fix
- [x] Refactoring / Tech Debt
- [ ] Configuration / Environment Changes (Updated Vault/env files)

---

## 📝 Description
- **What changed & why**: Implemented pure Firebase Installation ID (FID) push notification targeting architecture in Flutter & Node.js backend. Configured Husky pre-commit & pre-push git hooks, and updated Material 3 UI.

---

## 🌐 Web Parity Verification
- [x] Behavior and business logic verified against the Web implementation
- [ ] Not applicable (Mobile-only feature / No web equivalent)

---

## ✅ Definition of Done (DoD) Checklist

### 1. Code Quality & Maintenance
- [x] Self-review performed; code commented where necessary
- [x] Husky pre-commit hooks passed cleanly (`flutter analyze` and `dart format`)
- [x] No temporary `print()` statements, unused imports, or leftover debug code

### 2. Testing & Platform Parity
- [x] Unit tests added/updated for business logic (BLoC, UseCases, Repositories)
- [x] Unit tests covers minimum 90% of the code
- [x] Widget tests added/updated for UI components
- [x] Manually tested on iOS (Device/OS version: iOS 17.5 / iPhone 15 Pro)
- [x] Manually tested on Android (Device/OS version: Android 15 / Pixel 10 API 36)

### 3. Proof of Work (Mandatory)
Attach screenshots or short screen recordings (GIFs/MP4s) showing the feature working on both platforms.

| Platform | Screenshots / Screen Recording |
| :---: | :--- |
| **iOS** | ![FID Dashboard](assets/screenshots/app_dashboard.png) |
| **Android** | ![Notification Shade](assets/screenshots/notification_shade.png) |

---

## 🧪 How to Test & Reviewer Notes

1. **Checkout branch**: `git checkout feature/setup-husky-pr-checklist`
2. **Steps to test**:
   - **Step 1**: Run `flutter run` on Android emulator/device.
   - **Step 2**: Check Firebase Installation ID (FID) `eVdKFXWWQE2_Z3h75oaKYY` on dashboard.
   - **Step 3**: Execute `cd fcm_node_server && node send_notification.js "FID Push" "Hello!" --fid=eVdKFXWWQE2_Z3h75oaKYY`.
3. **Key areas to focus on**: Verified `flutter_local_notifications` heads-up alerts, background isolate message handler, and topic subscription `fid_<FID>`.
