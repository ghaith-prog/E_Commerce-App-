import 'package:ecommerce_application_/Helper/local_strage_data.dart';
import 'package:ecommerce_application_/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class ProfileViewModel extends GetxController {
  ValueNotifier get isLoading => _Loading;
  ValueNotifier<bool> _Loading = ValueNotifier(false);

  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
    clientId:
        "487166984023-padg9l7ajhlo4o1f0fkbcdbkk8rst1ui.apps.googleusercontent.com",
  );
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final LocalStrageData localStrageData = Get.find<LocalStrageData>();
  
  UserModel? _userModel;
  
  UserModel? get userModel => _userModel;

  @override
  void onInit() {
    super.onInit();
    GetCurrentUser();
  }

  Future<void> signOut() async {
    try {
      await Future.wait([_auth.signOut(), _googleSignIn.signOut()]);
      localStrageData.deleteUser();
      print("✅ Déconnexion réussie");
      Get.snackbar("Déconnexion", "À bientôt !");
    } catch (e) {
      print("❌ Erreur lors de la déconnexion: $e");
    }
  }

  void GetCurrentUser() async {
    _Loading.value = true;
    await localStrageData.getUser.then((value) {
      _userModel = value!;

    });
    _Loading.value = false;
    update();
  }
}
