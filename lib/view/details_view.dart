import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/cart_view_model.dart';
import 'package:ecommerce_application_/model/cart_product_model.dart';
import 'package:ecommerce_application_/model/product_model.dart';
import 'package:ecommerce_application_/view/widgets/custom_button.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class DetailsView extends StatelessWidget {
  final ProductModel model;
  const DetailsView({required this.model});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 270,
              padding: EdgeInsets.only(top: 30),
              child: Image.network(model.imageUrl!, fit: BoxFit.fill),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: model.name!,
                    fontsize: 26,
                  ),
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        padding: EdgeInsets.all(15),
                        width: MediaQuery.of(context).size.width * 0.45,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(text: "Size",
                            fontsize: 17,),
                            CustomText(text: " : ${model.size}",fontsize: 17,),
                            
                          ],
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.all(15),
                        width: MediaQuery.of(context).size.width * 0.45,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            CustomText(text: "Color",fontsize: 17,),
                            Container(
                              width: 35,
                              height: 15,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: model.color,
                                border: Border.all(color: Colors.grey),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                  CustomText(
                    text: "Details",
                    fontsize: 20,
                  ),
                  SizedBox(height: 10),
                  CustomText(
                    text: model.description!,
                    fontsize: 18,
                    height: 2.3,
                  ),
                  SizedBox(height: 50),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: "PRICE",
                            fontsize: 17,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          CustomText(
                            text: "${model.price} \$",
                            fontsize: 26,
                            color: primarycolor,
                          ),
                        ],
                      ),
                      GetBuilder<CartViewModel>(
                        init: Get.find<CartViewModel>(),
                        builder:(controller) => Container(
                          padding: EdgeInsets.all(15),
                          height: 90,
                          child: CustomButton(
                            text: "Add to Cart",
                            onPressed: () {
                              controller.addProduct(CartProductModel(
                                name: model.name,
                                imageUrl: model.imageUrl,
                                price: model.price,
                                quantity: 0,
                                productId: model.productId,
                              ));
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}