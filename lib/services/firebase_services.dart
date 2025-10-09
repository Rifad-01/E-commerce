import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  // function to add User

  Future<void> addUser({
    required String name,
    required String email,
    required int phoneNumber,
  }) async {
    CollectionReference users = _firestore.collection(_collection);

    try {
      await users.add({
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'createdAt': FieldValue.serverTimestamp(),
      });
      print("user added successfully");
    } catch (e) {
      print("Error to add User: $e");
    }
  }

  // function to  fetch User data


}
