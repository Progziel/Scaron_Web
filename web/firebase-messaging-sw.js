importScripts('https://www.gstatic.com/firebasejs/8.4.1/firebase-app.js');
importScripts('https://www.gstatic.com/firebasejs/8.4.1/firebase-messaging.js');

/* Initialize Firebase using your web config */
const firebaseConfig = {
  apiKey: 'AIzaSyAAqwxpOXN9m9KRFbIa8Yw4tp_zwXijz3c',
  appId: '1:613139141568:web:12a5b15422c8ada8abee25',
  messagingSenderId: '613139141568',
  projectId: 'eliosapp-cd925',
  authDomain: 'eliosapp-cd925.firebaseapp.com',
  storageBucket: 'eliosapp-cd925.firebasestorage.app',
  measurementId: 'G-MQFRSBY5G7',
};

firebase.initializeApp(firebaseConfig);

const messaging = firebase.messaging();

/* Handle background messages */
messaging.onBackgroundMessage(function (payload) {
  console.log('Received background message: ', payload);

  const notificationTitle = payload.notification?.title || 'New Notification';
  const notificationOptions = {
    body: payload.notification?.body,
    icon: '/icons/circular_logo.png', // optional: customize your app icon
  };

  self.registration.showNotification(notificationTitle, notificationOptions);
});
