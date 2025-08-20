import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/constants/app_assets.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/models/category_data.dart';
import 'package:news_app_c15_sun/modules/home/pages/categoty_details_view.dart';
import 'package:news_app_c15_sun/modules/home/pages/custom_drawer_view.dart';
import 'package:news_app_c15_sun/modules/home/widgets/category_card_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  CategoryData? selectedCategory;

  List<CategoryData> categoriesDataList = [
    CategoryData(id: "general", title: "General", image: AppAssets.generalImg),
    CategoryData(
      id: "business",
      title: "Business",
      image: AppAssets.businessImg,
    ),
    CategoryData(id: "sports", title: "Sports", image: AppAssets.sportsImg),
    CategoryData(id: "health", title: "Health", image: AppAssets.healthImg),
    CategoryData(id: "science", title: "Science", image: AppAssets.scienceImg),
    CategoryData(
      id: "technology",
      title: "Technology",
      image: AppAssets.technologyImg,
    ),
    CategoryData(
      id: "entertainment",
      title: "Entertainment",
      image: AppAssets.entertainmentImg,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ApiRequests.getArticles("bbc-sport").then((value) {
            print(value);
          });
        },
      ),
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? "Home" : selectedCategory!.title,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Image.asset(AppAssets.searchIcn, height: 35, width: 35),
          ),
        ],
      ),
      drawer: CustomDrawerView(
        onGoToHomeClicked: () {
          setState(() {
            selectedCategory = null;
          });
          Navigator.pop(context);
        },
      ),
      body:
          selectedCategory == null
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
                            onTap: onClickedOnCategory,
                            categoryData: categoriesDataList[index],
                          );
                        },
                        separatorBuilder: (context, index) {
                          return SizedBox(height: 15);
                        },
                        itemCount: categoriesDataList.length,
                      ),
                    ],
                  ),
                ),
              )
              : CategoryDetailsView(category: selectedCategory!.id),
    );
  }

  void onClickedOnCategory(CategoryData categoryData) {
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
