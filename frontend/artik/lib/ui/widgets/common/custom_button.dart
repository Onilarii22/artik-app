import 'package:artik/ui/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color titleColor;
  final Color buttonColor;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEnabled;

  const CustomButton({
    Key? key,
    required this.title,
    this.titleColor = white,
    this.buttonColor = blue,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: !isEnabled ? Vx.slate900 : buttonColor,
        fixedSize: const Size.fromHeight(48),
        maximumSize: const Size.fromHeight(48),
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 16),
      ),
      onPressed: isLoading || !isEnabled ? null : onPressed,
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                color: white,
                strokeWidth: 2,
              ),
            )
          : Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: titleColor,
              ),
            ),
    );
  }
}
