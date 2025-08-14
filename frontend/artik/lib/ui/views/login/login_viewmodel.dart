import 'package:artik/app/app.logger.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/core/data/repositories/auth_repository.dart';
import 'package:artik/services/toast_service.dart';
import 'package:artik/ui/core/validators.dart';
import 'package:artik/ui/views/login/login_view.form.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../core/data/models/auth/login_payload_dto.dart';

class LoginViewModel extends FormViewModel {
  final _logger = getLogger("LoginViewModel");
  final _navigationService = locator<NavigationService>();
  final _toastService = locator<ToastService>();
  final _authRepository = AuthRepository();

  bool get isFormValid =>
      fieldsValidationMessages.values.every((element) => element == null);

  Future<void> submit() async {
    if (isBusy) {
      return;
    }
    // Réinitialisation des messages d'erreur
    setEmailValidationMessage(null);
    setPasswordValidationMessage(null);

    _logger.wtf(emailValue);
    _logger.wtf(passwordValue);

    // Validation du formulaire

    setEmailValidationMessage(emailValidator(emailValue));
    setPasswordValidationMessage(emptyValidator(passwordValue));
    if (!isFormValid) {
      _toastService.showErrorToast("Veuillez correctement remplir les champs.");
      return;
    }

    return _handleFormSubmission();
  }

  Future _handleFormSubmission() async {
    var email = emailValue!.trim();
    var password = passwordValue!.trim();
    var payloadDto = LoginPayloadDto(email: email, password: password);

    final response = await runBusyFuture(_authRepository.signIn(payloadDto));

    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
    }, (_) async {
      _navigationService.replaceWithHomeView();
    });
  }
}
