import 'package:flutter/material.dart';
import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/profile_widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: Column(
          children: [
            Center(
              child: CircleAvatar(
                radius: 60,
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
                value: provider.themeMode == ThemeMode.dark,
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
                  if (provider.local == Locale("en")) {
                    provider.changeLocal(Locale("ar"));
                  } else {
                    provider.changeLocal(Locale("en"));
                  }
                },
                icon: Icon(
                  provider.local == Locale("en")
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
                  FirebaseAuth.instance.signOut();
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
