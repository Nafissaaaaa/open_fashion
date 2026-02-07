import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/screens/place_order.dart';

class ShippingMethod extends StatelessWidget {
  const ShippingMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
          CustomText(
              text: "Shipping method".toUpperCase(),
              color: Colors.black38,
              size: 16,
            ),
            Gap(20),
            customContainer(
              "Pickup at store",
              Icons.keyboard_arrow_down_sharp,
              true,
            ),
            Gap(50),
      ],
    );
  }
}