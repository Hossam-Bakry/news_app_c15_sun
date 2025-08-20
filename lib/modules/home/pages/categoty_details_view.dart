import 'package:flutter/material.dart';
import 'package:news_app_c15_sun/core/network/api_requests.dart';
import 'package:news_app_c15_sun/core/theme_manager/color_pallete.dart';
import 'package:news_app_c15_sun/models/source_data_model.dart';
import 'package:news_app_c15_sun/modules/home/widgets/articles_list.dart';
import 'package:news_app_c15_sun/modules/home/widgets/selected_tab_item.dart';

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
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          FutureBuilder(
            future: ApiRequests.getSources(widget.category),
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Text(snapshot.error.toString());
              }

              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              List<SourceDetailsModel> sources = snapshot.data ?? [];

              return Column(
                children: [
                  DefaultTabController(
                    length: sources.length,
                    child: TabBar(
                      onTap: (index) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      isScrollable: true,
                      dividerColor: Colors.transparent,
                      indicatorColor: ColorPallete.generalTextColor,

                      tabs:
                          sources.map((data) {
                            return SelectedTabItem(
                              sourceData: data,
                              isSelected: currentIndex == sources.indexOf(data),
                            );
                          }).toList(),
                    ),
                  ),
                  SizedBox(height: 26),
                  ArticlesList(sourceId: sources[currentIndex].id),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
