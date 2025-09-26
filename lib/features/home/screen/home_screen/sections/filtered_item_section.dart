part of '../home_screen.dart';


class FilteredItemSection extends StatelessWidget {
  const FilteredItemSection({
    super.key,
    required this.category,
  });

  final List<String> category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 28,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (BuildContext context, int index) {
              return Text(
                (category[index]),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(width: 26);
            },
            itemCount: category.length,
          ),
        ),
        SizedBox(height: 24),
        SizedBox(
          height: 220,
          child: ListView(
            clipBehavior: Clip.none,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: [
              FoodItem(
                item: ItemFoodModel(
                  imagepath: MainAssets.fruitSalad,
                  name: 'Quinoa fruit salad',
                  price: 'Rp. 25,000',
                ),
              ),
              SizedBox(width: 16),
              FoodItem(
                item: ItemFoodModel(
                  imagepath: MainAssets.fruitSalad,
                  name: 'Quinoa fruit salad',
                  price: 'Rp. 25,000',
                ),
              ),
              SizedBox(width: 16),
              FoodItem(
                item: ItemFoodModel(
                  imagepath: MainAssets.fruitSalad,
                  name: 'Quinoa fruit salad',
                  price: 'Rp. 25,000',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}