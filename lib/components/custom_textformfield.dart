import 'package:flutter/material.dart';

class CustomTextformfield extends StatelessWidget {
  const CustomTextformfield({super.key,required this.hint,this.controller});
  final String hint ;
  final TextEditingController? controller ;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:controller ,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $hint';
        }
        return null;
      },
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Color(0xFF979797),fontSize: 15,fontFamily: "TenorSans"),
        enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD4D4D4),width: 1.5)),
        focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD4D4D4),width: 1.5)),


      ),
    );
  }
}
