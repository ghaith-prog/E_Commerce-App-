import 'package:ecommerce_application_/Helper/local_strage_data.dart';
import 'package:ecommerce_application_/core/view_model/auth_view_model.dart';
import 'package:ecommerce_application_/core/view_model/cart_view_model.dart';
import 'package:ecommerce_application_/core/view_model/checkout_view_model.dart';
import 'package:ecommerce_application_/core/view_model/control_view_model.dart';
import 'package:ecommerce_application_/core/view_model/home_view_model.dart';
import 'package:get/get.dart';

class Binding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>AuthViewModel());
    Get.lazyPut(()=>ControlViewModel());
    Get.lazyPut(()=>HomeViewModel());
    Get.lazyPut(()=>CartViewModel());
    Get.lazyPut(()=>LocalStrageData());
    Get.lazyPut(()=> CheckoutViewModel());

  }
}