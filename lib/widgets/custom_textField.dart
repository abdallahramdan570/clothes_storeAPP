import 'package:flutter/material.dart';

class CustumFormTextfield extends StatelessWidget {
  CustumFormTextfield({super.key, this.hintText, this.onChanged,   this.inputType});
  String? hintText;
  Function(String)? onChanged;
 TextInputType?  inputType;
  @override
  Widget build(BuildContext context) {
    return TextField(
     
      keyboardType: inputType ,
      onChanged: onChanged,
      style: TextStyle(color: Colors.black, fontSize: 20),
      cursorColor: Colors.amber,
      obscureText: hintText == "Password" ? true : false,
      decoration: InputDecoration(
        // filled: true,
        label: Text(
          hintText!,
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey, fontSize: 20),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        
          borderSide: BorderSide(color: Colors.blue, width: 6),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey, width: 3),
        ),
      ),
    );
  }
}
