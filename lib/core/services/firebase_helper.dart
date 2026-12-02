import 'package:evently_app/core/widgets/show_toast_msg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:evently_app/core/services/firestore_helper.dart';
import 'package:evently_app/core/model/user_dm.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:evently_app/core/l10n/app_localizations.dart';
import 'package:evently_app/core/utils/app_router.dart';
import 'package:go_router/go_router.dart';

abstract class FirebaseHelper {
  /// Login with email and password.
  static Future<void> login({
    required BuildContext context,
    required String email,
    required String password,
    required void Function(bool) setLoading,
  }) async {
    var appLocalizations = AppLocalizations.of(context)!;
    setLoading(true);
    try {
      UserCredential credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);
      UserDM.currentUser = (await getUserFromFirestore(credential.user!.uid))!;
      setLoading(false);
      if (context.mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
      showToastMsg(
        msg: appLocalizations.success,
        backgroundColor: AppColors.green,
      );
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      var message = appLocalizations.somethingWentWrongTryLater;
      if (e.code == 'user-not-found' ||
          e.code == 'wrong-password' ||
          e.code == 'invalid-credential') {
        message = appLocalizations.noUserFoundForEmail;
      }
      showToastMsg(msg: message, backgroundColor: AppColors.red);
    } catch (e) {
      setLoading(false);
      showToastMsg(msg: e.toString(), backgroundColor: AppColors.red);
    }
  }

  /// Register a new user with email/password.
  static Future<void> register({
    required BuildContext context,
    required String email,
    required String password,
    required String name,
    required void Function(bool) setLoading,
  }) async {
    var appLocalizations = AppLocalizations.of(context)!;
    setLoading(true);
    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      UserDM.currentUser = UserDM(
        email: email,
        name: name,
        id: credential.user!.uid,
      );
      await createUserInFirestore(UserDM.currentUser);
      if (context.mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
      setLoading(false);
      showToastMsg(
        msg: appLocalizations.success,
        backgroundColor: AppColors.green,
      );
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      var message = appLocalizations.somethingWentWrongTryLater;
      if (e.code == 'weak-password') {
        message = appLocalizations.weakPassword;
      } else if (e.code == 'email-already-in-use') {
        message = appLocalizations.emailAlreadyInUse;
      }
      showToastMsg(msg: message, backgroundColor: AppColors.red);
    } catch (e) {
      setLoading(false);
      showToastMsg(msg: e.toString(), backgroundColor: AppColors.red);
    }
  }

  /// Sign‑in with Google.
  static Future<void> signInWithGoogle({
    required BuildContext context,
    required void Function(bool) setLoading,
  }) async {
    var appLocalizations = AppLocalizations.of(context)!;
    setLoading(true);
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
        await createUserInFirestore(UserDM.currentUser);
      }
      setLoading(false);
      showToastMsg(
        msg: appLocalizations.success,
        backgroundColor: AppColors.green,
      );
      if (context.mounted) {
        GoRouter.of(context).push(AppRouter.kMainScreen);
      }
    } on FirebaseAuthException catch (e) {
      setLoading(false);
      showToastMsg(
        msg: e.message ?? "Google sign in failed",
        backgroundColor: AppColors.red,
      );
    } catch (e) {
      setLoading(false);
      showToastMsg(msg: e.toString(), backgroundColor: AppColors.red);
    }
  }

  static Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
