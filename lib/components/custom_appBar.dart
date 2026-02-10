import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/Colors.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({super.key,required this.isBlack});
final bool isBlack ;

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(80);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        shadowColor: Colors.transparent,
        foregroundColor:  Colors.transparent,
        surfaceTintColor:  Colors.transparent,

        centerTitle: true,
        leadingWidth: 25,
        leading: SvgPicture.asset("assets/SVG/Menu.svg",height: 1,color: isBlack?Colors.white:Colors.black,),
        title: SvgPicture.asset("assets/logo/Logo.svg",height: 40,color: isBlack?Colors.white:Colors.black,),
        actions: [
          SvgPicture.asset("assets/SVG/Search.svg",color: isBlack ?Colors.white:Colors.black,),
          Gap(20),
          SvgPicture.asset("assets/SVG/shopping bag.svg",color: isBlack ?Colors.white:Colors.black,),
        ],
      ),
    );
  }


  
}
