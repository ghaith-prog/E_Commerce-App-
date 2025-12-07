import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/cart_view_model.dart';
import 'package:ecommerce_application_/view/checkout/checkout_view.dart';
import 'package:ecommerce_application_/view/widgets/custom_button.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartViewModel>(
      init: Get.find<CartViewModel>(), 
      builder: (controller) => Scaffold(
        body: controller.cartProductsmodel.length == 0
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset('assets/images/'),
                  SizedBox(height: 15),
                  CustomText(
                    text: "Cart Empty",
                    alignment: Alignment.topCenter,
                  ),
                ],
              )
            : Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(25),
                      child: Container(
                        child: ListView.separated(
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 15),
                          itemCount: controller.cartProductsmodel.length,
                          itemBuilder: (context, index) {
                            return Container(
                              height: 150,
                              child: Row(
                                children: [
                                  Container(
                                    width: 140,
                                    child: Image.network(
                                      controller
                                          .cartProductsmodel[index]
                                          .imageUrl!,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 25),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: controller
                                              .cartProductsmodel[index]
                                              .name!,
                                          fontsize: 16,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(height: 10),
                                        CustomText(
                                          text:
                                              "\$${controller.cartProductsmodel[index].price!}",
                                          color: primarycolor,
                                          fontsize: 18,
                                        ),
                                        SizedBox(height: 10),
                                        Container(
                                          color: Colors.grey.shade400,
                                          height: 50,
                                          width: 140,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  controller.increaseQuantity(
                                                    index,
                                                  );
                                                },
                                                child: Icon(
                                                  Icons.add,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              SizedBox(width: 10),
                                              CustomText(
                                                text: controller
                                                    .cartProductsmodel[index]
                                                    .quantity
                                                    .toString(),
                                                fontsize: 18,
                                                alignment: Alignment.center,
                                                color: Colors.black,
                                              ),
                                              SizedBox(width: 10),
                                              GestureDetector(
                                                onTap: () {
                                                  controller.decreaseQuantity(
                                                    index,
                                                  );
                                                },
                                                child: Container(
                                                  padding: EdgeInsets.only(
                                                    bottom: 8,
                                                  ),
                                                  child: Icon(
                                                    Icons.minimize,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            CustomText(
                              text: "Total",
                              fontsize: 22,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 10),
                            GetBuilder<CartViewModel>(
                              init: Get.find<CartViewModel>(),
                              builder: (controller) => CustomText(
                                text: "\$ ${controller.totalprice}",
                                fontsize: 24,
                                color: primarycolor,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.all(20),
                          height: 90,
                          child: CustomButton(
                            text: "CHECKOUT",
                            onPressed: () {
                              Get.to(CheckoutView());
                            },
                          ),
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
