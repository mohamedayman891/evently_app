import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/selection_item.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var appLocalizations = AppLocalizations.of(context)!;
    var provider = Provider.of<AppProvider>(context);
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Hero(
                tag: "logo",
                child: Image.asset(
                  Assets.imagesAppLogo,
                  color: theme.primaryColor,
                  height: size.height * 0.035,
                  width: size.width * 0.2,
                ),
              ),
              Image.asset(
                Assets.imagesStartImage,
                color: theme.primaryColorLight,
                height: size.height * 0.48,
              ),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appLocalizations.personalizeYourExperience,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      appLocalizations.appConfigSubtitle,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            appLocalizations.language,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.primaryColorLight,
                            ),
                          ),
                        ),
                        SelectionItem(
                          text: appLocalizations.english,
                          isSelected: provider.isEnglish,
                          onTap: () {
                            provider.changeLocale(Locale("en"));
                          },
                        ),
                        SizedBox(width: 8),
                        SelectionItem(
                          text: appLocalizations.arabic,
                          isSelected: provider.isArabic,
                          onTap: () {
                            provider.changeLocale(Locale("ar"));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            appLocalizations.theme,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.primaryColorLight,
                            ),
                          ),
                        ),
                        SelectionItem(
                          icon: Assets.imagesIcnLight,
                          isSelected: provider.isLightMode,
                          onTap: () {
                            provider.changeTheme(ThemeMode.light);
                          },
                        ),
                        SizedBox(width: 8),
                        SelectionItem(
                          icon: Assets.imagesIcnDark,
                          isSelected: provider.isDarkMode,
                          onTap: () {
                            provider.changeTheme(ThemeMode.dark);
                          },
                        ),
                      ],
                    ),
                    Expanded(child: SizedBox(height: 8)),
                    CustomButton(
                      text: appLocalizations.letsStart,
                      onTap: () {
                        GoRouter.of(context).push(AppRouter.kOnboardingScreen);
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
