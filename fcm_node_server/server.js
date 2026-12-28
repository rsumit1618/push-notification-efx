const express = require('express');
const cors = require('cors');
const admin = require('firebase-admin');
const fs = require('fs');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());

const PORT = process.env.PORT || 3000;

// 1. Initialize Firebase Admin SDK
const serviceAccountPath = path.join(__dirname, 'serviceAccountKey.json');

if (fs.existsSync(serviceAccountPath)) {
  const serviceAccount = require(serviceAccountPath);
  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
  });
  console.log('✅ Firebase Admin SDK initialized successfully.');
} else {
  console.warn('⚠️ Warning: serviceAccountKey.json not found in fcm_node_server/. Please add it before sending notifications.');
}

/**
 * Send Notification directly targeting Firebase Installation ID (FID)
 * In modern FCM, device instances subscribe to `fid_<FID>` topic on startup.
 */
app.post('/send-by-fid', async (req, res) => {
  const { fid, title, body, data } = req.body;

  if (!fid || !title || !body) {
    return res.status(400).json({ error: 'fid, title, and body are required.' });
  }

  // Sanitize FID for FCM topic requirement
  const fidTopic = `fid_${fid.replace(/[^a-zA-Z0-9-_.~%]/g, '_')}`;

  const message = {
    notification: { title, body },
    data: {
      ...data,
      fid,
      sender: 'Express Node.js FID Backend',
    },
    topic: fidTopic,
  };

  try {
    const messageId = await admin.messaging().send(message);
    console.log(`✅ Notification delivered to FID [${fid}] via topic [${fidTopic}]: ${messageId}`);
    return res.json({
      success: true,
      messageId,
      targetFid: fid,
      topic: fidTopic,
    });
  } catch (error) {
    console.error(`❌ Error sending notification to FID [${fid}]:`, error.message);
    return res.status(500).json({ success: false, error: error.message });
  }
});

/**
 * Health Check Endpoint
 */
app.get('/health', (req, res) => {
  return res.json({
    status: 'online',
    service: 'FID Push Notification Backend',
    timestamp: new Date().toISOString(),
  });
});

app.listen(PORT, () => {
  console.log(`🚀 FID Node.js Backend Server running on http://localhost:${PORT}`);
});
