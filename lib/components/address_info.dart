import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';

class AddressInfo extends StatelessWidget {
  const AddressInfo({super.key, this.savedAddress, this.onTap});
  final dynamic savedAddress;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(15),
              CustomText(
                text: " ${savedAddress['first']}  ${savedAddress['last']}"
                    .toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
              Gap(10),

              CustomText(
                text: " ${savedAddress['address']}".toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
              Gap(10),

              CustomText(
                text: "${savedAddress['city']}".toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
              Gap(10),

              CustomText(
                text: "${savedAddress['phone']}".toUpperCase(),
                color: Colors.black38,
                size: 16,
              ),
            ],
          ),
      SvgPicture.asset("assets/svgs/arrow.svg"),
        ],
      ),
    );
  }
}
