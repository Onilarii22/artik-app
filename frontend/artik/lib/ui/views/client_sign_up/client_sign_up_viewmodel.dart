import 'package:artik/app/app.logger.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/core/data/repositories/auth_repository.dart';
import 'package:artik/ui/core/validators.dart';
import 'package:artik/ui/views/client_sign_up/client_sign_up_view.form.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../core/data/models/auth/registration_payload_dto.dart';
import '../../../services/toast_service.dart';

class ClientSignUpViewModel extends FormViewModel {
  final _logger = getLogger("ClientSignUpViewModel");
  final _toastService = locator<ToastService>();
  final _authRepository = AuthRepository();
  final _navigationService = locator<NavigationService>();

  bool _acceptTerms = false;
  bool get acceptTerms => _acceptTerms;

  void setAcceptTerms(bool? value) {
    _acceptTerms = value ?? false;
    notifyListeners();
  }

  Future<void> submit() async {
    if (isBusy) {
      return;
    }
    // Réinitialisation des messages d'erreur
    setFirstnameValidationMessage(null);
    setLastnameValidationMessage(null);
    setEmailValidationMessage(null);
    setPhoneValidationMessage(null);

    _logger.wtf(emailValue);
    _logger.wtf(phoneValue);

    // Validation du formulaire
    setEmailValidationMessage(emailValidator(emailValue));
    setPhoneValidationMessage(emptyValidator(phoneValue));
    setLastnameValidationMessage(emptyValidator(lastnameValue));
    setFirstnameValidationMessage(emptyValidator(firstnameValue));
    if (!isFormValid) {
      _toastService.showErrorToast("Veuillez correctement remplir les champs.");
      return;
    }

    return _handleFormSubmission();
  }

  Future _handleFormSubmission() async {
    var email = emailValue!.trim();
    var phone = phoneValue!.trim();
    var lastname = lastnameValue!.trim();
    var firstname = firstnameValue!.trim();

    var payloadDto = RegistrationPayloadDto.client(
      email: email,
      phone: phone,
      lastname: lastname,
      firstname: firstname,
    );

    final response = await runBusyFuture(_authRepository.register(payloadDto));

    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
    }, (token) async {
      _navigationService.replaceWithOtpVerificationView(token: token);
    });
  }
}
