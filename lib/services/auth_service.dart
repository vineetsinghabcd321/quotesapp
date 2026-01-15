import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  static bool isUserLoggedIn() {
    final user = FirebaseAuth.instance.currentUser;
    return user != null;
  }
}
