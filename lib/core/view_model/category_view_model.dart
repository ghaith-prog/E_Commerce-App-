import 'package:ecommerce_application_/core/services/firestore_category.dart';
import 'package:ecommerce_application_/model/category_model.dart';
import 'package:get/get.dart';

class CategoriesViewModel extends GetxController {
  final FirestoreCategory _firestoreCategory = FirestoreCategory();
  
  // Liste observable des catégories
  var categories = <CategoryModel>[].obs;
  var isLoading = true.obs;
  
  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }
  
  /// Récupérer les catégories avec Stream (temps réel)
  void fetchCategories() {
    isLoading.value = true;
    
    _firestoreCategory.getCategories().listen((categoriesList) {
      categories.value = categoriesList;
      isLoading.value = false;
      print("✅ ${categoriesList.length} catégories récupérées");
    }, onError: (error) {
      print("❌ Erreur lors de la récupération: $error");
      isLoading.value = false;
    });
  }
  
  /// Alternative : Récupérer les catégories avec Future (une seule fois)
  Future<void> fetchCategoriesOnce() async {
    try {
      isLoading.value = true;
      
      final categoriesList = await _firestoreCategory.getCategoriesList();
      categories.value = categoriesList;
      
      print("✅ ${categoriesList.length} catégories récupérées");
    } catch (e) {
      print("❌ Erreur: $e");
      Get.snackbar("Erreur", "Impossible de récupérer les catégories");
    } finally {
      isLoading.value = false;
    }
  }
}