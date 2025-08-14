import 'package:artik/app/app.logger.dart';
import 'package:artik/core/data/models/core/category.dart';
import 'package:artik/core/data/models/core/service.dart';
import 'package:artik/core/data/repositories/service_repository.dart';
import 'package:artik/services/category_service.dart';
import 'package:artik/services/toast_service.dart';
import 'package:artik/services/user_service.dart';
import 'package:artik/ui/bottom_sheets/add_service/add_service_sheet.form.dart';
import 'package:artik/ui/core/validators.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../app/app.locator.dart';

class AddServiceSheetModel extends FormViewModel {
  final _logger = getLogger("AddServiceSheetModel");
  final _toastService = locator<ToastService>();
  final _serviceRepository = ServiceRepository();
  final _userService = locator<UserService>();

  final _categoryService = locator<CategoryService>();

  List<Category> get categories => _categoryService.categories;
  Function(SheetResponse)? completer;

  Future<void> submit() async {
    if (isBusy) return;

    setNameValidationMessage(emptyValidator(nameValue));
    setPriceValidationMessage(emptyValidator(priceValue));

    if (!isFormValid) {
      _toastService.showErrorToast("Veuillez correctement remplir les champs.");
      return;
    }

    return _handleFormSubmission();
  }

  Future<void> _handleFormSubmission() async {
    var name = nameValue!.trim();
    var price = int.tryParse(priceValue!.trim()) ?? 0;

    //final userCategoryId = _categoryService.categories.first.id;
    final userCategoryId = _userService.user?.categoryId;

    var service = Service(
      name: name,
      price: price,
      discount: 0,
      categoryId: userCategoryId!,
    );

    final response =
        await runBusyFuture(_serviceRepository.createService(service));

    response.fold((failure) {
      _toastService.showErrorToast(failure.message);
    }, (serviceResponse) async {
      _toastService.showSuccessToast("Service ajouté avec succès !");
      _logger.w("Payload: ${service.toJson()}");
    });
  }
}
