import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/core/colors.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key, required this.isBlackk});
  final bool isBlackk; // Example condition, replace with your logic

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    bool isBlack = isBlackk; // Example condition, replace with your logic
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
        backgroundColor: isBlack ? AppColors.primary : Colors.white,
        leadingWidth: 25,
        leading: SvgPicture.asset(
          "assets/svgs/Menu.svg",
          // ignore: deprecated_member_use
          color: isBlack ? Colors.white : AppColors.primary,
        ),
        centerTitle: true,
        title: SvgPicture.asset(
          "assets/logo/Logo-bg.svg",
          // ignore: deprecated_member_use
          color: isBlack ? Colors.white : AppColors.primary,
        ),
        actions: [
          //assets\svgs\shopping bag.svg
          SvgPicture.asset(
            "assets/svgs/Search.svg",
            // ignore: deprecated_member_use
            color: isBlack ? Colors.white : AppColors.primary,
          ),
          Gap(20),
          SvgPicture.asset(
            "assets/svgs/shopping.svg",
            // ignore: deprecated_member_use
            color: isBlack ? Colors.white : AppColors.primary,
          ),
        ],
      ),
    );
  }
}
