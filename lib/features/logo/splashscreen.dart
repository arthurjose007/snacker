import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:snackr/features/home/HomeScreen.dart';

import '../../core/utils/shared/component/widgets/bottomaappbar.dart';
import '../signup/signupScreen.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward();

    // Navigate after 3 seconds
    Future.delayed(Duration(seconds: 3), () {
      _checkAuthState();

    });
  }
  void _checkAuthState() {
    FirebaseAuth.instance.authStateChanges().listen((User? user) {
      if (!mounted) return;

      if (user == null) {
        // Not logged in
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Signupscreen()),
        );
      } else {
        // Logged in
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => BottomAppBarScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: FadeTransition(
          opacity: _animation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // APP LOGO
              ScaleTransition(
                scale: _animation,
                child: Image.asset(
                  'assets/mediumr.png',   // <-- your logo here
                  height:MediaQuery.of(context).size.height / 5,
                ),
              ),
              SizedBox(height: 20),

              // APP NAME
              Text(
                "Snackr",
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.height / 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow,
                  fontFamily: "RubikGemstones",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
