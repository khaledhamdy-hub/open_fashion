import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_appBar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/header.dart';

class AddCard extends StatefulWidget {
   AddCard({super.key,this.getVisa});
 var getVisa;
  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';
  bool isCvvFocused = true;
  bool useGlassMorphism = false;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isBlack: false),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [
              Header(text: "Payment method", space: 4),
              Gap(13),

              /// visa
              CreditCardWidget(
                cardNumber: cardNumber,
                expiryDate: expiryDate,
                cardHolderName: cardHolderName,
                cvvCode: cvvCode,
                showBackView: isCvvFocused,
                onCreditCardWidgetChange: (v) {},
                cardBgColor: Colors.black,
                isHolderNameVisible: true,
                obscureCardCvv: false,
              ),
              CreditCardForm(
                cardNumber: widget.getVisa == null ?cardNumber : widget.getVisa["cardNumber"],
                expiryDate: widget.getVisa == null ?cardNumber : widget.getVisa["expiryDate"],
                cardHolderName: widget.getVisa == null ?cardNumber : widget.getVisa["cardHolderName"],
                cvvCode: widget.getVisa == null ?cardNumber : widget.getVisa["cvvCode"],
                onCreditCardModelChange: onCreditCardModelChange,
                formKey: formKey,
                isCardHolderNameUpperCase: true,
                enableCvv: true,
                obscureCvv: false,
                obscureNumber: false,
              ),
            ],
          ),
        ),
      ),
        /// button
        bottomNavigationBar: CustomButton(onTap: (){
           if (formKey.currentState!.validate()) {
             final data = {
               "cardNumber": cardNumber,
               "expiryDate": expiryDate,
               "cardHolderName": cardHolderName,
               "cvvCode": cvvCode,
             };
             Navigator.pop(context, data);
           }
        }, text: "Add Card".toUpperCase(), icon: "assets/SVG/checkout.svg",isthereIcon: false,)
    );
  }
  void onCreditCardModelChange(CreditCardModel? creditCardModel) {
    setState(() {
      cardNumber = creditCardModel!.cardNumber;
      expiryDate = creditCardModel.expiryDate;
      cardHolderName = creditCardModel.cardHolderName;
      cvvCode = creditCardModel.cvvCode;
      isCvvFocused = creditCardModel.isCvvFocused;

    });
  }
}
