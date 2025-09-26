
import 'package:ecommerce_mobile/components/app_back_button.dart';
import 'package:ecommerce_mobile/features/cart/screen/input_address_screen.dart';
import 'package:ecommerce_mobile/preference/assets.dart';
import 'package:ecommerce_mobile/preference/color.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void showModal() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.45,
          child: InputAddress(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton(),
        title: Text(
          'My Basket',
          style: TextStyle(
            color: MainColor.whiteColor,
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
        backgroundColor: MainColor.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40),
        child: ListView(
          children: [
            buildItem(
              backgroundColor: Color(0xffFFFAEB),
              imagePath: MainAssets.fruitSalad,
              title: 'Quinoa fruit salad',
              quantity: '2packs',
              price: '20,000',
            ),
            buildItem(
              backgroundColor: Color(0xffFFFAEB),
              imagePath: MainAssets.fruitSalad,
              title: 'Melon fruit salad',
              quantity: '2packs',
              price: '20,000',
            ),
            buildItem(
              backgroundColor: Color(0xffFFFAEB),
              imagePath: MainAssets.fruitSalad,
              title: 'Quinoa fruit salad',
              quantity: '2packs',
              price: '20,000',
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
        child: Row(
          spacing: 25,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: MainColor.blackColor[400],
                  ),
                ),
                Text(
                  'Rp 60,000',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: MainColor.blackColor,
                  ),
                ),
              ],
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Checkout'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding buildItem({
    required Color backgroundColor,
    required String imagePath,
    required String title,
    required String quantity,
    required String price,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Image.asset(imagePath, width: 65, height: 64),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(quantity),
                  ],
                ),
              ),
              Text(
                'Rp. $price',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
              ),
            ],
          ),
          SizedBox(width: 16),
          Divider(thickness: 0.5, color: MainColor.blackColor[800]),
        ],
      ),
    );
  }
}
