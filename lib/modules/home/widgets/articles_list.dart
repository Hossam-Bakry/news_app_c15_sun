import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/models/article_data.dart';
import 'package:news_app_c15_sun/modules/home/widgets/article_card_item.dart';

class ArticlesList extends StatefulWidget {
  final String sourceId;

  const ArticlesList({super.key, required this.sourceId});

  @override
  _ArticlesListState createState() => _ArticlesListState();
}

class _ArticlesListState extends State<ArticlesList> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiRequests.getArticles(widget.sourceId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text(snapshot.error.toString());
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        List<ArticleData> articles = snapshot.data ?? [];

        return ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ArticleCardItem(articleData: articles[index]);
          },
          separatorBuilder: (context, index) => SizedBox(height: 16),
          itemCount: articles.length,
        );
      },
    );
  }
}
