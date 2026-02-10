import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/screens/home_screen.dart';


class DialogWidget extends StatefulWidget {
   DialogWidget({super.key});

  @override
  State<DialogWidget> createState() => _DialogWidgetState();
}

class _DialogWidgetState extends State<DialogWidget> {
List<String> rate = [
  "assets/SVG/sad.svg",
  "assets/SVG/normal.svg",
  "assets/SVG/happy.svg",
];

int isSelected =-1;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(8),
        height: 475,
        width: 343,
        color: Colors.white,
        child: Column(
          children: [
            Row(mainAxisAlignment:MainAxisAlignment.end,children: [GestureDetector(onTap:(){Navigator.pop(context);},child: Icon(CupertinoIcons.xmark,size: 20,))],),
            Gap(10),
            CustomText(text: "Payment success".toUpperCase(), fontSize: 18, color: Colors.black,space: 5,),
            Gap(50),
            SvgPicture.asset("assets/SVG/dialog.svg"),
            Gap(30),
            CustomText(text: "Your payment was success", fontSize: 18, color: Color(0xFF333333)),
            Gap(10),
            Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
              CustomText(text: "Payment ID", fontSize: 15, color: Color(0xFF555555)),
                Gap(7),
                CustomText(text: "15263541", fontSize: 15, color: Color(0xFF333333)),
            ],),
            Gap(25),
            Image.asset("assets/cover/12.png",color: Colors.black,),
            Gap(25),
            CustomText(text: "Rate your purchase", fontSize: 18, color: Color(0xFF333333)),
            Gap(20),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(rate.length, (index) {
                return GestureDetector(onTap:(){setState(() {
                  isSelected = index;
                });},child: SvgPicture.asset(rate[index],height: 30,width: 30,color: isSelected == index ?Colors.redAccent :Colors.grey,));
              },)
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Custom_Butt(Colors.white, "Submit".toUpperCase(), Colors.black, (){Navigator.pop(context);}),
                Gap(10),
                Custom_Butt(Colors.black, "Back to home".toUpperCase(), Colors.white, (){Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));})
              ],
            ),
            Gap(20)

          ],
        ),
      ),
    );
  }
}
Widget Custom_Butt (Color color,String text,Color textColor,Function() onTap){
  return GestureDetector(
    onTap: onTap,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      height: 48,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: CupertinoColors.inactiveGray)
      ),
      child:
      CustomText(text: text, fontSize: 16, color: textColor),
    ),
  );
}