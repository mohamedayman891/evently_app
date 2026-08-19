import 'package:evently_app/core/model/event_dm.dart';
import 'package:evently_app/features/add_event/add_event_screen.dart';
import 'package:evently_app/features/edit_event/edit_event_screen.dart';
import 'package:evently_app/features/event_details/event_details_screen.dart';
import 'package:evently_app/features/login/login_screen.dart';
import 'package:evently_app/features/main/main_screen.dart';
import 'package:evently_app/features/onboarding/onboarding_screen.dart';
import 'package:evently_app/features/register/register_screen.dart';
import 'package:evently_app/features/splash/splash_screen.dart';
import 'package:evently_app/features/start/start_screen.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final kStartScreen = '/startScreen';
  static final kOnboardingScreen = '/onboardingScreen';
  static final kLoginScreen = '/loginScreen';
  static final kRegisterScreen = '/registerScreen';
  static final kHomeScreen = '/homeScreen';
  static final kMainScreen = '/mainScreen';
  static final kAddEventScreen = '/EventScreen';
  static final kEditEventScreen = '/editEventScreen';
  static final kEventDetailsScreen = '/eventDetailsScreen';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: kStartScreen,
        builder: (context, state) => const StartScreen(),
      ),
      GoRoute(
        path: kOnboardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: kRegisterScreen,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: kLoginScreen,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: kMainScreen,
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: kAddEventScreen,
        builder: (context, state) => const AddEventScreen(),
      ),
      GoRoute(
        path: kEditEventScreen,
        builder: (context, state) {
          final event = state.extra as EventDM?;
          return EditEventScreen(
            event:
                event ??
                EventDM(
                  id: '',
                  ownerId: '',
                  title: '',
                  description: '',
                  categoryId: 1,
                  date: DateTime.now(),
                ),
          );
        },
      ),
      GoRoute(
        path: kEventDetailsScreen,
        builder: (context, state) {
          final event = state.extra as EventDM?;
          return EventDetailsScreen(
            eventDM:
                event ??
                EventDM(
                  id: '',
                  ownerId: '',
                  title: '',
                  description: '',
                  categoryId: 1,
                  date: DateTime.now(),
                ),
          );
        },
      ),
    ],
  );
}
