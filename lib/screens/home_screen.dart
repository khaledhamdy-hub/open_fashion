import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/Colors.dart';
import 'package:open_fashion/components/custom_appBar.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/models/may_like_model.dart';
import 'package:open_fashion/models/product_model.dart';
import 'package:open_fashion/screens/checkout.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<ProductModel> product = ProductModel.productList;
  List<MayLikeModel> mayLike = MayLikeModel.mayLikeList;
  int length = 5;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: CustomAppbar(isBlack: true),

      body: Stack(
        children: [
          /// 10
          Positioned(
            top: 30,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              "assets/Texts/10.svg",
              height: 125.2817153930664,
              width: 173.6627960205078,
            ),
          ),

          /// October
          Positioned(
            top: 60,
            left: 30,
            right: 0,
            child: SvgPicture.asset("assets/Texts/October.svg", height: 35),
          ),

          /// Collection
          Positioned(
            top: 107,
            left: 30,
            right: 0,
            child: SvgPicture.asset("assets/Texts/Collection.svg", height: 10),
          ),

          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Gap(138),
                      Image.asset("assets/cover/image 20.png"),
                      Gap(30),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: product.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio:0.51,
                          crossAxisSpacing: 12
                        ),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => Checkout(page: index,),));
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  product[index].image!,
                                ),
                                Gap(10),
                                CustomText(text: product[index].title!, fontSize: 15, color: Colors.white),
                                Gap(5),
                                CustomText(text: product[index].subTitle!, fontSize: 13, color: Colors.grey),
                                Gap(5),
                                CustomText(text: r"$ ""${product[index].price!}", fontSize: 20, color: Colors.redAccent.shade100),

                              ],
                            ),
                          );
                        },
                      ),
                      CustomText(text: 'YOU MAY ALSO LIKE', fontSize: 22, color: Colors.white),
                      Gap(10),
                      Image.asset("assets/cover/12.png"),
                      Gap(30),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                           children: List.generate(mayLike.length, (index) {
                             return Padding(
                               padding: const EdgeInsets.symmetric(horizontal: 8.0),
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Image.asset(mayLike[index].image,height: 300),
                                   Gap(15),
                                   CustomText(text: mayLike[index].title, fontSize: 15, color: Colors.white),
                                 ],
                               ),
                             );
                           },),
                        ),
                      ),
                      Gap(60),
                  
                      Container(
                        alignment: Alignment.center,
                        height: 340,
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Gap(20),
                               Row(
                                 mainAxisAlignment: MainAxisAlignment.center,
                                 children: [
                                   Image.asset("assets/cover2/twitter.png",color: Colors.white,),
                                   Gap(60),
                                   Image.asset("assets/cover2/insta.png",color: Colors.white,),
                                   Gap(60),
                                   Image.asset("assets/cover2/youtube.png",color: Colors.white,),
                                 ],
                               ),
                            Gap(40),
                            Image.asset("assets/cover/12.png"),
                            Gap(20),
                            CustomText(text: 'support@openui.design', fontSize: 16, color: Colors.white),
                            Gap(10),
                            CustomText(text: '+60 825 876', fontSize: 16, color: Colors.white),
                            Gap(10),
                            CustomText(text: '08:00 - 22:00 - Everyday', fontSize: 16, color: Colors.white),
                           Gap(20),
                            Image.asset("assets/cover/12.png"),
                            Gap(40),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(text: "About", fontSize: 16, color: Colors.white),
                                Gap(60),
                                CustomText(text: "Contact", fontSize: 16, color: Colors.white),
                                Gap(60),
                                CustomText(text: "Blog", fontSize: 16, color: Colors.white),
                              ],
                            ),
                          ],
                        ),
                      ),
                  
                    ],
                  ),
                ),
                Container(
                    alignment: Alignment.center,
                    height: 70,
                    width: double.infinity,
                    color: Colors.grey.shade900,
                    child:
                    Padding(
                      padding: const EdgeInsets.only(bottom: 18.0),
                      child: CustomText(text: "Copyright© OpenUI All Rights Reserved.", fontSize: 12, color: CupertinoColors.inactiveGray),
                    )
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
