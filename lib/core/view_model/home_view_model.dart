import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_application_/core/services/home_service.dart';
import 'package:ecommerce_application_/model/category_model.dart';
import 'package:ecommerce_application_/model/product_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class HomeViewModel extends GetxController {
  ValueNotifier<bool> get loading => _loading;
  ValueNotifier<bool> _loading = ValueNotifier(false);

  List<CategoryModel> get categories => _categories;
  List<CategoryModel> _categories = [];

  List<ProductModel> get products => _products;
  List<ProductModel> _products = [];

  onInit() {
    getCategory();
    getBestSelling();
    super.onInit();
  }

  getCategory() async {
    _loading.value = true;
    HomeService().getCategories().then((value) {
      for (int i = 0; i < value.length; i++) {
        _categories.add(
          CategoryModel.fromJson(value[i].data() as Map<String, dynamic>),
        );
        _loading.value = false;
      }
      update();
    });
  }

  getBestSelling() async {
    _loading.value = true;
    HomeService().getBestSelling().then((value) {
      for (int i = 0; i < value.length; i++) {
        final data = value[i].data() as Map<String, dynamic>;
        print('Product data: $data'); // Log pour le débogage
        _products.add(
          ProductModel.fromJson(data),
        );
        print('Products count: ${_products.length}');
        _loading.value = false;
      }
      update();
    });
  }
}
