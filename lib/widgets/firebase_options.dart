import 'dart:io';
import 'package:firebase_core/firebase_core.dart';


FirebaseOptions firebaseOptions = Platform.isAndroid
    ? const FirebaseOptions(
  apiKey: 'AIzaSyBkpdDPsA8hgb6M_Huwhh3xGEjMvfc-jjE',
  appId: '1:210117109169:android:72d451d0c506fc12a34990',
  messagingSenderId: '210117109169',
  projectId: 'rapid-project-48a61',
  storageBucket: 'rapid-project-48a61.firebasestorage.app',
)
    : const FirebaseOptions(
  apiKey: 'AIzaSyB8Wh5M3Kc8jR5Hh6vq02LcKFEzMn7Zbc',
  appId: '1:488881181896:ios:7ab669ecb9635edeba41fd',
  messagingSenderId: '488881181896',
  projectId: 'rapid-project-6cba9',
);
