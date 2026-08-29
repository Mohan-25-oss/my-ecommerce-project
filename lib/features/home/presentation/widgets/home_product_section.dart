import 'package:flutter/material.dart';

import '../../../shared/presentation/widgets/product_item.dart';

class HomeProductSection extends StatelessWidget {
  const HomeProductSection({super.key, required this.products});

  final List<String> products;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.builder(
        itemCount: 10,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index){
            return ProductItem();
          }),
    );

  }
}


