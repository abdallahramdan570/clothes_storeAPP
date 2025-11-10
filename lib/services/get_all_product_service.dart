import 'dart:convert';

import 'package:clothes_store/helper/api.dart';
import 'package:clothes_store/models/product_model.dart';
import 'package:http/http.dart' as http;

class AllProductService {
  Future<List<ProductModel>> getAllproducts() async {
 
 List <dynamic>data = await  Api().get(url: "https://fakestoreapi.com/products"); 


      List<ProductModel> productslist = [];
      for (int i = 0; i < data.length; i++) {
        productslist.add(
          ProductModel.fromJson(data[i]));
      }
      return productslist;
    

  }
}