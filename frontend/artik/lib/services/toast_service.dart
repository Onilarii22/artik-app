import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:velocity_x/velocity_x.dart';

class ToastService {
  ToastificationItem? _currentToast;

  void showErrorToast(String message) {
    _showToast(message, ToastificationType.error);
  }

  void showSuccessToast(String message) {
    _showToast(message, ToastificationType.success);
  }

  void _showToast(String message, ToastificationType type) {
    final primaryColor = switch (type) {
      ToastificationType.error => Vx.hexToColor("#C81E1E"),
      ToastificationType.success => Vx.green600,
      _ => Colors.orange,
    };

    final secondaryColor = switch (type) {
      ToastificationType.error => Vx.hexToColor("#FDE8E8"),
      ToastificationType.success => Vx.green100,
      _ => Colors.orange,
    };
    final borderColor = switch (type) {
      ToastificationType.error => Vx.hexToColor("#F8B4B4"),
      ToastificationType.success => Vx.green300,
      _ => Colors.orange,
    };
    _currentToast = toastification.showCustom(
      builder: (context, holder) {
        return Material(
          color: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(8),
            margin: const EdgeInsets.all(2),
            width: double.infinity,
            decoration: BoxDecoration(
              color: secondaryColor,
              borderRadius: BorderRadius.circular(12),
              border: Border(
                bottom: BorderSide(
                  width: 4,
                  color: borderColor,
                ),
              ),
            ),
            child: [
              Icon(Icons.info_rounded, color: primaryColor),
              message.text.medium.base
                  .color(primaryColor)
                  .make()
                  .px12()
                  .expand(),
              Icon(Icons.close_rounded, color: primaryColor)
                  .onInkTap(dismissToast),
            ].hStack(crossAlignment: CrossAxisAlignment.center),
          ),
        ).pOnly(bottom: 56);
      },
      autoCloseDuration: const Duration(seconds: 5),
      animationDuration: const Duration(milliseconds: 300),
      animationBuilder: (context, animation, alignment, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      callbacks: ToastificationCallbacks(
        onCloseButtonTap: (toastItem) => toastification.dismiss(_currentToast!),
      ),
    );
  }

  void dismissToast() {
    toastification.dismiss(_currentToast!);
  }
}
