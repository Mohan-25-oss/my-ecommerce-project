import 'package:ecommerce/app/app_colors.dart';
import 'package:ecommerce/app/constants.dart';
import 'package:ecommerce/features/products/widgets/product_details/product_image_carousel.dart';
import 'package:flutter/material.dart';

import '../../widgets/product_details/price_and_add_to_cart.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});


  static const String name = '/product-details';

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: Column(
        children: [
          Expanded(child: Column(
            children: [
              ProductImageCarousel(),
            ],
          )),
          PriceAndAddToCartSection(),
        ],
      ),
    );
  }
}


