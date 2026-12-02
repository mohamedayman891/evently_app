import 'package:evently_app/core/utils/app_colors.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:material_ui/material_ui.dart';

Future<bool?> showToastMsg({
  required String msg,
  required Color backgroundColor,
}) => Fluttertoast.showToast(
  msg: msg,
  toastLength: Toast.LENGTH_SHORT,
  gravity: ToastGravity.BOTTOM,
  timeInSecForIosWeb: 1,
  backgroundColor: backgroundColor,
  textColor: AppColors.white,
  fontSize: 16.0,
);