const admin = require('firebase-admin');
const fs = require('fs');
const path = require('path');

// 1. Load Firebase Service Account Key
const serviceAccountPath = path.join(__dirname, 'serviceAccountKey.json');

if (!fs.existsSync(serviceAccountPath)) {
  console.error('\n======================================================');
  console.error('❌ ERROR: serviceAccountKey.json file not found!');
  console.error('======================================================');
  console.error('To send notifications from Node.js, download your service account key:');
  console.error('1. Open Firebase Console (https://console.firebase.google.com/)');
  console.error('2. Select project: push-notification-efx');
  console.error('3. Go to Project Settings (⚙️) -> Service accounts');
  console.error('4. Click "Generate new private key"');
  console.error('5. Save the downloaded JSON file into:');
  console.error(`   ${serviceAccountPath}\n`);
  process.exit(1);
}

// 2. Initialize Firebase Admin SDK
const serviceAccount = require(serviceAccountPath);

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
});

/**
 * Send push notification targeting a specific Firebase Installation ID (FID)
 */
async function sendFidNotification({ fid, title, body, data = {} }) {
  if (!fid) {
    console.error('❌ Error: Firebase Installation ID (--fid) is required.');
    return;
  }

  console.log('\n======================================================');
  console.log('🚀 Preparing FID Push Notification Request...');

  // Sanitize FID for FCM Topic format ([a-zA-Z0-9-_.~%]+)
  const fidTopic = `fid_${fid.replace(/[^a-zA-Z0-9-_.~%]/g, '_')}`;

  const message = {
    notification: {
      title: title,
      body: body,
    },
    data: {
      ...data,
      fid: fid,
      timestamp: new Date().toISOString(),
    },
    topic: fidTopic,
  };

  console.log(`🆔 Target Firebase Installation ID (FID): ${fid}`);
  console.log(`📡 Target FCM Topic: "${fidTopic}"`);

  try {
    const response = await admin.messaging().send(message);
    console.log(`✅ Push Notification successfully delivered!`);
    console.log(`   ├── Message ID: ${response}`);
    console.log(`   └── Target FID Topic: ${fidTopic}`);
    console.log('======================================================\n');
  } catch (error) {
    console.error(`❌ Error sending FID notification:`, error.message);
  }
}

// Parse Command Line Arguments
const args = process.argv.slice(2);
const title = args[0] || 'FID Push Notification';
const body = args[1] || 'Notification delivered directly targeting Firebase Installation ID (FID)';

// Extract optional --fid=xxx flag
const fidArg = args.find((a) => a.startsWith('--fid='))?.split('=')[1];

sendFidNotification({
  fid: fidArg || 'eVdKFXWWQE2_Z3h75oaKYY',
  title: title,
  body: body,
  data: {
    sender: 'Node.js Direct FID Backend',
    click_action: 'FLUTTER_NOTIFICATION_CLICK',
  },
});
