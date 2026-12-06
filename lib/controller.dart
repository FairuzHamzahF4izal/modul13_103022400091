import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:modul13_103022400091/model.dart';


class UserController {
  final CollectionReference<Map<String, dynamic>> _users =
      FirebaseFirestore.instance.collection('users');

  Stream<List<UserModel>> streamUsers() {
    return _users
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList());
  }

  Future<void> createUsers({
    required String name,
    required String description,
  }) async {
    await _users.add({
      'name': name,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
