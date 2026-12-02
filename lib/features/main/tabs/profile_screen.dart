import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:evently_app/core/services/firebase_helper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/profile_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var appLocalizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage(Assets.imagesRoute),
              ),
            ),
            SizedBox(height: 20),
            Text(UserDM.currentUser.name, style: theme.textTheme.titleMedium),
            Text(UserDM.currentUser.email, style: theme.textTheme.labelLarge),
            SizedBox(height: 24),
            ProfileWidget(
              text: appLocalizations.darkMode,
              trailing: CupertinoSwitch(
                value: provider.isDarkMode,
                applyTheme: true,
                onChanged: (value) {
                  provider.changeTheme(
                    value ? ThemeMode.dark : ThemeMode.light,
                  );
                },
              ),
            ),
            SizedBox(height: 16),
            ProfileWidget(
              text: appLocalizations.language,
              trailing: IconButton(
                onPressed: () {
                  if (provider.isEnglish) {
                    provider.changeLocale(Locale("ar"));
                  } else {
                    provider.changeLocale(Locale("en"));
                  }
                },
                icon: Icon(
                  provider.isEnglish
                      ? Icons.arrow_forward_ios_outlined
                      : Icons.arrow_back_ios_new_outlined,
                  color: theme.primaryColor,
                ),
              ),
            ),
            SizedBox(height: 16),
            ProfileWidget(
              text: appLocalizations.logout,
              trailing: IconButton(
                onPressed: () {
                  FirebaseHelper.signOut();
                  GoRouter.of(context).pushReplacement(AppRouter.kLoginScreen);
                },
                icon: Icon(
                  Icons.logout_outlined,
                  color: theme.colorScheme.scrim,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
