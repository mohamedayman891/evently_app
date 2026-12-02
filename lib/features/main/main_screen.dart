import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/features/main/tabs/favorite_screen.dart';
import 'package:evently_app/features/main/tabs/home_screen.dart';
import 'package:evently_app/features/main/tabs/profile_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  ThemeData get theme => Theme.of(context);
  AppLocalizations get appLocalizations => AppLocalizations.of(context)!;
  int selectedIndex = 0;
  List<Widget?> tabs = [HomeScreen(), FavoriteScreen(), ProfileScreen()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: buildBottomNavigationBar(),
      floatingActionButton: buildFab(),
      body: tabs[selectedIndex],
    );
  }

  Widget? buildBottomNavigationBar() {
    return BottomNavigationBar(
      onTap: (index) {
        selectedIndex = index;
        setState(() {});
      },
      currentIndex: selectedIndex,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: appLocalizations.home,
        ),
        BottomNavigationBarItem(
          icon: Icon(
            selectedIndex == 1 ? Icons.favorite : Icons.favorite_border,
          ),
          label: appLocalizations.favorite,
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outlined),
          label: appLocalizations.profile,
        ),
      ],
    );
  }

  Widget? buildFab() => FloatingActionButton(
    onPressed: () {
      GoRouter.of(context).push(AppRouter.kAddEventScreen);
    },
    shape: CircleBorder(),
    backgroundColor: theme.primaryColor,
    child: Icon(Icons.add, color: theme.colorScheme.onPrimary),
  );
}
