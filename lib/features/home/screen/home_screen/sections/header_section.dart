part of '../home_screen.dart';


class HeaderSection extends StatelessWidget {
  const HeaderSection({
    super.key,
    required this.name,
  });

  final String? name;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icomoon.group4,
              size: 24,
              color: MainColor.primaryColor,
            ),
            Column(
              children: [
                Icon(
                  Icomoon.faShoppingBaske,
                  size: 24,
                  color: MainColor.primaryColor,
                ),
                SizedBox(width: 8),
                Text(
                  'My Basket',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 16),
        Text(
          'Hello, $name What fruit salad\n combo do you want today?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
