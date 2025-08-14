import 'package:artik/app/app.router.dart';
import 'package:artik/core/data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../services/toast_service.dart';

class CreatePasswordViewModel extends BaseViewModel {
  final String token;

  CreatePasswordViewModel({required this.token});

  final _toastService = locator<ToastService>();
  final _authRepository = AuthRepository();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  void submit() async {
    if (isBusy) return;
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();
    if (password.isEmpty || confirmPassword.isEmpty) {
      return;
    }
    if (password != confirmPassword) {
      _toastService.showErrorToast("Les mots de passe ne correspondent pas");
      return;
    }
    final response =
        await runBusyFuture(_authRepository.setPassword(token, password));
    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
    }, (_) async {
      _toastService.showSuccessToast("Mot de passe créé avec succès");
      locator<NavigationService>().clearStackAndShow(Routes.loginView);
    });
  }
}
