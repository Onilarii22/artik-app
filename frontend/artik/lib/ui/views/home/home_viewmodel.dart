import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.logger.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/core/data/models/core/category.dart';
import 'package:artik/core/data/models/core/service_response.dart';
import 'package:artik/core/data/repositories/auth_repository.dart';
import 'package:artik/core/data/repositories/service_repository.dart';
import 'package:artik/ui/common/app_enums.dart';
import 'package:artik/services/category_service.dart';
import 'package:artik/services/toast_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import '../../../services/user_service.dart';

class HomeViewModel extends ReactiveViewModel with IndexTrackingStateHelper {
  final TextEditingController searchController = TextEditingController();

  final _logger = getLogger("HomeViewModel");

  final _userService = locator<UserService>();
  final _categoryService = locator<CategoryService>();
  final _authRepository = AuthRepository();
  final _serviceRepository = ServiceRepository();

  List<Category> get categories => _categoryService.categories;
  bool get isLoadingCategories => _categoryService.isLoading;

  List<ServiceResponse> _services = [];
  List<ServiceResponse> get services => _services;
  bool isLoadingServices = false;

  UserRole get userRole => _userService.user?.role ?? UserRole.CLIENT;

  String get user => _userService.user?.firstname ?? "--";
  String get email => _userService.user?.email ?? "--";
  String get userFullName => _userService.user?.fullName ?? "--";

  bool get isClient => userRole == UserRole.CLIENT;
  bool get isArtisan => userRole == UserRole.ARTISAN;

  @override
  List<ListenableServiceMixin> get listenableServices => [
        _userService,
        _categoryService,
      ];

  Future<void> initServices() async {
    _logger.i("Chargement des services...");
    isLoadingServices = true;
    notifyListeners();

    final response = await _serviceRepository.getArtisanServices();
    response.fold((failure) {
      _logger.e("Erreur services: $failure");
      locator<ToastService>()
          .showErrorToast("Erreur lors du chargement des services.");
    }, (data) {
      _logger.i("Services récupérés: ${data.length}");
      _services = data;
    });

    isLoadingServices = false;
    notifyListeners();
  }

  Future<void> deleteService(String id) async {
    final response = await _serviceRepository.deleteService(id);
    response.fold((failure) {
      locator<ToastService>().showErrorToast("Suppression impossible.");
    }, (_) {
      _services.removeWhere((s) => s.id == id);
      notifyListeners();
      locator<ToastService>()
          .showSuccessToast("Service supprimé avec succès !");
    });
  }

  Future<void> logout() async {
    final response = await runBusyFuture(_authRepository.logout());
    response.fold((failure) {
      locator<ToastService>().showErrorToast(failure);
    }, (_) async {
      locator<NavigationService>().clearStackAndShow(Routes.onboardingView);
    });
  }
}
