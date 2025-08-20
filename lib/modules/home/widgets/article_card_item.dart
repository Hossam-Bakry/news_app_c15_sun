import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/models/article_data.dart';

class ArticleCardItem extends StatelessWidget {
  final ArticleData articleData;

  const ArticleCardItem({super.key, required this.articleData});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black),
      ),
      child: Column(
        spacing: 10,
        children: [
          SizedBox(
            height: 220,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl: articleData.urlToImage,
              imageBuilder:
                  (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
              placeholder: (context, url) => Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) => Icon(Icons.error, size: 45),
            ),
          ),
          // Image.network(articleData.urlToImage),
          Text(articleData.title, style: theme.textTheme.bodyMedium),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                articleData.name,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Color(0xFFA0A0A0),
                ),
              ),
              Text(
                articleData.publishedAt,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Color(0xFFA0A0A0),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
