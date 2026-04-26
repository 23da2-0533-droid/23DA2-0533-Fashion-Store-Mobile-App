import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  static GoogleSignInAccount? _currentUser;

  static GoogleSignInAccount? get currentUser => _currentUser;

  static Future<GoogleSignInAccount?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser != null) {
        _currentUser = googleUser;
        return googleUser;
      }
      return null;
    } catch (error) {
      debugPrint('Google Sign-In Error: $error');
      return null;
    }
  }

  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      _currentUser = null;
    } catch (error) {
      debugPrint('Google Sign-Out Error: $error');
    }
  }

  static bool isSignedIn() {
    return _currentUser != null;
  }

  static Future<void> silentSignIn() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signInSilently();
      if (googleUser != null) {
        _currentUser = googleUser;
      }
    } catch (error) {
      debugPrint('Silent Sign-In Error: $error');
    }
  }
}
