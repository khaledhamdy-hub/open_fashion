import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/address_part.dart';
import 'package:open_fashion/components/card_widget.dart';
import 'package:open_fashion/components/custom_appBar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/components/header.dart';
import 'package:open_fashion/models/product_model.dart';
import 'package:open_fashion/screens/add_address.dart';
import 'package:open_fashion/screens/add_card.dart';
import 'package:open_fashion/screens/checkout.dart';

import '../components/dialog.dart';



class PlaceOrder extends StatefulWidget {
   PlaceOrder({super.key, required this.total,required this.page,required this.number});
   int page , number;
  final int total ;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  final List<ProductModel> product = ProductModel.productList;
  /// address
  var dataAddress ;
 void getData ()async{
   final data = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddress(),));
   if(data != null ){
     setState(() {
       dataAddress = data;
     });
   }
 }
  void senddata ()async{
    final data = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddAddress(getData: dataAddress,),));
    if(data != null ){
      setState(() {
        dataAddress = data;
      });
    }
  }



  /// visa
  var datavisa = null;
  void getVisa ()async{
   final data = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddCard(),));
   if(data != null ) {
     setState(() {
       datavisa = data;
     });
   }
  }
  void sendVisa ()async{
    final data = await Navigator.push(context, MaterialPageRoute(builder: (context) => AddCard(getVisa: datavisa,),));
    if(data != null ) {
      setState(() {
        datavisa = data;
      });
    }
  }

  @override
  void initState() {

    // TODO: implement initState
    super.initState();
  }
  @override

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlack: false),
      body: Container(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(text: "CHECKOUT"),

              /// add
              (dataAddress == null || datavisa == null) ?CustomText(text: "Shipping adress".toUpperCase(), fontSize: 14, color: Color(0xFF888888)):Gap(0),
              AddressPart(dataAddress: dataAddress,senddata: senddata,),
              Gap(20),
              dataAddress == null ?button_widget("Add shipping adress", "",CupertinoIcons.plus,(){getData();}):Gap(0),


              /// SHIPPING METHOD
              dataAddress == null || datavisa == null ?Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(25),
                  CustomText(text: "Shipping Method".toUpperCase(), fontSize: 14, color: Color(0xFF888888)),
                  Gap(10),
                  button_widget("Add shipping adress", "free",Icons.keyboard_arrow_down,(){
                    print(datavisa);
                  }),
                  Gap(25),
                ],
              ):Gap(0),

              /// PAYMENT METHOD
              
              //before
              datavisa == null?Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: "Payment method".toUpperCase(), fontSize: 14, color: Color(0xFF888888)),
                  Gap(10),
                  button_widget("select payment method", "",Icons.keyboard_arrow_down,(){getVisa ();}),
                ],
              ):Gap(0),
             
              //after
              datavisa != null ?GestureDetector(
                onTap: (){
                  sendVisa ();
                },
                child: Column(
                  children: [
                    Divider(color: Colors.grey.shade300,thickness: 1.5,),
                    Gap(20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        children: [
                          SvgPicture.asset("assets/SVG/visa.svg"),
                          Gap(15),
                          CustomText(text: "Master Card ending", fontSize: 14, color: Color(0xFF17181A)),
                          Gap(10),
                          CustomText(
                            text:
                            "••••${datavisa["cardNumber"].toString().substring(datavisa["cardNumber"].toString().length - 2)}",
                            fontSize: 14,
                            color: const Color(0xFF17181A),
                          ),Spacer(),
                          Icon(Icons.navigate_next,size: 25,)
                        ]
                      ),
                    ),
                    Gap(20),
                    Divider(color: Colors.grey.shade300,thickness: 1.5,),
                  ],
                ),
              ):Gap(0),
              Gap(20),
              /// card
              (dataAddress == null || datavisa == null) ? Gap(0):CardWidget(page: widget.page, number: widget.number,onChange: (val) {setState(() {
        widget.number = val;
        });}),
              Spacer(),

              ///Total
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: "TOTAL", fontSize: 16, color: Color(0xFF333333)),
                  CustomText(text:  r"$ "
                  "${product[widget.page].price!* widget.number}", fontSize: 18, color: Color(0xFFDD8560)),

                ],
              ),
              Gap(20),

            ],
          ),
        ),
      ),
        /// button
        bottomNavigationBar: CustomButton(onTap: (){
        showDialog(barrierDismissible: false,context: context, builder: (context) {
          return DialogWidget();
        },);
        }, text: "Place order".toUpperCase(), icon: "assets/SVG/checkout.svg")
    );
  }
}
Widget button_widget (String text,String free, IconData icon ,Function() onTap){
  return  GestureDetector(
    onTap: onTap,
    child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        height: 48,
        decoration: BoxDecoration(
          color: Color(0xFFF9F9F9),
          borderRadius: BorderRadius.circular(44),
        ),
        child: Row(
          children: [
            CustomText(text: text, fontSize: 16, color: Color(0xFF555555)),
            Spacer(),
            CustomText(text: free.toUpperCase(), fontSize: 14, color: Color(0xFF555555)),
            Gap(15),
            Icon(icon,color:Color(0xFF555555) ,size: 23,)
          ],)
    ),
  );

}
