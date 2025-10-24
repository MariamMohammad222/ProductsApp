import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
   final TextEditingController ?controller;
   final String hintText;
   final IconButton ?icon;
   final String ? Function (String?)? validator;
   final bool obscureText;
   const CustomTextFormField({super.key,required this.hintText,this.controller,this.validator,this.obscureText = false, this.icon});

  @override
  Widget build(BuildContext context) {
    return 
      
       TextFormField(
        
        obscureText: obscureText,
        validator: validator,
        controller: controller,
        decoration: InputDecoration(
          suffixIcon: icon,
          hint: Text(hintText),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            
          ),
        ),
      );
  }
}