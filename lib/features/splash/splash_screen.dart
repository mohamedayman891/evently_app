import 'package:material_ui/material_ui.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:animate_do/animate_do.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 33, vertical: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              ZoomIn(
                duration: Duration(seconds: 1),
                child: Hero(
                  tag: "logo",
                  child: Image.asset(Assets.imagesAppLogo),
                ),
              ),
              const Spacer(),
              FadeInUp(
                onFinish: (direction) {
                  Future.delayed(Duration(seconds: 1), () async {
                    if (FirebaseAuth.instance.currentUser != null) {
                      UserDM.currentUser = (await getUserFromFirestore(
                        FirebaseAuth.instance.currentUser!.uid,
                      ))!;
                     if(context.mounted)GoRouter.of(context).push(AppRouter.kMainScreen);
                    } else {
                     if(context.mounted)GoRouter.of(context).push(AppRouter.kStartScreen);
                    }
                  });
                },
                delay: Duration(seconds: 1),
                child: Image.asset(Assets.imagesRouteLogo),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Future<void> loadCurrentUser() async {
  //   var firebaseUser = FirebaseAuth.instance.currentUser;
  //   if (firebaseUser == null) return;
  //   var user = await getUserFromFirestore(firebaseUser.uid);
  //   if (user != null) {
  //     UserDM.currentUser = user;
  //     return;
  //   }
  // }
}
