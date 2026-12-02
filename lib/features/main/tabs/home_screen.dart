import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/category_dm.dart';
import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/widgets/categories_tab_bar.dart';
import 'package:evently_app/core/widgets/event_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ///Lazy initialization
  late ThemeData theme = Theme.of(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late var provider = Provider.of<AppProvider>(context, listen: false);
  CategoryDM selectedCategory = CategoryDM.allCategories[0];
  late Stream<List<EventDM>> eventsStream;

  @override
  void initState() {
    super.initState();
    eventsStream = getAllEvents();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StreamBuilder<List<EventDM>>(
          stream: eventsStream,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(appLocalizations.somethingWentWrong));
            } else if (snapshot.hasData) {
              var events = snapshot.requireData;
              if (selectedCategory != CategoryDM.allCategories[0]) {
                events = events
                    .where((event) => event.categoryId == selectedCategory.id)
                    .toList(); // filter list
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildAppBarRow(),
                  const SizedBox(height: 10),
                  CategoriesTabBar(
                    categories: CategoryDM.allCategories,
                    onTap: (category) {
                      selectedCategory = category;
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 16),
                  buildEventsList(events),
                ],
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }

  Widget buildEventsList(List<EventDM> events) {
    if (events.isEmpty) {
      return Expanded(
        child: Center(
          child: Text(
            appLocalizations.noEventsFound,
            style: theme.textTheme.titleSmall?.copyWith(fontSize: 18),
          ),
        ),
      );
    }
    return Expanded(
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, index) => EventWidget(eventDM: events[index]),
      ),
    );
  }

  Widget buildAppBarRow() => Row(
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appLocalizations.welcomeBack,
            style: theme.textTheme.labelLarge?.copyWith(
              color: theme.colorScheme.surfaceTint,
            ),
          ),
          Text(UserDM.currentUser.name, style: theme.textTheme.titleMedium),
        ],
      ),
      // const Spacer(),
      // InkWell(
      //   onTap: () {
      //     if (provider.isLightMode) {
      //       provider.changeTheme(ThemeMode.dark);
      //     } else {
      //       provider.changeTheme(ThemeMode.light);
      //     }
      //     setState(() {});
      //   },

      //   child: Image.asset(
      //     Assets.imagesIcnDark,
      //     height: 24,
      //     width: 24,
      //     color: theme.primaryColor,
      //   ),
      // ),
      // IconButton(
      //   onPressed: () {
      //     if (provider.isEnglish) {
      //       provider.changeLocal(Locale("ar"));
      //     } else {
      //       provider.changeLocal(Locale("en"));
      //     }
      //     setState(() {});
      //   },
      //   icon: Icon(Icons.language, color: theme.primaryColor),
      // ),
    ],
  );
}
