import 'package:flutter/material.dart';
import 'package:news_app/features/home/presenter/widgets/news_card.dart';
import 'package:news_app/features/home/presenter/widgets/tab_item.dart';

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
    return Column(
      spacing: 16,
      children: [
        DefaultTabController(
          length: 6,
          child: TabBar(
            tabAlignment: .start,
            isScrollable: true,
            dividerHeight: 0,
            onTap: (value) {
              setState(() {
                selectedIndex = value;
              });
            },
            tabs: [
              TabItem(isSelected: true, title: "Tab"),
              TabItem(isSelected: false, title: "Tab"),
              TabItem(isSelected: false, title: "Tab"),
              TabItem(isSelected: false, title: "Tab"),
              TabItem(isSelected: false, title: "Tab"),
              TabItem(isSelected: false, title: "Tab"),
            ],
          ),
        ),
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
