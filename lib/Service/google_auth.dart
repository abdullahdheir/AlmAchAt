

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleAuth {
  late User _user;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<String?> signInWithGoogle() async {
   try {
      print("signInWithGoogle");
    GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();
    GoogleSignInAuthentication? googleSignInAuthentication =
        await googleSignInAccount?.authentication;

    return googleSignInAuthentication?.accessToken.toString();
   } catch (e) {
     print(e);
   }
  }

  void signOutGoogle() async {
    await _googleSignIn.signOut();
    if (kDebugMode) {
      print("User Sign Out");
    }
  }
}
