import 'package:artik/gen/assets.gen.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/views/home/home_viewmodel.dart';
import 'package:artik/ui/widgets/common/custom_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class ClientHomeView extends StackedView<HomeViewModel> {
  const ClientHomeView({Key? key}) : super(key: key);

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bonjour ${viewModel.user} 👋',
            style: const TextStyle(
              color: blue,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 16),
          CustomSearchBar(controller: viewModel.searchController),
          const SizedBox(height: 16),
          const Text(
            "Catégories",
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          CategoryComponent(),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF005B9B),
                  Color(0xFFA3D2F4),
                ],
              ),
            ),
            child: const Center(
              child: Text(
                'Bénéficier de -10% sur votre troisième réservation!',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Artisans en vedette",
            style: TextStyle(
              color: textColor,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          const FeaturedArtisansComponent(
            name: 'Isabelle Martin',
            service: 'Couturière',
            adresse: "Abomey Calavi",
            star: '4.8',
          ),
          const SizedBox(height: 16),
          const FeaturedArtisansComponent(
            name: 'Isabelle Martin',
            service: 'Couturière',
            adresse: "Abomey Calavi",
            star: '4.8',
          ),
        ],
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}


class CategoryComponent extends ViewModelWidget<HomeViewModel> {
  CategoryComponent({super.key});

  final icons = [
    Assets.svg.hairCut,
    Assets.svg.sewingMachine,
    Assets.svg.makeup,
    Assets.svg.nailPolish,
    Assets.svg.photography,
    Assets.svg.birthdayCake,
  ];

  final labels = [
    'Coiffure',
    'Couture',
    'Maquillage',
    'Onglerie',
    'Photographie',
    'Pâtisserie',
  ];

  @override
  Widget build(BuildContext context, HomeViewModel viewModel) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 3,
      children: viewModel.categories.map((category) {
        final iconIndex = labels.indexOf(category.name);
        return GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: orange),
            ),
            child: Row(
              children: [
                if (iconIndex >= 0) icons[iconIndex].svg(height: 24, width: 24),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    category.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

class FeaturedArtisansComponent extends StatelessWidget {
  const FeaturedArtisansComponent({
    super.key,
    required this.name,
    required this.service,
    required this.adresse,
    required this.star,
  });

  final String name;
  final String service;
  final String adresse;
  final String star;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFF0F0F0),
              blurRadius: 6,
            ),
          ]),
      child: Row(
        children: [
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
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    color: blue,
                    size: 16,
                  ),
                  Text(
                    adresse,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: yellow,
                    size: 16,
                  ),
                  Text(
                    star,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              color: blue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "Réserver",
              style: TextStyle(
                color: white,
                fontSize: 14,
              ),
            ),
          )
        ],
      ),
    );
  }
}
/*
class CategoryComponent extends StatelessWidget {
  CategoryComponent({super.key});

  final icons = [
    Assets.svg.hairCut,
    Assets.svg.sewingMachine,
    Assets.svg.makeup,
    Assets.svg.nailPolish,
    Assets.svg.photography,
    Assets.svg.birthdayCake,
  ];

  final labels = [
    'Coiffure',
    'Couture',
    'Maquillage',
    'Onglerie',
    'Photographie',
    'Pâtisserie',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 3,
      children: List.generate(icons.length, (index) {
        return GestureDetector(
          onTap: () => _handleTap(index),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: orange),
            ),
            child: Row(
              children: [
                icons[index].svg(
                  height: 24,
                  width: 24,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    labels[index],
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

void _handleTap(int index) {
  switch (index) {
    case 0:
      break;
    case 1:
      break;
    case 2:
      break;
    case 3:
      break;
    case 4:
      break;
    case 5:
      break;
    case 6:
      break;
  }
}
*/