import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthServices {
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  User? get currentUser => firebaseAuth.currentUser;

  Future<UserCredential> createAccount({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = userCredential.user;
    if (user != null) {
      final userModel = UserModel(
        id: user.uid,
        name: name,
        email: email,
        phone: phone,
        isVerified: false,
        createdAt: DateTime.now(),
      );

      await firestore.collection(_collection).doc(user.uid).set(userModel.toMap());
    }
    return userCredential;
  }

  // Future<void> loginAccount({
  //   required String email,
  //   required String password,
  // }) async {
  //   try {
  //     UserCredential userCredential = await firebaseAuth
  //         .signInWithEmailAndPassword(email: email, password: password);
  //     User? user = userCredential.user;
  //   } catch (e) {}
  // }
   Future<UserCredential> loginAccount({
    required String email,
    required String password,
  }) async {
    return await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
