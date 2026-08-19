import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CategoriesTabBar extends StatefulWidget {
  const CategoriesTabBar({
    super.key,
    required this.categories,
    required this.onTap,
  });
  final List<CategoryDM> categories;
  final Function(CategoryDM) onTap;
  @override
  State<CategoriesTabBar> createState() => _CategoriesTabBarState();
}

class _CategoriesTabBarState extends State<CategoriesTabBar> {
  late ThemeData theme = Theme.of(context);
  late var provider = Provider.of<AppProvider>(context);
  late CategoryDM selectedCategory = widget.categories[0];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.categories.length,
      child: TabBar(
        isScrollable: true,
        indicatorColor: Colors.transparent,
        tabAlignment: TabAlignment.start,
        dividerColor: Colors.transparent,
        onTap: (index) {
          selectedCategory = widget.categories[index];
          widget.onTap(selectedCategory);
          setState(() {});
        },
        tabs: widget.categories
            .map(
              (categoryDm) =>
                  buildTabItem(categoryDm, categoryDm == selectedCategory),
            )
            .toList(),
      ),
    );
  }

  Container buildTabItem(CategoryDM category, bool isSelected) => Container(
    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    decoration: BoxDecoration(
      color: isSelected
          ? theme.colorScheme.primary
          : theme.colorScheme.secondary,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: theme.colorScheme.secondaryFixed, width: 1),
    ),
    child: Row(
      children: [
        Icon(
          category.icon,
          color: isSelected
              ? theme.colorScheme.surface
              : theme.colorScheme.primary,
        ),
        SizedBox(width: 8),
        Text(
          provider.local == Locale("en") ? category.nameEn : category.nameAr,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: isSelected
                ? theme.colorScheme.surface
                : theme.colorScheme.onSurface,
          ),
        ),
      ],
    ),
  );
}
