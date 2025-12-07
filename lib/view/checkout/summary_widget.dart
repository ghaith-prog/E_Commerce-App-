import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/cart_view_model.dart';
import 'package:ecommerce_application_/core/view_model/checkout_view_model.dart';
import 'package:ecommerce_application_/view/checkout/checkout_view.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Summary extends StatelessWidget {
  const Summary({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<CartViewModel>(
        builder: (controller) => Column(
          children: [
            SizedBox(height: 30),
            Container(
              height: 350,
              padding: EdgeInsets.all(10),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => Container(
                  child: Container(
                    width: 150,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 150,
                          height: 170,
                          child: Image.network(
                            controller.cartProductsmodel[index].imageUrl!,
                            fit: BoxFit.fill,
                          ),
                        ),
                        RichText(
                          maxLines: 1,
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            style: TextStyle(color: Colors.black),
                            text: controller.cartProductsmodel[index].name!,
                          ),
                        ),
                        SizedBox(height: 10),
                        CustomText(
                          text:
                              '\$ ${controller.cartProductsmodel[index].price.toString()}',
                          fontsize: 10,
                          color: primarycolor,
                        ),
                      ],
                    ),
                  ),
                ),
                itemCount: controller.cartProductsmodel.length,
                separatorBuilder: (context, index) => SizedBox(width: 10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: CustomText(text: "Shipping Address", fontsize: 24),
            ),
            GetBuilder<CheckoutViewModel>(
              builder: (controller) => Padding(
                padding: const EdgeInsets.all(10),
                child: CustomText(text: '${controller.street1
                 }, ${controller.street2} , ${controller.city}' , 
                 fontsize: 18,),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
