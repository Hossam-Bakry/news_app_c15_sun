import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/models/category_data.dart';

class CategoryCardItem extends StatelessWidget {
  final int index;
  final CategoryData categoryData;
  final Function onTap;

  const CategoryCardItem({
    super.key,
    required this.categoryData,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      alignment: index % 2 == 0 ? Alignment.bottomRight : Alignment.bottomLeft,
      height: 220,
      width: double.infinity,
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 50),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(categoryData.image),
          fit: BoxFit.cover,
        ),
      ),
      child: GestureDetector(
        onTap: () {
          onTap(categoryData);
        },
        child: Container(
          height: 55,
          // width: 170,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Colors.white54,
          ),
          child: Directionality(
            textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
            child: Row(
              // spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15.0),
                  child: Text(
                    "View All",
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.arrow_forward_ios, color: Colors.black),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
