import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/firebase/firestore_helper.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EventWidget extends StatefulWidget {
  const EventWidget({super.key, required this.eventDM});
  final EventDM eventDM;

  @override
  State<EventWidget> createState() => _EventWidgetState();
}

class _EventWidgetState extends State<EventWidget> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    var category = CategoryDM.getCategoryById(widget.eventDM.categoryId);
    return InkWell(
      onTap: () {
        GoRouter.of(
          context,
        ).push(AppRouter.kEventDetailsScreen, extra: widget.eventDM);
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.symmetric(vertical: 8),
        height: MediaQuery.sizeOf(context).height * 0.23,
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          image: DecorationImage(
            image: AssetImage(
              provider.themeMode == ThemeMode.light
                  ? category.imageLight
                  : category.imageDark,
            ),
            fit: BoxFit.contain,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.colorScheme.secondaryFixed, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: theme.colorScheme.secondaryFixed,
                  width: 1,
                ),
              ),
              child: Text(
                "${widget.eventDM.date.day} ",
                style: theme.textTheme.titleSmall!.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: theme.colorScheme.secondaryFixed,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${widget.eventDM.title} ",
                    style: theme.textTheme.bodyLarge,
                  ),
                  buildFavoriteIcon(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildFavoriteIcon() {
    var isFavorite = UserDM.currentUser.favorites.contains(widget.eventDM.id);
    return InkWell(
      onTap: () {
        if (isFavorite) {
          removeEventFromFavorites(widget.eventDM.id);
        } else {
          addEventToUserFavorites(widget.eventDM.id);
        }
        setState(() {});
      },
      child: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Theme.of(context).primaryColor,
      ),
    );
  }
}
