import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/modules/home/view_model/home_view_model.dart';
import 'package:news_app_c15_sun/modules/home/widgets/article_card_item.dart';
import 'package:provider/provider.dart';

class ArticlesList extends StatelessWidget {
  final String sourceId;

  const ArticlesList({super.key, required this.sourceId});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, provider, _) {
        return ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ArticleCardItem(articleData: provider.articles[index]);
          },
          separatorBuilder: (context, index) => SizedBox(height: 16),
          itemCount: provider.articles.length,
        );
      },
    );

  }
}
