import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/category_view_model.dart';
import 'package:ecommerce_application_/core/view_model/home_view_model.dart';
import 'package:ecommerce_application_/view/details_view.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure HomeViewModel is registered in GetX dependency injection
    if (!Get.isRegistered<HomeViewModel>()) {
      Get.put(HomeViewModel());
    }
    return GetBuilder<HomeViewModel>(
      init: HomeViewModel(),
      builder: (controller) => controller.loading.value ? Center(child: CircularProgressIndicator(),)
      :Scaffold(
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.only(top: 100, right: 20, left: 20),
            child: Column(
              children: [
                _searchTextFormField(),
                SizedBox(height: 40),
                CustomText(text: "Categories", fontsize: 18),
                SizedBox(height: 20),
                _ListCategory(),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(text: "Best Selling", fontsize: 20),
                    CustomText(text: "See all", fontsize: 20),
                  ],
                ),
                SizedBox(height: 20),
                 _ListProducts(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ListCategory() {
    return GetBuilder<HomeViewModel>(
          builder: (controller) => Container(
            height: 100,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 20),
              scrollDirection: Axis.horizontal,
              itemCount: controller.categories.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      height: 65,
                      width: 65,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child:  controller.categories[index].imageUrl != null && controller.categories[index].imageUrl!.isNotEmpty
                          ? Image.network(
                              controller.categories[index].imageUrl!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),
                            )
                          : Icon(Icons.image_not_supported),) 
                    ),
                    SizedBox(height: 10),
                    CustomText(text: controller.categories[index].name ?? '', fontsize: 14),
                  ],
                );
              },
            ),
          ),
        );
      }
  }

  Widget _searchTextFormField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextFormField(
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _ListProducts() {
    return GetBuilder<HomeViewModel>(
      builder:(controller) => Container(
        height: 350,
        child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(width: 20),
          scrollDirection: Axis.horizontal,
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Get.to(DetailsView(model:  controller.products[index],));
              },
              child: Container(
                width: MediaQuery.of(context).size.width * 0.4,
                child: Column(
                  children: [
                    Container(
                      height: 120,
                      width: MediaQuery.of(context).size.width * 0.4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Container(height: 200, child: Image.network(controller.products[index].imageUrl!,fit: BoxFit.fill,)),
                    ),
                    SizedBox(height: 10),
                    CustomText(text:controller.products[index].name!,
                    alignment: Alignment.bottomLeft,
                    fontsize: 14,),
                    SizedBox(height: 10),
                    CustomText(text:"${controller.products[index].price}"+"\$",
                    alignment: Alignment.bottomLeft,
                    color: primarycolor,
                    fontsize: 14,)
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
