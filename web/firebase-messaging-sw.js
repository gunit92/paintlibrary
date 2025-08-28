importScripts('https://www.gstatic.com/firebasejs/7.5.0/firebase-app.js');
importScripts('https://www.gstatic.com/firebasejs/7.5.0/firebase-messaging.js');

  firebase.initializeApp({
    apiKey: 'AIzaSyApOqc43GdagQMxLi7vlrPNFpBzVLZ3Xhc',
       appId: '1:443264678540:web:4e9514d8b3af1048c0d9a9',
       messagingSenderId: '443264678540',
       projectId: 'paintlib-3a808',
       authDomain: 'paintlib-3a808.firebaseapp.com',
       databaseURL: 'https://paintlib-3a808-default-rtdb.asia-southeast1.firebasedatabase.app',
       storageBucket: 'paintlib-3a808.firebasestorage.app',
       measurementId: 'G-0V7G82YZ1Z',
 });
  const messaging = firebase.messaging();

  /*messaging.onMessage((payload) => {
  console.log('Message received. ', payload);*/
  messaging.setBackgroundMessageHandler(function (payload) {
      const promiseChain = clients
          .matchAll({
              type: "window",
              includeUncontrolled: true
          })
          .then(windowClients => {
              for (let i = 0; i < windowClients.length; i++) {
                  const windowClient = windowClients[i];
                  windowClient.postMessage(payload);
              }
          })
          .then(() => {
              return registration.showNotification("New Message");
          });
      return promiseChain;
  });
  self.addEventListener('notificationclick', function (event) {
      console.log('notification received: ', event)
  });

