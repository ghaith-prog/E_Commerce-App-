import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_application_/model/user_model.dart';

class FirestoreUser {
  final CollectionReference _usersCollectionRef = FirebaseFirestore.instance
      .collection('Users');
  Future<void> addUser(UserModel userModel) async {
    return await _usersCollectionRef
        .doc(userModel.userid)
        .set(userModel.toJson());
  }

  Future<UserModel?> getUserById(String userid) async {
    try {
      DocumentSnapshot doc = await _usersCollectionRef.doc(userid).get();

      if (doc.exists && doc.data() != null) {
        return UserModel.fromJson(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print("❌ Erreur lors de la récupération de l'utilisateur: $e");
      return null;
    }
  }

  Future<DocumentSnapshot> getCurrentUser(String uid) async {
    return await _usersCollectionRef.doc(uid).get();
  }
}
