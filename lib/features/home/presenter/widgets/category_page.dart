import 'package:flutter/material.dart';
import 'package:news_app/core/provider/sources_provider.dart';
import 'package:news_app/features/home/presenter/widgets/loading_tab_bar.dart';
import 'package:news_app/features/home/presenter/widgets/news_card.dart';
import 'package:news_app/features/home/presenter/widgets/tab_item.dart';
import 'package:provider/provider.dart';

class CategoryPage extends StatefulWidget {
  new({super.key, required this.category});
  String category;
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    final sourcesProvider = context.watch<SourcesProvider>();
    return Column(
      spacing: 16,
      children: [
        if (sourcesProvider.isLoading) LoadingTabBar(),
        if (sourcesProvider.errorMsg != null) Text(sourcesProvider.errorMsg!),
        if (sourcesProvider.sources.isNotEmpty)
          DefaultTabController(
            length: sourcesProvider.sources.length,
            child: TabBar(
              padding: EdgeInsets.zero,
              tabAlignment: .start,
              isScrollable: true,
              dividerHeight: 0,
              onTap: (value) {
                setState(() {
                  selectedIndex = value;
                });
                
              },
              tabs: sourcesProvider.sources.map((e) {
                return TabItem(
                  isSelected:
                      sourcesProvider.sources.indexOf(e) == selectedIndex,
                  title: e.name,
                );
              }).toList(),
            ),
          ),
        if (sourcesProvider.sources.isEmpty)
          Text("There Is No Sources For These Language"),
        Expanded(
          child: ListView.separated(
            separatorBuilder: (context, index) {
              return SizedBox(height: 16);
            },
            itemCount: 6,
            itemBuilder: (context, index) {
              return NewsCard();
            },
          ),
        ),
      ],
    );
  }
}
