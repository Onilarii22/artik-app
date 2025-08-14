import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/gen/assets.gen.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'onboarding_viewmodel.dart';

class OnboardingView extends StackedView<OnboardingViewModel> {
  const OnboardingView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    OnboardingViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Assets.svg.onboarding.svg(),
              const SizedBox(height: 16),
              const Text(
                'Prenez rendez-vous, embellissez votre quotidien',
                style: TextStyle(
                  color: textColor,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'Connectez-vous à des artisans talentueux près de chez vous et planifiez vos rendez-vous en quelques clics.',
                style: TextStyle(
                  color: grey,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SafeArea(
          child: CustomButton(
            title: "Démarrer",
            onPressed: locator<NavigationService>().navigateToLandingView,
          ),
        ),
      ),
    );
  }

  @override
  OnboardingViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      OnboardingViewModel();
}
