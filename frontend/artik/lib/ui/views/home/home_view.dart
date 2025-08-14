import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/home/fragments/appointment_view.dart';
import 'package:artik/ui/views/home/fragments/artisan_home_view.dart';
import 'package:artik/ui/views/home/fragments/client_home_view.dart';
import 'package:artik/ui/views/home/fragments/favorite_view.dart';
import 'package:artik/ui/views/home/fragments/settings_view.dart';
import 'package:artik/ui/widgets/common/custom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return Scaffold(
      backgroundColor: white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: viewModel.isClient
                    ? switch (viewModel.currentIndex) {
                        0 => const ClientHomeView(),
                        1 => const FavoriteView(),
                        2 => const SettingsView(),
                        _ => const SizedBox(),
                      }
                    : switch (viewModel.currentIndex) {
                        0 => const ArtisanHomeView(),
                        1 => const AppointmentView(),
                        2 => const SettingsView(),
                        _ => const SizedBox(),
                      },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: viewModel.isClient
          ? ClientCustomNavigationBar(
              currentIndex: viewModel.currentIndex,
              onSelected: viewModel.setIndex,
            )
          : ArtisanCustomNavigationBar(
              currentIndex: viewModel.currentIndex,
              onSelected: viewModel.setIndex,
            ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

