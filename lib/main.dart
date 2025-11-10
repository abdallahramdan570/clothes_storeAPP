import 'package:clothes_store/screens/homePages.dart';
import 'package:clothes_store/screens/update_product.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const StoreApp());
}

class StoreApp extends StatelessWidget {
  const StoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     
      routes: {
        HomePages.id : (context) =>  HomePages(),
      UpdateProduct.id : (context) =>  UpdateProduct(),
      },
      initialRoute:HomePages.id ,
    );
  }
}
