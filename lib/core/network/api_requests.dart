import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:news_app_c15_sun/core/enum/status_key.dart';
import 'package:news_app_c15_sun/core/network/api_constants.dart';
import 'package:news_app_c15_sun/core/network/end_points.dart';
import 'package:news_app_c15_sun/models/article_data.dart';
import 'package:news_app_c15_sun/models/source_data_model.dart';

abstract class ApiRequests {
  static Future<List<SourceDetailsModel>> getSources(String category) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "category": category,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getSources, queryParameters),
      );

      var data = jsonDecode(response.body);
      SourcesDataModel sourcesDataModel;

      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        sourcesDataModel = SourcesDataModel.fromJson(data);
        return sourcesDataModel.sources;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<List<ArticleData>> getArticles(String sourceId) async {
    try {
      Map<String, dynamic> queryParameters = {
        "apiKey": ApiConstants.apiKey,
        "sources": sourceId,
      };

      final response = await http.get(
        Uri.https(ApiConstants.baseUrl, EndPoints.getArticles, queryParameters),
      );

      log(response.request.toString());
      var data = jsonDecode(response.body);

      List<ArticleData> articlesDataList = [];
      if (response.statusCode == 200 && data["status"] == StatusKeys.ok.name) {
        for (var item in data["articles"]) {
          articlesDataList.add(ArticleData.fromJson(item));
        }
        return articlesDataList;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e);
    }
  }
}
