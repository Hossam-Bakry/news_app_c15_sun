import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/constants/app_assets.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/models/article_data.dart';
import 'package:news_app_c15_sun/models/category_data.dart';
import 'package:news_app_c15_sun/models/source_data_model.dart';

class HomeViewModel extends ChangeNotifier {
  CategoryData? _selectedCategory;
  int _currentTapIndex = 0;
  List<SourceDetailsModel> _sources = [];
  List<ArticleData> _articles = [];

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

  int get currentTapIndex => _currentTapIndex;

  CategoryData? get selectedCategory => _selectedCategory;

  List<SourceDetailsModel> get sources => _sources;

  List<ArticleData> get articles => _articles;

  void setCurrentTapIndex(int index) {
    _currentTapIndex = index;
    getArticles(_sources[index].id);
    notifyListeners();
  }

  void onClickedOnCategory([CategoryData? categoryData]) {
    _selectedCategory = categoryData;
    notifyListeners();
  }

  Future<void> getSources(String categoryID) async {
    try {
      _sources = await ApiRequests.getSources(categoryID);
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> getArticles(String sourceId) async {
    try {
      _articles = await ApiRequests.getArticles(sourceId);
      notifyListeners();
    } catch (e) {
      throw Exception(e);
    }
  }
}
