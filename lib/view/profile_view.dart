import 'package:ecommerce_application_/core/view_model/profile_view_model.dart';
import 'package:ecommerce_application_/view/auth/login_screen.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/utils.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewModel>(
      init: ProfileViewModel(),
      builder: (controller) => controller.isLoading.value ? 
      Center(child: CircularProgressIndicator(),) :
      Scaffold(
        body: Container(
          padding: EdgeInsets.only(top: 55),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 95,
                        width: 95,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(100),),
                          image: DecorationImage(image: controller.userModel==null || controller.userModel!.pic=="default"?
                          AssetImage("assets/images/user.png") as ImageProvider : NetworkImage(controller.userModel!.pic!) as ImageProvider,
                        fit: BoxFit.fill),
                        ),
                        
                      ),
                      Column(
                        children: [
                          CustomText(
                            text: controller.userModel?.name ?? "Utilisateur",
                            fontsize: 22,
                            color: Colors.black87,
                          ),
                          CustomText(
                            text: controller.userModel?.email ?? "Email",
                            fontsize: 15,
                            color: Colors.black87,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 100,),
                Container(
                  child: MaterialButton(onPressed: (){},
                  child: ListTile(
                    leading: Icon(Icons.edit),
                    title: CustomText(text: "Edit Profile",color: Colors.black87,
                    fontsize: 16,),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                )),
                SizedBox(height: 20,),
                Container(
                  child: MaterialButton(onPressed: (){},
                  child: ListTile(
                    leading: Icon(Icons.edit),
                    title: CustomText(text: "Notifications",color: Colors.black87,
                    fontsize: 16,),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                )),
                SizedBox(height: 20,),
                Container(
                  child: MaterialButton(onPressed: (){},
                  child: ListTile(
                    leading: Icon(Icons.edit),
                    title: CustomText(text: "Order history",color: Colors.black87,
                    fontsize: 16,),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                )),
                SizedBox(height: 20,),
                Container(
                  child: MaterialButton(onPressed: (){
                    controller.signOut();
                    Get.offAll(LoginScreen());
                  },
                  child: ListTile(
                    leading: Icon(Icons.edit),
                    title: CustomText(text: "Log Out",color: Colors.black87,
                    fontsize: 16,),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                )),
              ],
            ),
          )
        ),
      ),
    );
  }
}
