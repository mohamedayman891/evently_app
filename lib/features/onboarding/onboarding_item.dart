import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/onboarding_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/appbar_icon.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:go_router/go_router.dart';

class OnboardingItem extends StatelessWidget {
  const OnboardingItem({
    super.key,
    required this.onboardingDm,
    required this.pageController,
    required this.currentPage,
    required this.length,
  });
  final OnboardingDm onboardingDm;
  final PageController pageController;
  final int currentPage;
  final int length;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var appLocalizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Visibility(
                    visible: currentPage == 0 ? false : true,
                    child: AppBarIcon(
                      onTap: () {
                        pageController.previousPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      },
                    ),
                  ),
                  Hero(
                    tag: "logo",
                    child: Image.asset(
                      Assets.imagesAppLogo,
                      color: theme.primaryColor,
                      height: MediaQuery.sizeOf(context).height * 0.035,
                      width: MediaQuery.sizeOf(context).height * 0.2,
                    ),
                  ),
                  Visibility(
                    visible: currentPage == length - 1 ? false : true,
                    child: AppBarIcon(
                      text: appLocalizations.skip,
                      onTap: () {
                        GoRouter.of(context).push(AppRouter.kLoginScreen);
                      },
                    ),
                  ),
                ],
              ),
              Expanded(
                flex: 5,
                child: Image.asset(
                  onboardingDm.image,
                  color: theme.primaryColorLight,
                ),
              ),
              AnimatedBuilder(
                animation: pageController,
                builder: (context, child) {
                  return DotsIndicator(
                    dotsCount: 3,
                    position: pageController.hasClients
                        ? pageController.page ?? 0
                        : 0,
                    decorator: DotsDecorator(
                      color: theme.colorScheme.shadow,
                      activeColor: theme.primaryColor,
                      size: const Size(7, 7),
                      activeSize: const Size(18, 7),
                      activeShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(27),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 15),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      onboardingDm.title,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(onboardingDm.desc, style: theme.textTheme.labelLarge),
                    const SizedBox(height: 16),
                    Spacer(),
                    CustomButton(
                      text: currentPage == length - 1
                          ? appLocalizations.getStarted
                          : appLocalizations.next,
                      onTap: () {
                        if (currentPage == length - 1) {
                          GoRouter.of(context).push(AppRouter.kLoginScreen);
                        } else {
                          pageController.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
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
