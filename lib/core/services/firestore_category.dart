import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_application_/model/category_model.dart';

class FirestoreCategory {
  final CollectionReference _categoriesRef = FirebaseFirestore.instance
      .collection('Categories');

  /// Récupérer toutes les catégories
  Stream<List<CategoryModel>> getCategories() {
    return _categoriesRef.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return CategoryModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
  Future<List<CategoryModel>> getCategoriesList() async {
    try {
      QuerySnapshot snapshot = await _categoriesRef.get();
      
      return snapshot.docs.map((doc) {
        return CategoryModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print("❌ Erreur récupération catégories: $e");
      return [];
    }
  }
}
