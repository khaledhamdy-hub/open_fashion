import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/Colors.dart';
import 'package:open_fashion/components/card_widget.dart';
import 'package:open_fashion/components/custom_appBar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/components/header.dart';
import 'package:open_fashion/models/product_model.dart';
import 'package:open_fashion/screens/place_order.dart';

class Checkout extends StatefulWidget {
  const Checkout({super.key, required this.page});

  final int page;

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  final List<ProductModel> product = ProductModel.productList;
  int number = 1;





  @override
  void initState() {
    print(widget.page);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlack: false),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Header(text: "CHECKOUT"),

            /// card
            CardWidget(page: widget.page, number: number,onChange: (val) {setState(() {
              number = val;
            });},),
            Gap(20),


            ///promo code
            Divider(color: Colors.grey.shade300,thickness: 1,),
            Gap(5),
            SizedBox(
              height: 44,
              child: Row(
                children: [
                  Gap(30),
                  SvgPicture.asset("assets/SVG/Promo.svg",height: 20,),
                  Gap(15),
                  CustomText(text: "Add promo code", fontSize: 17, color: Color(0xFF000000))
                ],
              ),
            ),
            Gap(5),
            /// delivery
            Divider(color: Colors.grey.shade300,thickness: 1,),
            Gap(5),
            SizedBox(
              height: 44,
              child: Row(
                children: [
                  Gap(34),
                  SvgPicture.asset("assets/SVG/delivery.svg",height: 30,),
                  Gap(15),
                  CustomText(text: "Delivery", fontSize: 17, color: Color(0xFF000000)),
                  Spacer(),
                  CustomText(text: "Free", fontSize: 17, color: Colors.grey),
                  Gap(20)

                ],
              ),
            ),
            Gap(5),
            Divider(color: Colors.grey.shade300,thickness: 1,),

            Spacer(),

            ///Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "EST. TOTAL", fontSize: 16, color: Color(0xFF333333)),
                CustomText(text: r"$ "
                    "${(product[widget.page].price!* number).toInt()}", fontSize: 18, color: Color(0xFFDD8560)),

              ],
            ),
            Gap(20),
          ],
        ),
      ),
      /// button
      bottomNavigationBar: CustomButton(onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (context) => PlaceOrder(number: number,page: widget.page,total: (product[widget.page].price!* number).toInt(),)));
      }, text: "CHECKOUT", icon: "assets/SVG/checkout.svg")
    );
  }
}

Widget minus_plus(IconData icon, Function() onTap) {
  return GestureDetector(
    onTap: () {
      onTap();
    },
    child: Container(
      alignment: Alignment.center,
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.transparent,
        border: Border.all(color: Color(0xFFC4C4C4), width: 1),
      ),
      child: Icon(icon, color: Color(0xFF555555), size: 20),
    ),
  );
}