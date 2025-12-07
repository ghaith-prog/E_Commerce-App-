import 'package:ecommerce_application_/Helper/enum.dart';
import 'package:ecommerce_application_/core/view_model/checkout_view_model.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DeliveryTime extends StatelessWidget {
  const DeliveryTime({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutViewModel>(
      builder: (controller) => Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20),
            RadioListTile<Delivery>(
              value: Delivery.standard,
              groupValue: controller.selectedDelivery,
              onChanged: (Delivery? value) {
                if (value != null) {
                  controller.setDelivery(value);
                }
              },
              activeColor: Colors.teal,
              title: CustomText(
                text: "Standard Delivery",
                fontsize: 16,
                color: Colors.black87,
              ),
              subtitle: CustomText(
                text: "Order will be delivered between 3 - 5 business days",
                fontsize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 20),
            RadioListTile<Delivery>(
              value: Delivery.nextDay,
              groupValue: controller.selectedDelivery,
              onChanged: (Delivery? value) {
                if (value != null) {
                  controller.setDelivery(value);
                }
              },
              activeColor: Colors.teal,
              title: CustomText(
                text: "Next Day Delivery",
                fontsize: 16,
                color: Colors.black87,
              ),
              subtitle: CustomText(
                text: "Place your order before 6pm and your items will be delivered the next day",
                fontsize: 14,
                color: Colors.grey.shade600,
              ),
            ),
            SizedBox(height: 20),
            RadioListTile<Delivery>(
              value: Delivery.nominated,
              groupValue: controller.selectedDelivery,
              onChanged: (Delivery? value) {
                if (value != null) {
                  controller.setDelivery(value);
                }
              },
              activeColor: Colors.teal,
              title: CustomText(
                text: "Nominated Delivery",
                fontsize: 16,
                color: Colors.black87,
              ),
              subtitle: CustomText(
                text: "Pick a particular date from the calendar and order will be delivered on selected date",
                fontsize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
