import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EventWidget extends StatefulWidget {
  const EventWidget({super.key, required this.eventDM});
  final EventDM eventDM;

  @override
  State<EventWidget> createState() => _EventWidgetState();
}

class _EventWidgetState extends State<EventWidget> {
  late var height = MediaQuery.sizeOf(context).height;
  late var theme = Theme.of(context);
  late var provider = Provider.of<AppProvider>(context);
  late var category = CategoryDM.getCategoryById(widget.eventDM.categoryId);
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(
          context,
        ).push(AppRouter.kEventDetailsScreen, extra: widget.eventDM);
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.symmetric(vertical: 8),
        height: height * 0.23,
        width: double.infinity,
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          image: DecorationImage(
            image: AssetImage(
              provider.isLightMode ? category.imageLight : category.imageDark,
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
                  Expanded(
                    child: Text(
                      "${widget.eventDM.title} ",
                      style: theme.textTheme.bodyLarge,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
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
    late var isFavorite = UserDM.currentUser.favorites.contains(
      widget.eventDM.id,
    );
    return InkWell(
      onTap: () {
        if (isFavorite) {
          removeEventFromUserFavorites(widget.eventDM.id);
        } else {
          addEventToUserFavorites(widget.eventDM.id);
        }
        setState(() {});
      },
      child: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: theme.primaryColor,
      ),
    );
  }
}
