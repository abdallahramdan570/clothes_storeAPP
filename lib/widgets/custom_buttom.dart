

import 'package:flutter/material.dart';

class CostumBotton extends StatelessWidget {
 CostumBotton({super.key, required this.text,this.onTap});
  // const CostumBotton({super.key});
  // final String text;
  // final VoidCallback? onTap;
 VoidCallback? onTap;
  String text;
  @override
  Widget build(BuildContext context) {
    return   GestureDetector(onTap: 
    onTap,
      child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Colors.amber,
                ),
                height: 60,
                width: double.infinity,
                child: Center(
                  child: Text(text, style: TextStyle(fontSize: 20)),
                ),
              ),
    );
  }
}