import 'package:artik/app/app.logger.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/core/data/models/core/category.dart';
import 'package:artik/core/data/repositories/auth_repository.dart';
import 'package:artik/services/category_service.dart';
import 'package:artik/ui/core/validators.dart';
import 'package:artik/ui/views/artisan_sign_up/artisan_sign_up_view.form.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';
import '../../../core/data/models/auth/registration_payload_dto.dart';
import '../../../services/toast_service.dart';

class ArtisanSignUpViewModel extends FormViewModel {
  final _logger = getLogger("ArtisanSignUpViewModel");
  final _toastService = locator<ToastService>();
  final _authRepository = AuthRepository();
  final _navigationService = locator<NavigationService>();
  final _categoryService = locator<CategoryService>();

  List<Category> get categories => _categoryService.categories;

  Future<void> submit() async {
    if (isBusy) return;

    // Réinitialisation des messages d'erreur
    setFirstnameValidationMessage(null);
    setLastnameValidationMessage(null);
    setEmailValidationMessage(null);
    setPhoneValidationMessage(null);
    setCategoryValidationMessage(null);
    setLocationValidationMessage(null);
    setDescriptionValidationMessage(null);
    setNpiValidationMessage(null);
    setRccmValidationMessage(null);

    _logger.wtf(emailValue);
    _logger.wtf(phoneValue);

    // Validation du formulaire
    setEmailValidationMessage(emailValidator(emailValue));
    setPhoneValidationMessage(emptyValidator(phoneValue));
    setLastnameValidationMessage(emptyValidator(lastnameValue));
    setFirstnameValidationMessage(emptyValidator(firstnameValue));
    setCategoryValidationMessage(emptyValidator(categoryValue));
    setLocationValidationMessage(emptyValidator(locationValue));
    setDescriptionValidationMessage(emptyValidator(descriptionValue));
    setNpiValidationMessage(null);
    setRccmValidationMessage(null);

    if (!isFormValid) {
      _toastService.showErrorToast("Veuillez correctement remplir les champs.");
      return;
    }

    return _handleFormSubmision();
  }

  Future _handleFormSubmision() async {
    var email = emailValue!.trim();
    var phone = phoneValue!.trim();
    var lastname = lastnameValue!.trim();
    var firstname = firstnameValue!.trim();
    var categoryName = categoryValue!.trim();
    var location = locationValue!.trim();
    var description = descriptionValue!.trim();
    var npi = npiValue!.trim();
    var rccm = rccmValue!.trim();

    final selectedCategory = categories.firstWhere(
      (c) => c.name.trim().toLowerCase() == categoryName.trim().toLowerCase(),
      orElse: () {
        throw Exception("Catégorie introuvable : $categoryName");
      },
    );

    var payloadDto = RegistrationPayloadDto.artisan(
      email: email,
      phone: phone,
      lastname: lastname,
      firstname: firstname,
      npi: npi,
      description: description,
      categoryId: selectedCategory.id,
      location: location,
      rccm: rccm,
    );

    final response = await runBusyFuture(_authRepository.register(payloadDto));

    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
      _logger.w("Payload: ${payloadDto.toJson()}");
    }, (token) async {
      _navigationService.replaceWithOtpVerificationView(token: token);
    });
  }

  bool _acceptTerms = false;
  bool get acceptTerms => _acceptTerms;

  void setAcceptTerms(bool? value) {
    _acceptTerms = value ?? false;
    notifyListeners();
  }

  @override
  List<ListenableServiceMixin> get listenableServices => [
        _categoryService,
      ];
}
