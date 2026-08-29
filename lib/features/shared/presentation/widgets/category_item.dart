import 'package:ecommerce/app/asset_paths.dart';
import 'package:ecommerce/features/products/presentation/screens/products_by_category_screen.dart';
import 'package:flutter/material.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/extensions/utility_extension.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, ProductsByCategoryScreen.name,
            arguments: 'Electronics'
        );
      },
      child: Column(
        spacing: 8,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor.themeColor.withAlpha(30),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(
              AssetPaths.dummyImagePng,
              height: 48,
              width: 48,
              cacheWidth: 200,
              fit: BoxFit.cover,
            ),
          ),
          Text(
            _getTitle('Electronics'), style: context.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColor.themeColor,
          ),
          ),
        ],
      ),
    );
  }

  String _getTitle(String category){
    if (category.length>10){
      return '${category.substring(0,7)}..';
    } else {
      return category;
    }
  }
}