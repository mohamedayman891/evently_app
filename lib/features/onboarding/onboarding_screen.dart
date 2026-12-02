import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/model/onboarding_dm.dart';
import 'package:evently_app/core/utils/app_images.dart';
import 'package:evently_app/features/onboarding/onboarding_item.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;
  final PageController pageController = PageController();

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var appLocalizations = AppLocalizations.of(context)!;
    final onboardingItems = [
      OnboardingDM(
        image: Assets.imagesOnboarding1,
        title: appLocalizations.onboardingTitle1,
        desc: appLocalizations.onboardingDesc1,
      ),
      OnboardingDM(
        image: Assets.imagesOnboarding2,
        title: appLocalizations.onboardingTitle2,
        desc: appLocalizations.onboardingDesc2,
      ),
      OnboardingDM(
        image: Assets.imagesOnboarding3,
        title: appLocalizations.onboardingTitle3,
        desc: appLocalizations.onboardingDesc3,
      ),
    ];

    return PageView.builder(
      controller: pageController,
      onPageChanged: (index) {
        setState(() {
          currentPage = index;
        });
      },
      itemCount: onboardingItems.length,
      itemBuilder: (context, index) {
        return OnboardingItem(
          onboardingDM: onboardingItems[index],
          pageController: pageController,
          currentPage: currentPage,
          length: onboardingItems.length,
        );
      },
    );
  }
}
