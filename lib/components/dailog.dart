import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_text.dart';

class CustomDailog extends StatelessWidget {
  const CustomDailog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      height: 480,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            GestureDetector(
              child: Align(
                alignment: Alignment.centerRight,
                child: Icon(CupertinoIcons.clear),
              ),
              onTap: () => Navigator.pop(context),
            ),
            Gap(20),
            CustomText(
              text: "Payment successful",
              size: 19,
              color: Colors.black,
            ),

            Gap(10),
            SvgPicture.asset('assets/pop/done.svg', width: 60),
            Gap(20),
            CustomText(
              text: "Payment successful",
              size: 19,
              color: Colors.black,
            ),

            Gap(5),
            CustomText(
              text: "Payment successful",
              size: 13,
              color: Colors.black,
            ),

            Gap(20),
            Image.asset(
              'assets/svgs/line.png',
              color: Colors.black,
              width: 120,
            ),
            Gap(20),
            CustomText(
              text: "Payment successful",
              size: 19,
              color: Colors.black,
            ),

            Gap(20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/pop/emogi1.svg'),

                Gap(20),
                SvgPicture.asset('assets/pop/emogi2.svg'),
                Gap(20),
                SvgPicture.asset('assets/pop/emogi3.svg'),
              ],
            ),

            Spacer(),
            Row(
              children: [
                Expanded(
                  child: Button(
                    isSvgg: false,
                    title: 'Submit',
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                  ),
                ),

                Gap(20),
                Expanded(
                  child: Button(
                    isSvgg: false,
                    title: 'Cancel',
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
