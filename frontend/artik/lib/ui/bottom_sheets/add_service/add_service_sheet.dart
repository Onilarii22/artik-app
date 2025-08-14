import 'package:artik/ui/bottom_sheets/add_service/add_service_sheet.form.dart';
import 'package:artik/ui/common/app_colors.dart';
import 'package:artik/ui/widgets/common/custom_button.dart';
import 'package:artik/ui/widgets/common/custom_input.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import 'package:stacked_shared/stacked_shared.dart';

import 'add_service_sheet_model.dart';

@FormView(
  fields: [
    FormTextField(name: "name"),
    FormTextField(name: "price"),
  ],
)
class AddServiceSheet extends StackedView<AddServiceSheetModel>
    with $AddServiceSheet {
  final Function(SheetResponse response)? completer;
  final SheetRequest request;
  const AddServiceSheet({
    Key? key,
    required this.completer,
    required this.request,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    AddServiceSheetModel viewModel,
    Widget? child,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Text(
                'Ajouter un service',
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  completer!(SheetResponse());
                },
                child: const Icon(Icons.close, color: textColor),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: nameController,
            label: 'Nom',
          ),
          const SizedBox(height: 16),
          CustomInput(
            controller: priceController,
            label: 'Prix',
          ),
          const SizedBox(height: 32),
          CustomButton(
            title: "Ajouter",
            isLoading: viewModel.isBusy,
            onPressed: () async {
              await viewModel.submit();
              completer!(SheetResponse());
            },
          ),
        ],
      ),
    );
  }

  @override
  void onViewModelReady(AddServiceSheetModel viewModel) {
    syncFormWithViewModel(viewModel);
  }

  @override
  AddServiceSheetModel viewModelBuilder(BuildContext context) =>
      AddServiceSheetModel();
}
