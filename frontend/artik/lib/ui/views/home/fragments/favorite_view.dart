import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.router.dart';
import 'package:artik/gen/assets.gen.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/home/home_viewmodel.dart';
import 'package:flutter/material.dart';

import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class FavoriteView extends StackedView<HomeViewModel> {
  const FavoriteView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mes favoris',
          style: TextStyle(
            color: blue,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 16),
        FavoriteComponent(
          name: "Sophie Dubois",
          service: "Couturière",
        ),
        SizedBox(height: 8),
        Divider(),
        SizedBox(height: 8),
        FavoriteComponent(
          name: "Sophie Dubois",
          service: "Couturière",
        ),
      ],
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

class FavoriteComponent extends StatelessWidget {
  const FavoriteComponent({
    super.key,
    required this.name,
    required this.service,
  });

  final String name;
  final String service;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Assets.img.profil.image(width: 45, height: 45),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              service,
              style: const TextStyle(
                color: textColor,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const Spacer(),
        GestureDetector(
          onTap: () {
            locator<NavigationService>().navigateToArtisanDetailsView();
          },
          child: Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: orange,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Voir détails",
              style: TextStyle(
                color: white,
                fontSize: 14,
              ),
            ),
          ),
        )
      ],
    );
  }
}
