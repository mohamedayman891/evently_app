import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GoogleSignIn.instance.initialize();
  runApp(const EventlyApp());
}

//  Future<bool> loadCurrentUser() async {
//     var firebaseUser = FirebaseAuth.instance.currentUser;
//     if (firebaseUser == null) return false;
//     var user = await getUserFromFirestore(firebaseUser.uid);
//     if (user != null) {
//       UserDM.currentUser = user;
//       return true;
//     }
//     return false;
//      // bool isUserLoggedIn = await loadCurrentUser();
//                     // if (isUserLoggedIn) {
//                     //   GoRouter.of(context).push(AppRouter.kMainScreen);
//                     // }
//                     // GoRouter.of(context).push(AppRouter.kStartScreen);
//   }
class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppProvider(),
      builder: (context, child) {
        var provider = Provider.of<AppProvider>(context);
        return MaterialApp.router(
          routerConfig: AppRouter.router,
          themeMode: provider.themeMode,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          locale: provider.local,
          supportedLocales: [
            Locale('en'), // English
            Locale('ar'), // Spanish
          ],
        );
      },
    );
  }
}
