// ignore_for_file: unused_field

import 'package:ecommerce_application_/Helper/local_strage_data.dart';
import 'package:ecommerce_application_/core/services/firestore_user.dart';
import 'package:ecommerce_application_/model/user_model.dart';
import 'package:ecommerce_application_/view/control_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthViewModel extends GetxController {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
    clientId:
        "487166984023-padg9l7ajhlo4o1f0fkbcdbkk8rst1ui.apps.googleusercontent.com",
  );
  final LocalStrageData localStrageData = Get.find<LocalStrageData>();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirestoreUser _firestoreUser = FirestoreUser();
  late String email, password, name;
  final Rx<User?> _user = Rx<User?>(null);
  // Expose the current user's email as nullable. Return null if no user is signed in.
  String? get user => _user.value?.email;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _user.bindStream(_auth.authStateChanges());
    if (_auth.currentUser != null) {
      GetcurrentuserData(_auth.currentUser!.uid);
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  Future<void> googleSignIn() async {
    GoogleSignInAccount? googleUser;

    try {
      isLoading.value = true;

      // Déconnexion complète avant de se reconnecter
      await _googleSignIn.signOut();
      await _auth.signOut();

      print("🔄 Tentative de connexion Google...");

      // Connexion avec Google
      googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        print("❌ Connexion annulée par l'utilisateur");
        return;
      }

      print("✅ Google User: ${googleUser.email}");

      // Récupération des tokens d'authentification
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      print(
        "🔑 Access Token: ${googleAuth.accessToken != null ? 'Présent' : 'Absent'}",
      );
      print(
        "🔑 ID Token: ${googleAuth.idToken != null ? 'Présent' : 'Absent'}",
      );

      // Création des credentials
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      print("🔐 Connexion à Firebase...");

      // Connexion à Firebase
      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      print("✅ Utilisateur Firebase connecté: ${userCredential.user?.email}");
      print("✅ UID: ${userCredential.user?.uid}");

      // Sauvegarder l'utilisateur dans Firestore
      await saveUser(userCredential);

      // Afficher un message de succès
      Get.snackbar(
        "Succès",
        "Bienvenue ${userCredential.user?.displayName ?? 'Utilisateur'} !",
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );

      // Navigation vers la vue principale avec navigation bar
      Get.offAll(() => ControlView());
    } on FirebaseAuthException catch (e) {
      print("❌ Erreur Firebase Auth: ${e.code} - ${e.message}");

      String errorMessage;
      switch (e.code) {
        case 'account-exists-with-different-credential':
          errorMessage = "Un compte existe déjà avec cet email";
          break;
        case 'invalid-credential':
          errorMessage = "Les informations d'identification sont invalides";
          break;
        case 'operation-not-allowed':
          errorMessage = "Cette méthode de connexion n'est pas activée";
          break;
        default:
          errorMessage = e.message ?? "Une erreur est survenue";
      }

      Get.snackbar(
        "Erreur d'authentification",
        errorMessage,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } catch (e, stackTrace) {
      print("❌ Erreur lors de la connexion Google: $e");
      print("📋 Stack trace: $stackTrace");

      // Vérifier si l'utilisateur est quand même connecté
      if (_auth.currentUser != null) {
        print("⚠️ Erreur ignorée - L'utilisateur est déjà connecté");

        // Tenter de sauvegarder quand même en créant directement le UserModel
        try {
          final currentUser = _auth.currentUser!;

          // Vérifier si l'utilisateur existe déjà dans Firestore
          final existingUser = await _firestoreUser.getUserById(
            currentUser.uid,
          );

          if (existingUser == null) {
            // Créer directement le UserModel sans passer par UserCredential
            final userModel = UserModel(
              userid: currentUser.uid,
              name: currentUser.displayName ?? "Utilisateur",
              email: currentUser.email!,
              pic: currentUser.photoURL ?? "",
            );

            print("💾 Sauvegarde de l'utilisateur dans Firestore...");
            await _firestoreUser.addUser(userModel);
            print("✅ Utilisateur sauvegardé avec succès");
          } else {
            print("ℹ️ Utilisateur déjà existant dans Firestore");
          }

          Get.snackbar(
            "Succès",
            "Bienvenue ${currentUser.displayName ?? 'Utilisateur'} !",
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );

          Get.offAll(() => ControlView());
        } catch (saveError) {
          print("❌ Erreur sauvegarde: $saveError");

          // Même si la sauvegarde échoue, on laisse l'utilisateur continuer
          Get.snackbar(
            "Avertissement",
            "Connexion réussie mais erreur de sauvegarde",
            snackPosition: SnackPosition.BOTTOM,
            duration: const Duration(seconds: 2),
          );

          Get.offAll(() => ControlView());
        }
      } else {
        Get.snackbar(
          "Erreur",
          "Impossible de se connecter. Réessayez.",
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  // Méthode pour se déconnecter
  Future<void> signOut() async {
    try {
      await Future.wait([_auth.signOut(), _googleSignIn.signOut()]);
      print("✅ Déconnexion réussie");
      Get.snackbar("Déconnexion", "À bientôt !");
    } catch (e) {
      print("❌ Erreur lors de la déconnexion: $e");
    }
  }

  Future<void> SignInwithEmailAndPassword() async {
    try {
      await _auth
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) async {
            GetcurrentuserData(value.user!.uid);
          });
      Get.offAll(ControlView());
    } catch (e) {
      print(e.toString());
      Get.snackbar("Error Login account", e.toString());
    }
  }

  Future<void> CreateAccountwithEmailAndPassword() async {
    try {
      await _auth
          .createUserWithEmailAndPassword(email: email, password: password)
          .then((user) async {
            saveUser(user);
            await FirestoreUser().getCurrentUser(user.user!.uid).then((value) {
              setUser(
                UserModel.fromJson((value.data()) as Map<String, dynamic>),
              );
            });
          });
      Get.offAll(ControlView());
    } catch (e) {
      print(e.toString());
      Get.snackbar("Error Sign up account", e.toString());
    }
  }

  Future<void> saveUser(UserCredential userCredential) async {
    try {
      print(" Tentative de sauvegarde dans Firestore...");

      // Vérifier si l'utilisateur existe déjà dans Firestore
      final existingUser = await _firestoreUser.getUserById(
        userCredential.user!.uid,
      );

      if (existingUser != null) {
        print("ℹ️ Utilisateur déjà existant dans Firestore");
        return;
      }

      // Créer le modèle utilisateur
      final userModel = UserModel(
        userid: userCredential.user!.uid,
        name: userCredential.user!.displayName ?? "Utilisateur",
        email: userCredential.user!.email!,
        pic: userCredential.user!.photoURL ?? "",
      );

      print("📝 Sauvegarde de: ${userModel.name} - ${userModel.email}");

      // Sauvegarder dans Firestore
      await _firestoreUser.addUser(userModel);
      setUser(userModel);

      print("✅ Utilisateur sauvegardé dans Firestore avec succès");
    } catch (e) {
      print("❌ Erreur lors de la sauvegarde Firestore: $e");
      // Ne pas bloquer le flux même si Firestore échoue
    }
  }

  void GetcurrentuserData(String uid) async {
    await FirestoreUser().getCurrentUser(uid).then((value) {
      setUser(UserModel.fromJson((value.data()) as Map<String, dynamic>));
    });
  }

  void setUser(UserModel usermodel) async {
    await localStrageData.setUser(usermodel);
  }
}
