import 'package:evently_app/core/app_provider/app_provider.dart';
import 'package:evently_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppBarIcon extends StatelessWidget {
  const AppBarIcon({super.key, this.icon, this.onTap, this.color, this.text});
  final IconData? icon;
  final Color? color;
  final String? text;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var provider = Provider.of<AppProvider>(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(8),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: theme.cardColor,
          border: provider.themeMode == ThemeMode.dark
              ? Border.all(color: AppColors.lightPrimaryColor, width: 1)
              : null,
        ),
        child: Center(
          child: text != null
              ? Text(
                  text ?? "",
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.primaryColorLight,
                  ),
                )
              : Icon(
                  icon ?? Icons.arrow_back_ios_new_outlined,
                  color: color ?? theme.primaryColorLight,
                ),
        ),
      ),
    );
  }
}
