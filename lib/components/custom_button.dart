import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';


class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onTap, required this.text, required this.icon , this.isthereIcon = true});
  final Function() onTap;
  final String text , icon ;
  final bool isthereIcon ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        width: double.infinity,
        color: Color(0xFF000000),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           isthereIcon ? SvgPicture.asset(icon,height: 30,):SizedBox(),
            isthereIcon ?  Gap(15):Gap(0),
            CustomText(text: text, fontSize: 18, color: Color(0xFFFCFCFC)),
          ],
        ),
      ),
    );
  }
}
