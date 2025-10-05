import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  User? get currentUser => firebaseAuth.currentUser;

  Future<UserCredential> createAccount({
    required String email,
    required String password,
  }) async {
    return await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> loginAccount({
    required String email,
    required String password,
  }) async {
    try {
       UserCredential userCredential =  await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
      User? user = userCredential.user;
      
    } catch (e) {
      
    }

   
  }
}
