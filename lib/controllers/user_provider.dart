import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_commerce/models/user_model.dart';
import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  UserModel? _user;
  bool _loading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get loading => _loading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchUser(String userId) async {
    _setLoading(true);
    try {
      final doc = await _firestore.collection(_collection).doc(userId).get();

      if (doc.exists) {
        _user = UserModel.fromMap(doc.data()!, doc.id);
        _errorMessage = null;
      } else {
        _setError("User not found");
      }
    } catch (e) {
      print("Error to fetch data: $e");
      _setError("Failed to fetch User: $e");
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateUser(UserModel updateUser) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(updateUser.id)
          .update(updateUser.toMap());
      _user = updateUser;
      _errorMessage = null;
    } catch (e) {
      _setError("failed to update User : $e");
    }
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    _loading = false;
    notifyListeners();
  }
}
