import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DocsWebViewTab extends StatefulWidget {
  const DocsWebViewTab({super.key});

  @override
  State<DocsWebViewTab> createState() => _DocsWebViewTabState();
}

class _DocsWebViewTabState extends State<DocsWebViewTab> {
  late final WebViewController _controller;
  bool _isLoading = true;
  int _loadingProgress = 0;
  bool _isLocalDoc = true;

  static const String _localDocumentationHtml = '''
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Firebase Push Notification Integration Guide</title>
    <style>
        :root {
            --primary: #673AB7;
            --primary-light: #EDE7F6;
            --accent: #00E676;
            --text-main: #212121;
            --text-muted: #616161;
            --bg: #F5F5F7;
            --card-bg: #FFFFFF;
            --code-bg: #1E1E2E;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
            background-color: var(--bg);
            color: var(--text-main);
            margin: 0;
            padding: 16px;
            line-height: 1.6;
        }
        .header {
            background: linear-gradient(135deg, #673AB7 0%, #512DA8 100%);
            color: white;
            padding: 24px 20px;
            border-radius: 16px;
            margin-bottom: 20px;
            box-shadow: 0 4px 12px rgba(103, 58, 183, 0.2);
        }
        .header h1 {
            margin: 0 0 8px 0;
            font-size: 22px;
        }
        .header p {
            margin: 0;
            opacity: 0.9;
            font-size: 14px;
        }
        .card {
            background: var(--card-bg);
            border-radius: 14px;
            padding: 18px;
            margin-bottom: 16px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.05);
            border: 1px solid rgba(0,0,0,0.05);
        }
        .step-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            background-color: var(--primary);
            color: white;
            font-weight: bold;
            width: 26px;
            height: 26px;
            border-radius: 50%;
            font-size: 14px;
            margin-right: 8px;
        }
        .step-title {
            font-size: 17px;
            font-weight: bold;
            color: var(--primary);
            display: flex;
            align-items: center;
            margin-bottom: 8px;
        }
        p {
            font-size: 14px;
            color: var(--text-muted);
            margin-top: 4px;
        }
        pre {
            background-color: var(--code-bg);
            color: #A6ACCD;
            padding: 14px;
            border-radius: 10px;
            overflow-x: auto;
            font-family: "Courier New", Courier, monospace;
            font-size: 13px;
            border-left: 4px solid var(--primary);
        }
        code {
            font-family: "Courier New", Courier, monospace;
            color: var(--primary);
            background: var(--primary-light);
            padding: 2px 6px;
            border-radius: 4px;
            font-size: 13px;
        }
        .alert {
            background-color: #E8F5E9;
            border-left: 4px solid var(--accent);
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            color: #1B5E20;
            margin-top: 10px;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>📱 Push Notification Integration Guide</h1>
        <p>Complete step-by-step documentation for Flutter & Node.js FID Targeting</p>
    </div>

    <!-- Step 1 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">1</span> Firebase Console Project Setup</div>
        <p>1. Open <a href="https://console.firebase.google.com/" target="_blank">Firebase Console</a> and click <b>Create a project</b> named <code>push-notification-efx</code>.</p>
        <p>2. Enable <b>Firebase Cloud Messaging</b> and <b>Firebase Installations</b> services.</p>
        <p>3. Go to <b>Project Settings (⚙️) -> Service accounts</b> -> Click <b>Generate new private key</b> to download <code>serviceAccountKey.json</code>.</p>
    </div>

    <!-- Step 2 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">2</span> Connect Flutter App via FlutterFire CLI</div>
        <p>Run the FlutterFire CLI command in your project terminal to automatically register Android & iOS apps and generate credentials:</p>
        <pre>dart pub global run flutterfire_cli:flutterfire configure --project=push-notification-efx</pre>
        <div class="alert">
            ✅ This command generates <code>lib/firebase_options.dart</code> and downloads <code>google-services.json</code> into <code>android/app/</code>.
        </div>
    </div>

    <!-- Step 3 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">3</span> Configure Android Permissions & Channels</div>
        <p>Add required permissions to <code>android/app/src/main/AndroidManifest.xml</code>:</p>
        <pre>&lt;uses-permission android:name="android.permission.INTERNET"/&gt;
&lt;uses-permission android:name="android.permission.POST_NOTIFICATIONS"/&gt;

&lt;meta-data
    android:name="com.google.firebase.messaging.default_notification_channel_id"
    android:value="high_importance_channel" /&gt;</pre>
    </div>

    <!-- Step 4 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">4</span> Retrieve FID & Subscribe to Topic in Flutter</div>
        <p>Fetch the <b>Firebase Installation ID (FID)</b> and subscribe the device to its FID topic <code>fid_&lt;FID&gt;</code> on startup:</p>
        <pre>import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// 1. Get Firebase Installation ID (FID)
String fid = await FirebaseInstallations.instance.getId();

// 2. Subscribe to FID Topic
String fidTopic = 'fid_\${fid.replaceAll(RegExp(r'[^a-zA-Z0-9-_.~%]'), '_')}';
await FirebaseMessaging.instance.subscribeToTopic(fidTopic);</pre>
    </div>

    <!-- Step 5 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">5</span> Node.js Backend Send Code (FID Target)</div>
        <p>In your Node.js backend (<code>fcm_node_server/send_notification.js</code>), target the notification directly using the FID topic:</p>
        <pre>const admin = require('firebase-admin');
const serviceAccount = require('./serviceAccountKey.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount)
});

// Target device instance directly via FID Topic
const fid = 'eVdKFXWWQE2_Z3h75oaKYY';
const message = {
  notification: {
    title: 'FID Notification',
    body: 'Hello! Sent targeting FID'
  },
  topic: `fid_\${fid}`
};

admin.messaging().send(message)
  .then(res => console.log('Successfully sent message:', res));</pre>
    </div>

    <!-- Step 6 -->
    <div class="card">
        <div class="step-title"><span class="step-badge">6</span> Run Terminal Commands</div>
        <p>Execute from your terminal to trigger notifications instantly:</p>
        <pre>cd fcm_node_server
node send_notification.js "FID Push" "Testing notification" --fid=eVdKFXWWQE2_Z3h75oaKYY</pre>
    </div>

</body>
</html>
''';

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (mounted) {
              setState(() {
                _loadingProgress = progress;
              });
            }
          },
          onPageStarted: (String url) {
            if (mounted) {
              setState(() {
                _isLoading = true;
              });
            }
          },
          onPageFinished: (String url) {
            if (mounted) {
              setState(() {
                _isLoading = false;
              });
            }
          },
        ),
      );

    _loadLocalGuide();
  }

  void _loadLocalGuide() {
    setState(() {
      _isLocalDoc = true;
    });
    _controller.loadHtmlString(_localDocumentationHtml);
  }

  void _loadOnlineFirebaseDocs() {
    setState(() {
      _isLocalDoc = false;
    });
    _controller.loadRequest(Uri.parse('https://firebase.google.com/docs/cloud-messaging'));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Mode Switcher Bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          color: theme.colorScheme.surfaceContainerHighest,
          child: Row(
            children: [
              Expanded(
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('In-App Step Guide'),
                      icon: Icon(Icons.article_outlined),
                    ),
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('Online Firebase Web'),
                      icon: Icon(Icons.language_rounded),
                    ),
                  ],
                  selected: {_isLocalDoc},
                  onSelectionChanged: (Set<bool> newSelection) {
                    if (newSelection.first) {
                      _loadLocalGuide();
                    } else {
                      _loadOnlineFirebaseDocs();
                    }
                  },
                ),
              ),
            ],
          ),
        ),

        // Navigation Controls (for Online Web mode)
        if (!_isLocalDoc)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            color: theme.colorScheme.surface,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                  tooltip: 'Back',
                  onPressed: () async {
                    if (await _controller.canGoBack()) {
                      await _controller.goBack();
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                  tooltip: 'Forward',
                  onPressed: () async {
                    if (await _controller.canGoForward()) {
                      await _controller.goForward();
                    }
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                  tooltip: 'Refresh',
                  onPressed: () => _controller.reload(),
                ),
                const Expanded(
                  child: Text(
                    'Firebase Online Documentation',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                ),
              ],
            ),
          ),

        // Loading Bar
        if (_isLoading)
          LinearProgressIndicator(
            value: _loadingProgress / 100.0,
            color: theme.colorScheme.primary,
            backgroundColor: theme.colorScheme.primaryContainer,
          ),

        // Embedded WebView
        Expanded(
          child: WebViewWidget(controller: _controller),
        ),
      ],
    );
  }
}
