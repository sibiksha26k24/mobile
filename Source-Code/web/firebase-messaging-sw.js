// Firebase Cloud Messaging Service Worker template for Web background alerts.
// Replace the placeholder values below with your real Firebase Web app config
// (same values generated in `lib/firebase_options.dart` by `flutterfire configure`).

importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/10.13.2/firebase-messaging-compat.js');

const firebaseConfig = {
  apiKey: 'YOUR_WEB_API_KEY',
  authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_PROJECT_ID.firebasestorage.app',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  appId: 'YOUR_WEB_APP_ID',
};

if (!firebaseConfig.apiKey.startsWith('YOUR_')) {
  firebase.initializeApp(firebaseConfig);
  const messaging = firebase.messaging();

  messaging.onBackgroundMessage((payload) => {
    const title = payload?.notification?.title || 'VillageZone';
    const options = {
      body: payload?.notification?.body || '',
      icon: '/icons/Icon-192.png',
    };
    self.registration.showNotification(title, options);
  });
}
