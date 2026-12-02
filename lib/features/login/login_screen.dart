import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/custom_text_field.dart';
import 'package:evently_app/core/widgets/google_button.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:evently_app/core/services/firebase_helper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late var theme = Theme.of(context);
  late var appLocalizations = AppLocalizations.of(context)!;
  late var width = MediaQuery.sizeOf(context).width;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool isLoading = false;
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Hero(
                  tag: "logo",
                  child: Image.asset(
                    Assets.imagesAppLogo,
                    color: theme.primaryColor,
                    width: width * 0.5,
                  ),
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
                  controller: passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentGeometry.centerEnd,
                  child: Text(
                    appLocalizations.forgotPassword,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.primaryColor,
                      decoration: TextDecoration.underline,
                      decorationColor: theme.primaryColor,
                      decorationThickness: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                CustomButton(
                  isLoading: isLoading,
                  text: appLocalizations.login,
                  onTap: () async {
                    await FirebaseHelper.login(
                      context: context,
                      email: emailController.text,
                      password: passwordController.text,
                      setLoading: (value) {
                        setState(() {
                          isLoading = value;
                        });
                      },
                    );
                  },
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
                          decorationThickness: 2,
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
                        indent: 16,
                        endIndent: 16,
                        thickness: 3,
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
                        indent: 16,
                        endIndent: 16,
                        thickness: 3,
                        color: theme.colorScheme.secondaryFixed,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                GoogleButton(
                  text: appLocalizations.loginWithGoogle,
                  onTap: () async {
                    await FirebaseHelper.signInWithGoogle(
                      context: context,
                      setLoading: (value) {
                        setState(() {
                          isLoading = value;
                        });
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
