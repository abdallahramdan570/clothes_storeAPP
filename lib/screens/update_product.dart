// import 'package:clothes_store/models/product_model.dart';
// import 'package:clothes_store/screens/homePages.dart';
// import 'package:clothes_store/services/updata_product.dart';
// import 'package:clothes_store/widgets/custom_buttom.dart';
// import 'package:clothes_store/widgets/custom_textField.dart';
// import 'package:flutter/material.dart';

// class UpdateProduct extends StatefulWidget {
//   static const String id = 'update product';

//   String? name, description, price, image;

//   UpdateProduct({
//     super.key,
//     this.name,
//     this.description,
//     this.price,
//     this.image,
//   });

//   @override
//   State<UpdateProduct> createState() => _UpdateProductState();
// }

// class _UpdateProductState extends State<UpdateProduct> {
//   @override
//   Widget build(BuildContext context) {
//     ProductModel product =
//         ModalRoute.of(context)!.settings.arguments as ProductModel;
//     return Scaffold(
//       resizeToAvoidBottomInset: true,

//       appBar: AppBar(
//         title: Text(
//           'Update Product',
//           style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         elevation: 0,
//         backgroundColor: Colors.white,
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               SizedBox(height: 150),
//               CustumFormTextfield(
//                 onChanged: (data) {
//                   name = data;
//                 },
//                 hintText: 'Name',
//               ),
//               SizedBox(height: 20),
//               CustumFormTextfield(
//                 onChanged: (data) {
//                   description = data;
//                 },
//                 hintText: 'description',
//               ),
//               SizedBox(height: 20),
//               CustumFormTextfield(
//                 onChanged: (data) {
//                   price = (data);
//                 },
//                 hintText: 'Price',
//                 inputType: TextInputType.number,
//               ),
//               SizedBox(height: 20),
//               CustumFormTextfield(
//                 onChanged: (data) {
//                   image = data;
//                 },
//                 hintText: 'image',
//               ),
//               SizedBox(height: 40),

//               CostumBotton(
//                 text: 'Update Product',
//                 onTap: () {
//                   UpdataProductService().updataProduct(
//                     title: widget.name ?? product.title,
//                     price: widget.price ?? product.price.toString(),
//                     descrip: widget.description ?? product.description,
//                     image: widget.image ?? product.image,
//                     category: product.category,
//                   );
//                 },
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:clothes_store/models/product_model.dart';
import 'package:clothes_store/services/updata_product.dart';
import 'package:clothes_store/widgets/custom_buttom.dart';
import 'package:clothes_store/widgets/custom_textField.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class UpdateProduct extends StatefulWidget {
  static const String id = 'update product';

  const UpdateProduct({super.key});

  @override
  State<UpdateProduct> createState() => _UpdateProductState();
}

class _UpdateProductState extends State<UpdateProduct> {
  String? productName;
  String? description;
  String? price;
  String? image;

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    ProductModel product =
        ModalRoute.of(context)!.settings.arguments as ProductModel;

    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text(
            'Update Product',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 150),
                CustumFormTextfield(
                  onChanged: (data) {
                    productName = data;
                  },
                  hintText: 'Name',
                ),
                const SizedBox(height: 20),
                CustumFormTextfield(
                  onChanged: (data) {
                    description = data;
                  },
                  hintText: 'Description',
                ),
                const SizedBox(height: 20),
                CustumFormTextfield(
                  onChanged: (data) {
                    price = data;
                  },
                  hintText: 'Price',
                  inputType: TextInputType.number,
                ),
                const SizedBox(height: 20),
                CustumFormTextfield(
                  onChanged: (data) {
                    image = data;
                  },
                  hintText: 'Image URL',
                ),
                const SizedBox(height: 40),
                CostumBotton(
                  text: 'Update Product',
                  onTap: () async {
                    setState(() {
                      isLoading = true;
                    });
                    
                    try {
                await      updateproduct(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('✅ Product Updated Successfully!'),
                        ),
                      );
                    } catch (e) {
                      print(e.toString());
                    }

                    setState(() {
                      isLoading = false;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> updateproduct(ProductModel product) async {
    await UpdataProductService().updataProduct(
      id: product.id,
      title: productName == null ? product.title : productName!,
      price: price == null ? product.price.toString() : price!,
      descrip: description == null ? product.description : description!,
      image: image == null ? product.image : image!,
      category: product.category,
    );
  }
}
