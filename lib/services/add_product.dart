import 'package:clothes_store/helper/api.dart';
import 'package:clothes_store/models/product_model.dart';
import 'package:http/http.dart' as http;

class AddProduct {
  Future<ProductModel> addProduct({
    required String title,
    required String price,
    required String descrip,
    required String image,
    required String category,
  }) async {
    Map<String, dynamic> data = await Api().post(
      url: "https://fakestoreapi.com/products",

      body: {
        'title': title,
        'price': price,
        'description': descrip,
        'image': image,
        'category': category,
      },
    );

    return ProductModel.fromJson(data);
  }
}
