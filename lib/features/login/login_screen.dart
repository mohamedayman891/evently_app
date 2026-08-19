import 'package:evently_app/core/firebase/firestore_helper.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/custom_text_field.dart';
import 'package:evently_app/core/widgets/google_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late var theme = Theme.of(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  Assets.imagesAppLogo,
                  color: theme.primaryColor,
                  width: MediaQuery.sizeOf(context).width * 0.5,
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 50, bottom: 24),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      appLocalizations.loginToYourAccount,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                ),
                CustomTextField(
                  prefixIcon: Icon(Icons.email_outlined),
                  hintText: appLocalizations.enterYourEmail,
                  controller: emailController,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  prefixIcon: Icon(Icons.lock_outlined),
                  hintText: appLocalizations.enterYourPassword,
                  isPassword: true,
                  controller: passwordController,
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: AlignmentGeometry.centerEnd,
                  child: Text(
                    appLocalizations.forgotPassword,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.primaryColor,
                      decoration: TextDecoration.underline,
                      decorationColor: theme.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                CustomButton(
                  text: appLocalizations.login,
                  onTap: () {
                    login();
                  },
                  isLoading: isLoading,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appLocalizations.dontHaveAccount,
                      style: theme.textTheme.labelLarge,
                    ),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        GoRouter.of(context).push(AppRouter.kRegisterScreen);
                      },
                      child: Text(
                        appLocalizations.signUp,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.primaryColor,
                          decoration: TextDecoration.underline,
                          decorationColor: theme.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        endIndent: 16,
                        indent: 16,
                        color: theme.colorScheme.secondaryFixed,
                      ),
                    ),
                    Text(
                      appLocalizations.or,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.primaryColor,
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        endIndent: 16,
                        indent: 16,
                        color: theme.colorScheme.secondaryFixed,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GoogleButton(
                  text: appLocalizations.loginWithGoogle,
                  onTap: () {
                    signInWithGoogle();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() async {
    try {
      isLoading = true;
      setState(() {});
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );
      UserDM.currentUser = (await getUserFromFirestore(credential.user!.uid))!;
      isLoading = false;
      setState(() {});
      GoRouter.of(context).push(AppRouter.kMainScreen);
      Fluttertoast.showToast(
        msg: appLocalizations.success,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.green,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } on FirebaseAuthException catch (e) {
      isLoading = false;
      setState(() {});
      var message = appLocalizations.somethingWentWrongTryLater;
      if (e.code == 'user-not-found') {
        message = appLocalizations.noUserFoundForEmail;
      } else if (e.code == 'wrong-password') {
        message = appLocalizations.wrongPassword;
      }
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } catch (e) {
      isLoading = false;
      setState(() {});
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      final user = userCredential.user!;
      final existingUser = await getUserFromFirestore(user.uid);
      if (existingUser != null) {
        UserDM.currentUser = existingUser;
      } else {
        UserDM.currentUser = UserDM(
          id: user.uid,
          name: user.displayName ?? "",
          email: user.email ?? "",
        );
      }
      Fluttertoast.showToast(
        msg: appLocalizations.success,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.green,
        textColor: AppColors.white,
        fontSize: 16.0,
      );
      if (mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(
        msg: e.message ?? "Google sign in failed",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16.0,
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16.0,
      );
    }
  }
}
