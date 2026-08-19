import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final bool isPassword;
  final int lines;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.lines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool isVisible;

  @override
  void initState() {
    super.initState();
    isVisible = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    var border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: theme.colorScheme.secondaryFixed, width: 1),
    );

    return TextField(
      minLines: widget.lines,
      maxLines: widget.lines,
      controller: widget.controller,
      obscureText: isVisible,
      // style: theme.textTheme.labelLarge,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: theme.textTheme.labelLarge?.copyWith(
          color: theme.colorScheme.surfaceTint,
        ),
        border: border,
        enabledBorder: border,
        errorBorder: border,
        focusedBorder: border,
        filled: true,
        fillColor: theme.cardColor,
        prefixIcon: widget.prefixIcon,
        // prefixIconColor: theme.colorScheme.surfaceTint,
        // suffixIconColor: theme.colorScheme.surfaceTint,
        suffixIcon:
            widget.suffixIcon ??
            (widget.isPassword
                ? IconButton(
                    onPressed: () {
                      isVisible = !isVisible;
                      setState(() {});
                    },
                    icon: Icon(
                      isVisible ? Icons.visibility_off : Icons.visibility,
                    ),
                  )
                : null),
      ),
    );
  }
}
