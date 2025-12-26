import 'package:flutter/material.dart';
import 'package:store_app/models/product_model.dart';

class CustomCardWidget extends StatelessWidget {
  CustomCardWidget({super.key, required this.product});
  ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                blurRadius: 40.0,
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 0.0,
                offset: const Offset(10.0, 10.0),
              ),
            ],
          ),
          child: Card(
            color: Colors.white,
            elevation: 10.0,
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title.substring(0, 10),
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  // SizedBox(
                  //   height: 3,
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        r'$' ' ${product.price.toString()}',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.red,
                          )),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: -60.0,
          right: 32.0,
          child: Image.network(
            product.image,
            height: 100.0,
            width: 100.0,
          ),
        ),
      ],
    );
  }
}
