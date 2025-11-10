import 'package:clothes_store/models/product_model.dart';
import 'package:clothes_store/screens/update_product.dart';
import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  CustomCard({super.key, required this.product});
  ProductModel product;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, UpdateProduct.id, arguments: product);
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.grey.withValues(alpha: 0.2),
                  offset: Offset(10, 10),
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Card(
              elevation: 10,
      
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
      
                  children: [
                    Text(
                      product.title.substring(0, 8),
                      style: TextStyle(fontSize: 16),
                    ),
      
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '\$${product.price}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
      
                        Icon(Icons.star),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
      
          Positioned(
            right: 30,
            top: -60,
      
            child: Image.network(product.image, height: 130, width: 100),
          ),
        ],
      ),
    );
  }
}
