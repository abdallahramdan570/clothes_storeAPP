import 'package:clothes_store/models/product_model.dart';
import 'package:clothes_store/services/get_all_product_service.dart';
import 'package:clothes_store/widgets/costom_card.dart';
import 'package:flutter/material.dart';

class HomePages extends StatelessWidget {
  const HomePages({super.key});
  static const String id = 'home_pages';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'New Trend',

          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},

            icon: Icon(Icons.shopping_cart, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 75, left: 20, right: 20),
        child: FutureBuilder<List<ProductModel>>(
          future: AllProductService().getAllproducts(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List<ProductModel> products = snapshot.data!;
              return GridView.builder(
                clipBehavior: Clip.none,
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 80,
                  crossAxisSpacing: 20,
                  childAspectRatio: 2 / 1.8,
                ),

                itemBuilder: (context, index) =>
                    CustomCard(product: products[index]),
              );
            }
            if (snapshot.hasError) {
              // اعرض رسالة الخطأ للمطور
              return Center(child: Text('Error: ${snapshot.error}'));
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
