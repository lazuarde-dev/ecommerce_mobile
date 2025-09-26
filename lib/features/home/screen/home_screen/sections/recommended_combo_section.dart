part of '../home_screen.dart';


class RecommendedComboSection extends StatelessWidget {
  const RecommendedComboSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended Combo',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailScreen(),
                  ),
                );
              },
              child: FoodItem(
                item: ItemFoodModel(
                  imagepath: MainAssets.fruitSalad,
                  name: 'Quinoa fruit salad',
                  price: 'Rp. 25,000',
                ),
              ),
            ),
            FoodItem(
              item: ItemFoodModel(
                imagepath: MainAssets.fruitSalad,
                name: 'Quinoa fruit salad',
                price: 'Rp. 25,000',
              ),
            ),
          ],
        ),
      ],
    );
  }
}