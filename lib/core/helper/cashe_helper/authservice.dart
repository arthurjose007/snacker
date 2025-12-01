import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../features/signup/signupScreen.dart';

class AuthMethod{
  final FirebaseAuth auth=FirebaseAuth.instance;
  getCurrentUser()async{
    return await auth.currentUser;
  }
  Future signOut(BuildContext context)async{
    await auth.signOut();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => Signupscreen()),
    );

  }
  Future deleteUser()async{
    User? user=await auth.currentUser;
    user?.delete();
  }
}