import 'package:ecommerce_application_/Helper/Binding.dart';
import 'package:ecommerce_application_/core/services/supabase_service.dart';
import 'package:ecommerce_application_/core/view_model/cart_view_model.dart';
import 'package:ecommerce_application_/core/view_model/control_view_model.dart';
import 'package:ecommerce_application_/view/control_view.dart';
import 'package:ecommerce_application_/view/auth/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await SupabaseService.initialize();
  // Register application-wide controllers early to ensure they are available
  // before any widget tries to find them (avoids 'not found' errors).
  Get.put(CartViewModel());
  Get.put(ControlViewModel());
  Binding().dependencies;
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "SFPRODISPLAY",
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: Binding(),
      home: ControlView(),
    );
  }
}
