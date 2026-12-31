import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StepByStepGuideTab extends StatelessWidget {
  const StepByStepGuideTab({super.key});

  void _copySnippet(BuildContext context, String code, String title) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title copied to clipboard!'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Title Header
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFEDE7F6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFD1C4E9)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(
                    Icons.integration_instructions_rounded,
                    color: Color(0xFF673AB7),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Step-by-Step Integration Guide',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A148C),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Complete end-to-end instructions to configure Firebase, Flutter, and Node.js for FID-targeted Push Notifications.',
                style: TextStyle(fontSize: 13, color: Colors.black87),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Step 1
        _buildGuideStep(
          context: context,
          stepNumber: '1',
          icon: Icons.cloud_done_rounded,
          title: 'Firebase Console Setup',
          description:
              'Create project "push-notification-efx" on Firebase Console, add Android app, and generate private service account key.',
          codeSnippet:
              'Firebase Console -> Project Settings -> Service accounts -> Generate new private key -> save into fcm_node_server/serviceAccountKey.json',
        ),

        const SizedBox(height: 14),

        // Step 2
        _buildGuideStep(
          context: context,
          stepNumber: '2',
          icon: Icons.terminal_rounded,
          title: 'Connect Firebase CLI to Flutter',
          description:
              'Run FlutterFire CLI to automatically register Android & iOS app packages and generate config credentials.',
          codeSnippet:
              'dart pub global run flutterfire_cli:flutterfire configure --project=push-notification-efx',
        ),

        const SizedBox(height: 14),

        // Step 3
        _buildGuideStep(
          context: context,
          stepNumber: '3',
          icon: Icons.android_rounded,
          title: 'Android Permissions & Channel Setup',
          description:
              'Add POST_NOTIFICATIONS permission and default notification channel meta-data in AndroidManifest.xml.',
          codeSnippet: '''
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>

<meta-data
    android:name="com.google.firebase.messaging.default_notification_channel_id"
    android:value="high_importance_channel" />''',
        ),

        const SizedBox(height: 14),

        // Step 4
        _buildGuideStep(
          context: context,
          stepNumber: '4',
          icon: Icons.code_rounded,
          title: 'Flutter App Setup (FID Topic Code)',
          description:
              'Retrieve Firebase Installation ID (FID) and subscribe device to topic "fid_<FID>" on app launch.',
          codeSnippet: '''
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

Future<void> setupFidPushNotifications() async {
  // 1. Get Firebase Installation ID (FID)
  String fid = await FirebaseInstallations.instance.getId();

  // 2. Subscribe to FID Topic
  String fidTopic = 'fid_\${fid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
  await FirebaseMessaging.instance.subscribeToTopic(fidTopic);
}''',
        ),

        const SizedBox(height: 14),

        // Step 5
        _buildGuideStep(
          context: context,
          stepNumber: '5',
          icon: Icons.send_rounded,
          title: 'Send Notification via Node.js CLI Script',
          description:
              'Target your specific device instance using its Firebase Installation ID (FID):',
          codeSnippet:
              'node send_notification.js "FID Notification" "Message Body" --fid=eVdKFXWWQE2_Z3h75oaKYY',
        ),

        const SizedBox(height: 14),

        // Step 6
        _buildGuideStep(
          context: context,
          stepNumber: '6',
          icon: Icons.http_rounded,
          title: 'Send Notification via Express REST API',
          description:
              'Trigger notifications targeting FID via Express HTTP POST endpoint:',
          codeSnippet: '''
POST http://localhost:3000/send-by-fid
Content-Type: application/json

{
  "fid": "eVdKFXWWQE2_Z3h75oaKYY",
  "title": "REST API Push",
  "body": "Sent targeting FID!"
}''',
        ),
      ],
    );
  }

  Widget _buildGuideStep({
    required BuildContext context,
    required String stepNumber,
    required IconData icon,
    required String title,
    required String description,
    required String codeSnippet,
  }) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF673AB7),
                  child: Text(
                    stepNumber,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Row(
                    children: [
                      Icon(icon, size: 20, color: const Color(0xFF673AB7)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E2E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: SelectableText(
                codeSnippet,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: Colors.greenAccent,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => _copySnippet(context, codeSnippet, title),
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copy Code'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
