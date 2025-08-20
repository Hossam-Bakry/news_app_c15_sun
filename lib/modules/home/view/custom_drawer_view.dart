import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/theme_manager/color_pallete.dart';

class CustomDrawerView extends StatelessWidget {
  final Function onGoToHomeClicked;

  const CustomDrawerView({super.key, required this.onGoToHomeClicked});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      width: MediaQuery.of(context).size.width * 0.7,
      color: ColorPallete.scaffoldDarkBackground,
      child: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            alignment: Alignment.center,
            color: Colors.white,
            child: Text(
              "News App",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          GestureDetector(
            onTap: () {
              onGoToHomeClicked();
            },
            child: Row(
              spacing: 10,
              children: [
                const Icon(Icons.home_outlined, color: Colors.white, size: 45),
                Text(
                  "Go To Home",
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Divider(thickness: 1, color: Colors.white),
        ],
      ),
    );
  }
}
