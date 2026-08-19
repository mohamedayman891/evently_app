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
import 'package:go_router/go_router.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_sign_in/google_sign_in.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  late var appLocalizations = AppLocalizations.of(context)!;
  late var theme = Theme.of(context);
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  // TextEditingController rePasswordController = TextEditingController();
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
                      appLocalizations.createYourAccount,
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                ),
                CustomTextField(
                  prefixIcon: Icon(Icons.person_outline),
                  hintText: appLocalizations.enterYourName,
                  controller: nameController,
                ),
                const SizedBox(height: 16),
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
                const SizedBox(height: 16),
                CustomTextField(
                  prefixIcon: Icon(Icons.lock_outlined),
                  hintText: appLocalizations.confirmYourPassword,
                  isPassword: true,
                  controller: passwordController,
                ),
                const SizedBox(height: 50),
                CustomButton(
                  text: appLocalizations.signUp,
                  onTap: () {
                    register();
                  },
                  isLoading: isLoading,
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      appLocalizations.alreadyHaveAccount,
                      style: theme.textTheme.labelLarge,
                    ),
                    SizedBox(width: 5),
                    InkWell(
                      onTap: () {
                        GoRouter.of(context).pop();
                      },
                      child: Text(
                        appLocalizations.login,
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
                  text: appLocalizations.signupwithGoogle,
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

  void register() async {
    try {
      isLoading = true;
      setState(() {});
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text,
          );
      UserDM.currentUser = UserDM(
        email: emailController.text,
        name: nameController.text,
        id: credential.user!.uid,
      );
      createUserInFirestore(UserDM.currentUser);
      GoRouter.of(context).push(AppRouter.kMainScreen);
      isLoading = false;
      setState(() {});
      Fluttertoast.showToast(
        msg: appLocalizations.success,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.green,
        textColor: AppColors.white,
        fontSize: 16.0,
      );
    } on FirebaseAuthException catch (e) {
      isLoading = false;
      setState(() {});
      var message = appLocalizations.somethingWentWrongTryLater;
      if (e.code == 'weak-password') {
        message = appLocalizations.weakPassword;
      } else if (e.code == 'email-already-in-use') {
        message = appLocalizations.emailAlreadyInUse;
      }
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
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
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        fontSize: 16.0,
      );
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      // 1. Choose Google account
      final GoogleSignInAccount googleUser = await GoogleSignIn.instance
          .authenticate();

      // 2. Get Google authentication
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // 3. Create Firebase credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // 4. Sign in with Firebase
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      // 5. Get Firebase user
      final user = userCredential.user!;

      final existingUser = await getUserFromFirestore(user.uid);

      if (existingUser != null) {
        // المستخدم موجود بالفعل
        UserDM.currentUser = existingUser;
      } else {
        // المستخدم جديد من Google
        UserDM.currentUser = UserDM(
          id: user.uid,
          name: user.displayName ?? "",
          email: user.email ?? "",
        );
      }

      // 7. Go to Home
      if (mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
    } on FirebaseAuthException catch (e) {
      setState(() {
        isLoading = false;
      });

      Fluttertoast.showToast(
        msg: e.message ?? "Google sign in failed",
        backgroundColor: Colors.red,
        timeInSecForIosWeb: 7,
      );
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Google Sign In Error: $e");
      Fluttertoast.showToast(
        msg: e.toString(),
        backgroundColor: Colors.red,
        timeInSecForIosWeb: 7,
      );
    }
  }
}
