import 'package:clothes_store/helper/api.dart';
import 'package:clothes_store/models/product_model.dart';

class UpdataProductService {
  Future<ProductModel> updataProduct({
    required String title,
    required String price,
    required String descrip,
    required String image,
    required int id,
    required String category,
  }) async {
    print('product  id= $id');
    Map<String, dynamic> data = await Api().put(
      url: "https://fakestoreapi.com/products/$id",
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
