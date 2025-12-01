
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'features/admin/admin_login.dart';
import 'features/logo/splashscreen.dart';

import 'firebase_options.dart';

void main()async {
  //HttpOverrides.global = MyHttpOverrides();
  WidgetsFlutterBinding.ensureInitialized();
  //Stripe.publishableKey=publishableKey;
await Firebase.initializeApp(options:DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Snackr',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:AdminLogin(),
      // StreamBuilder(
      //   stream: FirebaseAuth.instance.authStateChanges(),
      //   builder: (context, asyncSnapshot) {
      //     if(asyncSnapshot.connectionState==ConnectionState.waiting){
      //       return const Center(child: CircularProgressIndicator(),);
      //     }
      //     if(asyncSnapshot.data !=null){
      //       return BottomAppBarScreen();
      //     }
      //     return Signupscreen();
      //   }
      // ),
    );
  }
}

