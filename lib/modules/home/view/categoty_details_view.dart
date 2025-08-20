import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/core/theme_manager/color_pallete.dart';
import 'package:news_app_c15_sun/models/source_data_model.dart';
import 'package:news_app_c15_sun/modules/home/view_model/home_view_model.dart';
import 'package:news_app_c15_sun/modules/home/widgets/articles_list.dart';
import 'package:news_app_c15_sun/modules/home/widgets/selected_tab_item.dart';
import 'package:provider/provider.dart';

// inheritance -- composition
// Isolate -- event loop

// UI -- Logic -- Data

class CategoryDetailsView extends StatefulWidget {
  final String category;

  const CategoryDetailsView({super.key, required this.category});

  @override
  State<CategoryDetailsView> createState() => _CategoryDetailsViewState();
}

class _CategoryDetailsViewState extends State<CategoryDetailsView> {
  @override
  void initState() {
    Future.wait([
      Provider.of<HomeViewModel>(
        context,
        listen: false,
      ).getSources(widget.category),
    ]).then((value) {
      Provider.of<HomeViewModel>(context, listen: false).getArticles(
        Provider.of<HomeViewModel>(context, listen: false).sources[0].id,
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, provider, _) {
        return SingleChildScrollView(
          child: Column(
            children: [
              DefaultTabController(
                length: provider.sources.length,
                child: TabBar(
                  onTap: provider.setCurrentTapIndex,
                  isScrollable: true,
                  dividerColor: Colors.transparent,
                  indicatorColor: ColorPallete.generalTextColor,

                  tabs:
                      provider.sources.map((data) {
                        return SelectedTabItem(
                          sourceData: data,
                          isSelected:
                              provider.currentTapIndex ==
                              provider.sources.indexOf(data),
                        );
                      }).toList(),
                ),
              ),
              SizedBox(height: 26),
              if (provider.sources.isNotEmpty)
                ArticlesList(
                  sourceId: provider.sources[provider.currentTapIndex].id,
                ),

            ],
          ),
        );
      },
    );
  }
}
