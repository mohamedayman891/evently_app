import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/onboarding_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:evently_app/core/widgets/appbar_icon.dart';
import 'package:evently_app/core/widgets/custom_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:go_router/go_router.dart';

class OnboardingItem extends StatelessWidget {
  const OnboardingItem({
    super.key,
    required this.onboardingDM,
    required this.pageController,
    required this.currentPage,
    required this.length,
  });
  final OnboardingDM onboardingDM;
  final PageController pageController;
  final int currentPage;
  final int length;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var appLocalizations = AppLocalizations.of(context)!;
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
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
                      height: size.height * 0.035,
                      width: size.width * 0.5,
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
              Image.asset(
                onboardingDM.image,
                color: theme.primaryColorLight,
                height: size.height * 0.5,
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
              const SizedBox(height: 10),
              Text(onboardingDM.title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(onboardingDM.desc, style: theme.textTheme.labelLarge),
              const SizedBox(height: 20),
              CustomButton(
                text: currentPage == length - 1
                    ? appLocalizations.getStarted
                    : appLocalizations.next,
                onTap: () {
                  if (currentPage == length - 1) {
                    GoRouter.of(
                      context,
                    ).pushReplacement(AppRouter.kLoginScreen);
                  } else {
                    pageController.nextPage(
                      duration: Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
