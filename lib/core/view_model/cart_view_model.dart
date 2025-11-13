import 'package:ecommerce_application_/core/services/database/cart_database_helper.dart';
import 'package:ecommerce_application_/model/cart_product_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartViewModel extends GetxController {
  ValueNotifier<bool> get loading => _loading;
  ValueNotifier<bool> _loading = ValueNotifier(false);
  List<CartProductModel> get cartProductsmodel => _cartProductsmodel;
  List<CartProductModel> _cartProductsmodel = [];
  double get totalprice => _totalprice;
  double _totalprice = 0.0;
  var dbHelper = CartDatabaseHelper.db;
  CartViewModel() {
    getAllProducts();
  }
  addProduct(CartProductModel cartProductModel) async {
    if (_cartProductsmodel.length == 0) {
      await dbHelper.insert(cartProductModel);
      _cartProductsmodel.add(cartProductModel);
    } else {
      for (int i = 0; i < _cartProductsmodel.length; i++) {
        if (_cartProductsmodel[i].productId == cartProductModel.productId) {
          return;
        }
      }
      await dbHelper.insert(cartProductModel);
      _cartProductsmodel.add(cartProductModel);
      _totalprice +=
          (double.parse(cartProductModel.price ?? '0.0') *
          (cartProductModel.quantity ?? 0));
    }
    update();
  }

  getAllProducts() async {
    _loading.value = true;
    _cartProductsmodel = await dbHelper.getallProducts();
    print(_cartProductsmodel.length);
    _loading.value = false;
    getTotalPrice();
    update();
  }

  getTotalPrice() {
    for (int i = 0; i < _cartProductsmodel.length; i++) {
      _totalprice +=
          (double.parse(_cartProductsmodel[i].price ?? '0.0') *
          (_cartProductsmodel[i].quantity ?? 0));
      print(_totalprice);
      update();
    }
  }

  increaseQuantity(int index) async {
    _cartProductsmodel[index].quantity =
        _cartProductsmodel[index].quantity! + 1;
    _totalprice += double.parse(_cartProductsmodel[index].price ?? '0.0');
    await dbHelper.updateProduct(_cartProductsmodel[index]);
    update();
  }

  decreaseQuantity(int index) async{
    _cartProductsmodel[index].quantity =
        _cartProductsmodel[index].quantity! - 1;
    _totalprice -= double.parse(_cartProductsmodel[index].price ?? '0.0');
    await dbHelper.updateProduct(_cartProductsmodel[index]);
    update();
  }
}
