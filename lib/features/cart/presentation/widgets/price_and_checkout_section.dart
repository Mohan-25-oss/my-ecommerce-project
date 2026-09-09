import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app/app_colors.dart';
import '../../../../../app/constants.dart';
import '../providers/cart_list_provider.dart';

class PriceAndCheckoutSection extends StatelessWidget {
  const PriceAndCheckoutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.themeColor.withAlpha(30),
        borderRadius: .only(topLeft: .circular(16), topRight: .circular(16)),
      ),
      padding: .all(16),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Text('Total Price', style: TextStyle(fontWeight: .w600)),
              Text(
                '${Constants.takaSign}${context.read<CartListProvider>().totalPrice()}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: .w600,
                  color: AppColor.themeColor,
                ),
              ),
            ],
          ),
          SizedBox(
            width: 120,
            child: FilledButton(onPressed: () {}, child: Text('Checkout')),
          ),
        ],
      ),
    );
  }
}