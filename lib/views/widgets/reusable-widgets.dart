import 'package:flutter/material.dart';


Widget textFormField ({
  required TextEditingController controller,
  required String labeltext ,
  required String hinttext , 
  required String? Function(String?)validator,
  required TextInputAction textInputAction,
  required TextInputType textInputType,
  bool ? obscureText ,
   Widget? suffixicon,
    bool? filled ,
    Color ?filledColor,
    double radius= 0.0,
    FocusNode? focusNode 

  //required  Function (String)? onchange, 
}){
  return TextFormField(
    obscureText: obscureText??false,
    focusNode: focusNode,
      controller:controller ,
      textInputAction:textInputAction ,
      keyboardType: textInputType,
      decoration:InputDecoration(
         labelText: labeltext,
         hintText: hinttext,
         filled: filled,
         fillColor: filledColor,
         suffixIcon: suffixicon,
         enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
         borderSide: const BorderSide(
            color: Colors.white
          ) , 
         ),
         focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          borderSide: const BorderSide(
            color: Colors.white
          )
        ),  
      ) ,  
      validator: validator,
      //onChanged: onchange??null 
        ) ;
}

Widget button ({
 required String  text,
 required VoidCallback onPressed, 
 required  BuildContext context,
}){
  return Container(
    width: double.infinity,
    height: 40.0,
    decoration: BoxDecoration(
       borderRadius:BorderRadius.circular(50),
        
    ),
    child: ElevatedButton(
      onPressed:onPressed ,
      style: ElevatedButton.styleFrom(
        backgroundColor: Theme.of(context).primaryColor
      ), 
      child: Text(
        text,
      )
      ),
  );
}





 