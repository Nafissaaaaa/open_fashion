import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_appbar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_text_field.dart';
import 'package:open_fashion/components/header.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key, this.addressData,  editData});


  final dynamic addressData;
  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipCodeController = TextEditingController();
  final phoneController = TextEditingController();
final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    zipCodeController.dispose();
    phoneController.dispose();
    super.dispose();
  }

 @override
  void initState() {
    super.initState();
    if (widget.addressData != null) {
      firstNameController.text = widget.addressData['first'] ?? '';
      lastNameController.text = widget.addressData['last'] ?? '';
      addressController.text = widget.addressData['address'] ?? '';
      cityController.text = widget.addressData['city'] ?? '';
      stateController.text = widget.addressData['state'] ?? '';
      zipCodeController.text = widget.addressData['zipCode'] ?? '';
      phoneController.text = widget.addressData['phone'] ?? '';
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isBlackk: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Header(title: 'Add shipping address'),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'First name',
                          controller: firstNameController,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
                          label: 'Last name',
                          controller: lastNameController,
                        ),
                      ),
                    ],
                  ),
                  Gap(30),
                  CustomTextField(
                    label: 'Address',
                    controller: addressController,
                  ),
                  Gap(30),

                  CustomTextField(label: 'City', controller: cityController),
                  Gap(30),

                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: 'State',
                          controller: stateController,
                        ),
                      ),
                      Gap(30),

                      Expanded(
                        child: CustomTextField(
                          label: 'Zip Code',
                          controller: zipCodeController,
                        ),
                      ),
                    ],
                  ),
                  Gap(30),

                  CustomTextField(label: 'Phone', controller: phoneController),
                ],
              ),
            ),

            Spacer(),

            Button(
              isSvgg: true,
              title: "Place Order",
              onTap: () {
             if(_formKey.currentState!.validate()){
                return;
             }else {
               

                  final data = {
                  'first': firstNameController.text,
                  'last': lastNameController.text,
                  'address': addressController.text,
                  'city': cityController.text,
                  'state': stateController.text,
                  'zipCode': zipCodeController.text,
                  'phone': phoneController.text,
                };
                Navigator.pop(context,data);
              }
              },
            ),
            Gap(70),
          ],
        ),
      ),
    );
  }
}
