import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/constants/app_assets.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/modules/home/view/categoty_details_view.dart';
import 'package:news_app_c15_sun/modules/home/view/custom_drawer_view.dart';
import 'package:news_app_c15_sun/modules/home/view_model/home_view_model.dart';
import 'package:news_app_c15_sun/modules/home/widgets/category_card_item.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return ChangeNotifierProvider(
      create: (context) => HomeViewModel(),
      child: Consumer<HomeViewModel>(
        builder: (context, provider, _) {
          return Scaffold(
            floatingActionButton: FloatingActionButton(
              onPressed: () {
                ApiRequests.getArticles("bbc-sport").then((provider) {
                  print(provider);
                });
              },
            ),
            appBar: AppBar(
              title: Text(
                provider.selectedCategory == null
                    ? "Home"
                    : provider.selectedCategory!.title,
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Image.asset(
                    AppAssets.searchIcn,
                    height: 35,
                    width: 35,
                  ),
                ),
              ],
            ),
            drawer: CustomDrawerView(
              onGoToHomeClicked: () {
                provider.onClickedOnCategory();
                Navigator.pop(context);
              },
            ),
            body:
                provider.selectedCategory == null
                    ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: SingleChildScrollView(
                        physics: ClampingScrollPhysics(),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20),
                            Text(
                              "Good Morning\nHere is Some News For You",
                              style: theme.textTheme.headlineSmall,
                            ),
                            SizedBox(height: 20),
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return CategoryCardItem(
                                  index: index,
                                  onTap: provider.onClickedOnCategory,
                                  categoryData:
                                      provider.categoriesDataList[index],
                                );
                              },
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 15);
                              },
                              itemCount: provider.categoriesDataList.length,
                            ),
                          ],
                        ),
                      ),
                    )
                    : CategoryDetailsView(
                      category: provider.selectedCategory!.id,
                    ),
          );
        },
      ),
    );
  }
}
