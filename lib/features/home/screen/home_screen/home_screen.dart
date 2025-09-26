import 'package:ecommerce_mobile/features/home/model/item_model.dart';
import 'package:ecommerce_mobile/features/home/screen/detail_screen/detail_screen.dart';
import 'package:ecommerce_mobile/features/home/screen/main_screen.dart';
import 'package:ecommerce_mobile/preference/assets.dart';
import 'package:ecommerce_mobile/preference/color.dart';
import 'package:ecommerce_mobile/preference/icomoon_icons.dart';
import 'package:ecommerce_mobile/features/home/widget/food_item.dart';
import 'package:flutter/material.dart';

part 'sections/header_section.dart';
part 'sections/recommended_combo_section.dart';
part 'sections/filtered_item_section.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key, required this.name});

  final String? name;

  final List<String> category = [
    'Hottest',
    'Popular',
    'Top',
    'Must Linked',
    'Recently Added',
    'Newest',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
        child: ListView(
          children: [
            HeaderSection(name: name),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Search for fruit salad combo',
                      prefixIcon: Icon(
                        Icomoon.biSearch,
                        color: Color(0xffC2BDBD),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icomoon.rivetIconsFilter,
                  size: 24,
                  color: MainColor.primaryColor,
                ),
              ],
            ),
            SizedBox(height: 35),
            RecommendedComboSection(),
            SizedBox(height: 60),
            FilteredItemSection(category: category),
          ],
        ),
      ),
      bottomNavigationBar: MainScreen(
        
      ),
    );
  }
}


