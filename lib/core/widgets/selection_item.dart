import 'package:material_ui/material_ui.dart';

class SelectionItem extends StatelessWidget {
  const SelectionItem({
    super.key,
    this.text,
    this.icon,
    required this.isSelected,
    this.onTap,
  });
  final String? text;
  final String? icon;
  final bool isSelected;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.primaryColor
              : theme.scaffoldBackgroundColor.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.primaryColor),
        ),
        child: Center(
          child: text == null
              ? Image.asset(
                  icon!,
                  color: isSelected
                      ? theme.scaffoldBackgroundColor
                      : theme.primaryColor,
                  width: 24,
                  height: 24,
                )
              : Text(
                  text!,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isSelected
                        ? theme.scaffoldBackgroundColor
                        : theme.primaryColor,
                  ),
                ),
        ),
      ),
    );
  }
}
