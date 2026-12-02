import 'package:material_ui/material_ui.dart';

class ProfileWidget extends StatelessWidget {
  const ProfileWidget({super.key, required this.text, required this.trailing});
  final String text;
  final Widget trailing;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      height: 65,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.colorScheme.secondaryFixed, width: 1),
      ),
      child: Row(
        children: [
          Text(text, style: theme.textTheme.titleMedium),
          const Spacer(),
          trailing,
        ],
      ),
    );
  }
}
