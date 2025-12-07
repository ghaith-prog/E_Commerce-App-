import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/checkout_view_model.dart';
import 'package:ecommerce_application_/view/checkout/add_address_widget.dart';
import 'package:ecommerce_application_/view/checkout/delevery_time_widget.dart';
import 'package:ecommerce_application_/view/checkout/summary_widget.dart';
import 'package:ecommerce_application_/view/control_view.dart';
import 'package:ecommerce_application_/view/widgets/custom_button.dart';
import 'package:ecommerce_application_/view/widgets/status_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

class CheckoutView extends StatelessWidget {
  final _processes = [
    'Delivery',
    'Address',
    'Summary',
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutViewModel>(
      init: CheckoutViewModel(),
      builder: (controller) => Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0.0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Get.back(),
          ),
          title: const Text(
            "Checkout",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Status Indicator
            Padding(
              padding: const EdgeInsets.only(top: 20, left: 13, right: 13),
              child: StatusIndicator(
                itemCount: _processes.length,
                currentIndex: controller.index,
                itemWidth: MediaQuery.of(context).size.width / _processes.length,
                contentBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 15.0),
                    child: Text(
                      _processes[index],
                      style: TextStyle(
                        color: controller.getColor(index),
                        fontSize: 14,
                      ),
                    ),
                  );
                },
                nameBuilder: (context, index) {
                  return const SizedBox.shrink();
                },
                indicatorBuilder: (context, index) {
                  if (index <= controller.index) {
                    return FilledDotIndicator(
                      size: 30.0,
                      color: Colors.teal,
                      border: Border.all(color: Colors.teal, width: 1),
                    );
                  } else {
                    return const OutlinedDotIndicator(
                      size: 30,
                      borderWidth: 1.0,
                      color: todoColor,
                    );
                  }
                },
                lineBuilder: (lineIndex) {
                  if (lineIndex > 0 && lineIndex < _processes.length) {
                    final prevStepIndex = lineIndex - 1;
                    final nextStepIndex = lineIndex;
                    
                    final prevColor = controller.getColor(prevStepIndex);
                    final nextColor = controller.getColor(nextStepIndex);
                    
                    if (prevStepIndex < controller.index && nextStepIndex > controller.index) {
                      return DecoratedLineConnector(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              prevColor,
                              nextColor,
                            ],
                          ),
                        ),
                      );
                    } else if (nextStepIndex <= controller.index) {
                      return SolidLineConnector(
                        color: prevColor,
                      );
                    } else {
                      return SolidLineConnector(
                        color: todoColor,
                      );
                    }
                  }
                  return null;
                },
              ),
            ),
            // Content based on current step
            Expanded(
              child: _buildStepContent(controller),
            ),
            // Navigation buttons
            _buildNavigationButtons(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(CheckoutViewModel controller) {
    switch (controller.index) {
      case 0:
        return DeliveryTime();
      case 1:
        return AddAddress();
      case 2:
        return Summary();
      default:
        return DeliveryTime();
    }
  }

  Widget _buildNavigationButtons(CheckoutViewModel controller) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (controller.index > 0)
            Expanded(
              child: Container(
                margin: EdgeInsets.only(right: 10),
                child: OutlinedButton(
                  onPressed: () => controller.goBack(),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    side: BorderSide(color: Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    "BACK",
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          Expanded(
            child: CustomButton(
              text: 'NEXT',
              onPressed: () {
                if (controller.index < _processes.length - 1) {
                  controller.changeindex(controller.index + 1);
                } else {
                  Get.to(ControlView());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
