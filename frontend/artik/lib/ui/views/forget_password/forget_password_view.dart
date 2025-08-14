import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_app_bar.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'forget_password_viewmodel.dart';

class ForgetPasswordView extends StackedView<ForgetPasswordViewModel> {
  const ForgetPasswordView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ForgetPasswordViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomAppBar(),
              const SizedBox(height: 32),
              const Text(
                'Mot de passe oublié',
                style: TextStyle(
                  color: blue,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Text(
                'Veuillez entrer votre adresse mail',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 32),
              CustomInput(
                controller: viewModel.emailController,
                label: 'Email',
              ),
              const SizedBox(height: 32),
              CustomButton(
                title: "Continuer",
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  ForgetPasswordViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      ForgetPasswordViewModel();
}
