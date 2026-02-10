import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:open_fashion/components/custom_appBar.dart';
import 'package:open_fashion/components/custom_button.dart';
import 'package:open_fashion/components/custom_textformfield.dart';
import 'package:open_fashion/components/header.dart';


class AddAddress extends StatefulWidget {
   AddAddress({super.key,this.getData});
   var getData ;

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
final GlobalKey<FormState> formKey = GlobalKey<FormState>();

   TextEditingController? firstname = TextEditingController();

   TextEditingController? lastname = TextEditingController();

   TextEditingController? address = TextEditingController();

   TextEditingController? city = TextEditingController();

   TextEditingController? phone = TextEditingController();

   @override
  void initState() {
     if(widget.getData != null){
       firstname!.text = widget.getData["firstname"] ?? "";
       lastname!.text = widget.getData["lastname"] ;
       address!.text = widget.getData["address"] ?? "";
       city!.text = widget.getData["city"] ?? "";
       phone!.text = widget.getData["phone"] ?? "";
     }
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppbar(isBlack: false),
      body: Form(
        key:formKey ,
        child: Container(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Column(
              children: [
                Header(text: "Add shipping adress",space: 2,),

                /// name
                Row(
                  children: [
                    Expanded(child: CustomTextformfield(hint: "First name",controller:firstname ,)),
                    Gap(15),
                    Expanded(child: CustomTextformfield(hint: "Last name",controller: lastname,)),

                  ],
                ),
                Gap(30),

                /// address
                CustomTextformfield(hint: "Address",controller: address,),
                Gap(30),

                /// city
                CustomTextformfield(hint: "City",controller: city,),
                Gap(30),

                ///city & code
                Row(
                  children: [
                    Expanded(child: CustomTextformfield(hint: "State",)),
                    Gap(15),
                    Expanded(child: CustomTextformfield(hint: "ZIP code",)),

                  ],
                ),
                Gap(30),

                /// phone number
                CustomTextformfield(hint: "Phone number",controller: phone,)

              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomButton(onTap: (){
        if(formKey.currentState!.validate()){
          final data ={
            "firstname":firstname!.text,
            "lastname":lastname!.text,
            "address":address!.text,
            "city":city!.text,
            "phone":phone!.text,
          };
          Navigator.pop(context,data);
        }
      }, text: "add now".toUpperCase(), icon: "",isthereIcon: false,),
    );
  }
}
