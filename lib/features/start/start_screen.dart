import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';

import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:evently_app/core/widgets/selection_item.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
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
                  height: MediaQuery.sizeOf(context).height * 0.035,
                  width: MediaQuery.sizeOf(context).height * 0.2,
                ),
              ),
              Expanded(
                flex: 5,
                child: Image.asset(
                  Assets.imagesStartImage,
                  color: theme.primaryColorLight,
                ),
              ),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.personalizeYourExperience,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppLocalizations.of(context)!.appConfigSubtitle,
                      style: theme.textTheme.labelLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            AppLocalizations.of(context)!.language,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: theme.primaryColorLight,
                            ),
                          ),
                        ),
                        SelectionItem(
                          text: AppLocalizations.of(context)!.english,
                          isSelected: provider.local == Locale("en"),
                          onTap: () {
                            provider.changeLocal(Locale("en"));
                          },
                        ),
                        SizedBox(width: 8),
                        SelectionItem(
                          text: AppLocalizations.of(context)!.arabic,
                          isSelected: provider.local == Locale("ar"),
                          onTap: () {
                            provider.changeLocal(Locale("ar"));
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Text(
                          AppLocalizations.of(context)!.theme,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: theme.primaryColorLight,
                          ),
                        ),
                        const Spacer(),
                        SelectionItem(
                          icon: Assets.imagesIcnLight,
                          isSelected: provider.themeMode == ThemeMode.light,
                          onTap: () {
                            provider.changeTheme(ThemeMode.light);
                          },
                        ),
                        SizedBox(width: 8),
                        SelectionItem(
                          icon: Assets.imagesIcnDark,
                          isSelected: provider.themeMode == ThemeMode.dark,
                          onTap: () {
                            provider.changeTheme(ThemeMode.dark);
                          },
                        ),
                      ],
                    ),
                    Spacer(),
                    CustomButton(
                      text: AppLocalizations.of(context)!.letsStart,
                      onTap: () {
                        if (context.mounted) {
                          GoRouter.of(
                            context,
                          ).push(AppRouter.kOnboardingScreen);
                        }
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
