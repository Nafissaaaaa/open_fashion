import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/core/colors.dart';

class Button extends StatelessWidget {
  const Button({super.key, required this.isSvgg, required this.title, required this.onTap});

  final bool isSvgg;
  final String title;
  final Function()? onTap; // Example condition to check if it's an SVG button

  @override
  Widget build(BuildContext context) {
    bool isSvg = isSvgg; // Example condition to check if it's an SVG button
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.primary,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 13),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isSvg
                  ? SvgPicture.asset("assets/svgs/aMenu.svg", width: 20)
                  : SizedBox.shrink(),
              Gap(10),
              CustomText(text: title.toUpperCase(), size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
