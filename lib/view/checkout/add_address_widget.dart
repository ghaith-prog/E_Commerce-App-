import 'package:ecommerce_application_/constants.dart';
import 'package:ecommerce_application_/core/view_model/checkout_view_model.dart';
import 'package:ecommerce_application_/view/widgets/custom_text.dart';
import 'package:ecommerce_application_/view/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key});

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  late TextEditingController _street1Controller;
  late TextEditingController _street2Controller;
  late TextEditingController _cityController;
  late TextEditingController _stateController;
  late TextEditingController _countryController;

  @override
  void initState() {
    super.initState();
    final controller = Get.find<CheckoutViewModel>();
    _street1Controller = TextEditingController(text: controller.street1);
    _street2Controller = TextEditingController(text: controller.street2);
    _cityController = TextEditingController(text: controller.city);
    _stateController = TextEditingController(text: controller.state);
    _countryController = TextEditingController(text: controller.country);
  }

  @override
  void dispose() {
    _street1Controller.dispose();
    _street2Controller.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutViewModel>(
      init: Get.find<CheckoutViewModel>(),
      builder: (controller) => Form(
        key: controller.Formstate,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Row(
                  children: [
                    Checkbox(
                      value: controller.billingSameAsDelivery,
                      onChanged: (value) =>
                          controller.setBillingSameAsDelivery(value ?? true),
                      activeColor: primarycolor,
                    ),
                    Expanded(
                      child: CustomText(
                        text: "Billing address is the same as delivery address",
                        fontsize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                // Address fields
                CustomTextformfield(
                  onSaved: (value) {
                    controller.street1 = value!;
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your street ";
                    }
                    return null;
                  },
                  text: "Street 1",
                  hint: controller.street1,
                ),
                SizedBox(height: 20),
                CustomTextformfield(text: "Street 2", hint: controller.street2),
                SizedBox(height: 20),
                CustomTextformfield(text: "City", hint: controller.city),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: CustomTextformfield(
                          text: "State",
                          hint: controller.state,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: CustomTextformfield(
                          text: "Country",
                          hint: controller.country,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
