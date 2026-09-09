import 'package:ecommerce/features/shared/presentation/providers/main_nav_holder_provider.dart';
import 'package:ecommerce/features/home/presentation/widgets/home_category_section.dart';
import 'package:ecommerce/features/home/presentation/widgets/home_product_section.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_carousel_slider.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            //spacing: 8,
              children: [
                const SizedBox(height: 16,),
                HomeSearchBar(),
                const SizedBox(height: 12,),
                HomeCarouselSlider(),
                const SizedBox(height: 12,),
                HomeSectionHeader(
                  title: 'Category',
                  onTapSeeAll: () {
                    context.read<MainNavHolderProvider>().moveToCategory();
                  },
                ),
                const SizedBox(height: 12,),
                HomeCategorySection(),
                const SizedBox(height: 12,),
                HomeSectionHeader(
                    title: 'Popular',
                    onTapSeeAll: (){
                      context.read<MainNavHolderProvider>().moveToCategory();
                    },
                ),
                const SizedBox(height: 12,),
                HomeProductSection(products: [],),
                HomeSectionHeader(
                  title: 'Special',
                  onTapSeeAll: (){
                    context.read<MainNavHolderProvider>().moveToCategory();
                  },
                ),
                const SizedBox(height: 12,),
                HomeProductSection(products: [],),
                const SizedBox(height: 12,),
                HomeSectionHeader(
                  title: 'New',
                  onTapSeeAll: (){
                    context.read<MainNavHolderProvider>().moveToCategory();
                  },
                ),
                const SizedBox(height: 12,),
                HomeProductSection(products: [],),
                const SizedBox(height: 12,),


              ]
          ),
        ),
      ),
    );
  }
}


