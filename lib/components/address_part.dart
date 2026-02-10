import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';

class AddressPart extends StatefulWidget {
  AddressPart({super.key,required this.dataAddress,required this.senddata});
  var dataAddress ;
  var senddata ;
  @override
  State<AddressPart> createState() => _AddressPartState();
}

class _AddressPartState extends State<AddressPart> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.dataAddress != null ?Gap(5):Gap(0),
        widget.dataAddress != null ?GestureDetector(
          onTap: (){
            widget.senddata ();
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: "${widget.dataAddress["firstname"]} ${widget.dataAddress["lastname"]}".toUpperCase(), fontSize: 18, color: Color(0xFF1A1A1A)),
                    Gap(5),
                    CustomText(text: widget.dataAddress["address"], fontSize: 14, color: Color(0xFF555555)),
                    Gap(2),
                    CustomText(text: widget.dataAddress["city"], fontSize: 14, color: Color(0xFF555555)),
                    Gap(2),
                    CustomText(text: widget.dataAddress["phone"], fontSize: 14, color: Color(0xFF555555)),


                  ],
                ),
                Icon(Icons.navigate_next,size: 25,color: Color(0xFF333333),)
              ],
            ),
          ),
        ):Gap(0),
      ],
    );
  }
}
