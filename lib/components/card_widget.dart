import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_text.dart';
import 'package:open_fashion/models/product_model.dart';
import 'package:open_fashion/screens/checkout.dart';


class CardWidget extends StatefulWidget {
   CardWidget({super.key,required this.page,required this.number,required this.onChange});
    int page , number;
   final Function(int) onChange;


  @override
  State<CardWidget> createState() => _CardWidgetState();
}

class _CardWidgetState extends State<CardWidget> {
  final List<ProductModel> product = ProductModel.productList;

  @override
  Widget build(BuildContext context) {
    return   Row(
      children: [
        Image.asset(product[widget.page].image!, height: 134),
        Gap(8),
        SizedBox(
          height: 116,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "LAMEREI",
                fontSize: 14,
                color: Color(0xFF000000),
              ),
              Gap(7),
              CustomText(
                text: "Recycle Boucle Knit Cardigan Pink",
                color: Color(0xFF555555),
                fontSize: 12,
              ),
              Gap(12),

              /// number of product
              Row(
                children: [
                  minus_plus(Icons.remove, () {
                    if (widget.number > 1) {
                      widget.onChange(widget.number - 1);
                    };
                  }),

                  Gap(20),

                  CustomText(
                    text: "${widget.number}",
                    fontSize: 14,
                    color: Color(0xFF000000),
                  ),

                  Gap(20),
                  minus_plus(Icons.add, () {
                    widget.onChange(widget.number + 1);
                  }),
                ],
              ),
              Gap(12),

              /// price
              CustomText(
                text:
                r"$ "
                "${product[widget.page].price!}",
                fontSize: 15,
                color: Color(0xFFDD8560),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
