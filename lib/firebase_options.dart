// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBG2SzsRvWUpYPKFtdkOrbIRTmoQvFaOcI',
    appId: '1:422122239263:android:c7dee49d4a1fd45e7a2c2a',
    messagingSenderId: '422122239263',
    projectId: 'bee-fit-8b816',
    storageBucket: 'bee-fit-8b816.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCb61uW-l2bhFel4vmIoTSwcqvKtIh3biU',
    appId: '1:422122239263:ios:1104106fe208647a7a2c2a',
    messagingSenderId: '422122239263',
    projectId: 'bee-fit-8b816',
    storageBucket: 'bee-fit-8b816.firebasestorage.app',
    iosClientId: '422122239263-qctmh2i6jdg7mt4e4ecbmgmb9pifnagd.apps.googleusercontent.com',
    iosBundleId: 'br.com.beefit',
  );
}
