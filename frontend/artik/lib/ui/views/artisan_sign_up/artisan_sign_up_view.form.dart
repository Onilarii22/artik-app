// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedFormGenerator
// **************************************************************************

// ignore_for_file: public_member_api_docs, constant_identifier_names, non_constant_identifier_names,unnecessary_this

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

const bool _autoTextFieldValidation = true;

const String LastnameValueKey = 'lastname';
const String FirstnameValueKey = 'firstname';
const String EmailValueKey = 'email';
const String PhoneValueKey = 'phone';
const String CategoryValueKey = 'category';
const String LocationValueKey = 'location';
const String DescriptionValueKey = 'description';
const String NpiValueKey = 'npi';
const String RccmValueKey = 'rccm';

final Map<String, TextEditingController>
    _ArtisanSignUpViewTextEditingControllers = {};

final Map<String, FocusNode> _ArtisanSignUpViewFocusNodes = {};

final Map<String, String? Function(String?)?>
    _ArtisanSignUpViewTextValidations = {
  LastnameValueKey: null,
  FirstnameValueKey: null,
  EmailValueKey: null,
  PhoneValueKey: null,
  CategoryValueKey: null,
  LocationValueKey: null,
  DescriptionValueKey: null,
  NpiValueKey: null,
  RccmValueKey: null,
};

mixin $ArtisanSignUpView {
  TextEditingController get lastnameController =>
      _getFormTextEditingController(LastnameValueKey);
  TextEditingController get firstnameController =>
      _getFormTextEditingController(FirstnameValueKey);
  TextEditingController get emailController =>
      _getFormTextEditingController(EmailValueKey);
  TextEditingController get phoneController =>
      _getFormTextEditingController(PhoneValueKey);
  TextEditingController get categoryController =>
      _getFormTextEditingController(CategoryValueKey);
  TextEditingController get locationController =>
      _getFormTextEditingController(LocationValueKey);
  TextEditingController get descriptionController =>
      _getFormTextEditingController(DescriptionValueKey);
  TextEditingController get npiController =>
      _getFormTextEditingController(NpiValueKey);
  TextEditingController get rccmController =>
      _getFormTextEditingController(RccmValueKey);

  FocusNode get lastnameFocusNode => _getFormFocusNode(LastnameValueKey);
  FocusNode get firstnameFocusNode => _getFormFocusNode(FirstnameValueKey);
  FocusNode get emailFocusNode => _getFormFocusNode(EmailValueKey);
  FocusNode get phoneFocusNode => _getFormFocusNode(PhoneValueKey);
  FocusNode get categoryFocusNode => _getFormFocusNode(CategoryValueKey);
  FocusNode get locationFocusNode => _getFormFocusNode(LocationValueKey);
  FocusNode get descriptionFocusNode => _getFormFocusNode(DescriptionValueKey);
  FocusNode get npiFocusNode => _getFormFocusNode(NpiValueKey);
  FocusNode get rccmFocusNode => _getFormFocusNode(RccmValueKey);

  TextEditingController _getFormTextEditingController(
    String key, {
    String? initialValue,
  }) {
    if (_ArtisanSignUpViewTextEditingControllers.containsKey(key)) {
      return _ArtisanSignUpViewTextEditingControllers[key]!;
    }

    _ArtisanSignUpViewTextEditingControllers[key] =
        TextEditingController(text: initialValue);
    return _ArtisanSignUpViewTextEditingControllers[key]!;
  }

  FocusNode _getFormFocusNode(String key) {
    if (_ArtisanSignUpViewFocusNodes.containsKey(key)) {
      return _ArtisanSignUpViewFocusNodes[key]!;
    }
    _ArtisanSignUpViewFocusNodes[key] = FocusNode();
    return _ArtisanSignUpViewFocusNodes[key]!;
  }

  /// Registers a listener on every generated controller that calls [model.setData()]
  /// with the latest textController values
  void syncFormWithViewModel(FormStateHelper model) {
    lastnameController.addListener(() => _updateFormData(model));
    firstnameController.addListener(() => _updateFormData(model));
    emailController.addListener(() => _updateFormData(model));
    phoneController.addListener(() => _updateFormData(model));
    categoryController.addListener(() => _updateFormData(model));
    locationController.addListener(() => _updateFormData(model));
    descriptionController.addListener(() => _updateFormData(model));
    npiController.addListener(() => _updateFormData(model));
    rccmController.addListener(() => _updateFormData(model));

    _updateFormData(model, forceValidate: _autoTextFieldValidation);
  }

  /// Registers a listener on every generated controller that calls [model.setData()]
  /// with the latest textController values
  @Deprecated(
    'Use syncFormWithViewModel instead.'
    'This feature was deprecated after 3.1.0.',
  )
  void listenToFormUpdated(FormViewModel model) {
    lastnameController.addListener(() => _updateFormData(model));
    firstnameController.addListener(() => _updateFormData(model));
    emailController.addListener(() => _updateFormData(model));
    phoneController.addListener(() => _updateFormData(model));
    categoryController.addListener(() => _updateFormData(model));
    locationController.addListener(() => _updateFormData(model));
    descriptionController.addListener(() => _updateFormData(model));
    npiController.addListener(() => _updateFormData(model));
    rccmController.addListener(() => _updateFormData(model));

    _updateFormData(model, forceValidate: _autoTextFieldValidation);
  }

  /// Updates the formData on the FormViewModel
  void _updateFormData(FormStateHelper model, {bool forceValidate = false}) {
    model.setData(
      model.formValueMap
        ..addAll({
          LastnameValueKey: lastnameController.text,
          FirstnameValueKey: firstnameController.text,
          EmailValueKey: emailController.text,
          PhoneValueKey: phoneController.text,
          CategoryValueKey: categoryController.text,
          LocationValueKey: locationController.text,
          DescriptionValueKey: descriptionController.text,
          NpiValueKey: npiController.text,
          RccmValueKey: rccmController.text,
        }),
    );

    if (_autoTextFieldValidation || forceValidate) {
      updateValidationData(model);
    }
  }

  bool validateFormFields(FormViewModel model) {
    _updateFormData(model, forceValidate: true);
    return model.isFormValid;
  }

  /// Calls dispose on all the generated controllers and focus nodes
  void disposeForm() {
    // The dispose function for a TextEditingController sets all listeners to null

    for (var controller in _ArtisanSignUpViewTextEditingControllers.values) {
      controller.dispose();
    }
    for (var focusNode in _ArtisanSignUpViewFocusNodes.values) {
      focusNode.dispose();
    }

    _ArtisanSignUpViewTextEditingControllers.clear();
    _ArtisanSignUpViewFocusNodes.clear();
  }
}

extension ValueProperties on FormStateHelper {
  bool get hasAnyValidationMessage => this
      .fieldsValidationMessages
      .values
      .any((validation) => validation != null);

  bool get isFormValid {
    if (!_autoTextFieldValidation) this.validateForm();

    return !hasAnyValidationMessage;
  }

  String? get lastnameValue => this.formValueMap[LastnameValueKey] as String?;
  String? get firstnameValue => this.formValueMap[FirstnameValueKey] as String?;
  String? get emailValue => this.formValueMap[EmailValueKey] as String?;
  String? get phoneValue => this.formValueMap[PhoneValueKey] as String?;
  String? get categoryValue => this.formValueMap[CategoryValueKey] as String?;
  String? get locationValue => this.formValueMap[LocationValueKey] as String?;
  String? get descriptionValue =>
      this.formValueMap[DescriptionValueKey] as String?;
  String? get npiValue => this.formValueMap[NpiValueKey] as String?;
  String? get rccmValue => this.formValueMap[RccmValueKey] as String?;

  set lastnameValue(String? value) {
    this.setData(
      this.formValueMap..addAll({LastnameValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(
        LastnameValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[LastnameValueKey]?.text =
          value ?? '';
    }
  }

  set firstnameValue(String? value) {
    this.setData(
      this.formValueMap..addAll({FirstnameValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(
        FirstnameValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[FirstnameValueKey]?.text =
          value ?? '';
    }
  }

  set emailValue(String? value) {
    this.setData(
      this.formValueMap..addAll({EmailValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(EmailValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[EmailValueKey]?.text =
          value ?? '';
    }
  }

  set phoneValue(String? value) {
    this.setData(
      this.formValueMap..addAll({PhoneValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(PhoneValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[PhoneValueKey]?.text =
          value ?? '';
    }
  }

  set categoryValue(String? value) {
    this.setData(
      this.formValueMap..addAll({CategoryValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(
        CategoryValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[CategoryValueKey]?.text =
          value ?? '';
    }
  }

  set locationValue(String? value) {
    this.setData(
      this.formValueMap..addAll({LocationValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(
        LocationValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[LocationValueKey]?.text =
          value ?? '';
    }
  }

  set descriptionValue(String? value) {
    this.setData(
      this.formValueMap..addAll({DescriptionValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(
        DescriptionValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[DescriptionValueKey]?.text =
          value ?? '';
    }
  }

  set npiValue(String? value) {
    this.setData(
      this.formValueMap..addAll({NpiValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(NpiValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[NpiValueKey]?.text = value ?? '';
    }
  }

  set rccmValue(String? value) {
    this.setData(
      this.formValueMap..addAll({RccmValueKey: value}),
    );

    if (_ArtisanSignUpViewTextEditingControllers.containsKey(RccmValueKey)) {
      _ArtisanSignUpViewTextEditingControllers[RccmValueKey]?.text =
          value ?? '';
    }
  }

  bool get hasLastname =>
      this.formValueMap.containsKey(LastnameValueKey) &&
      (lastnameValue?.isNotEmpty ?? false);
  bool get hasFirstname =>
      this.formValueMap.containsKey(FirstnameValueKey) &&
      (firstnameValue?.isNotEmpty ?? false);
  bool get hasEmail =>
      this.formValueMap.containsKey(EmailValueKey) &&
      (emailValue?.isNotEmpty ?? false);
  bool get hasPhone =>
      this.formValueMap.containsKey(PhoneValueKey) &&
      (phoneValue?.isNotEmpty ?? false);
  bool get hasCategory =>
      this.formValueMap.containsKey(CategoryValueKey) &&
      (categoryValue?.isNotEmpty ?? false);
  bool get hasLocation =>
      this.formValueMap.containsKey(LocationValueKey) &&
      (locationValue?.isNotEmpty ?? false);
  bool get hasDescription =>
      this.formValueMap.containsKey(DescriptionValueKey) &&
      (descriptionValue?.isNotEmpty ?? false);
  bool get hasNpi =>
      this.formValueMap.containsKey(NpiValueKey) &&
      (npiValue?.isNotEmpty ?? false);
  bool get hasRccm =>
      this.formValueMap.containsKey(RccmValueKey) &&
      (rccmValue?.isNotEmpty ?? false);

  bool get hasLastnameValidationMessage =>
      this.fieldsValidationMessages[LastnameValueKey]?.isNotEmpty ?? false;
  bool get hasFirstnameValidationMessage =>
      this.fieldsValidationMessages[FirstnameValueKey]?.isNotEmpty ?? false;
  bool get hasEmailValidationMessage =>
      this.fieldsValidationMessages[EmailValueKey]?.isNotEmpty ?? false;
  bool get hasPhoneValidationMessage =>
      this.fieldsValidationMessages[PhoneValueKey]?.isNotEmpty ?? false;
  bool get hasCategoryValidationMessage =>
      this.fieldsValidationMessages[CategoryValueKey]?.isNotEmpty ?? false;
  bool get hasLocationValidationMessage =>
      this.fieldsValidationMessages[LocationValueKey]?.isNotEmpty ?? false;
  bool get hasDescriptionValidationMessage =>
      this.fieldsValidationMessages[DescriptionValueKey]?.isNotEmpty ?? false;
  bool get hasNpiValidationMessage =>
      this.fieldsValidationMessages[NpiValueKey]?.isNotEmpty ?? false;
  bool get hasRccmValidationMessage =>
      this.fieldsValidationMessages[RccmValueKey]?.isNotEmpty ?? false;

  String? get lastnameValidationMessage =>
      this.fieldsValidationMessages[LastnameValueKey];
  String? get firstnameValidationMessage =>
      this.fieldsValidationMessages[FirstnameValueKey];
  String? get emailValidationMessage =>
      this.fieldsValidationMessages[EmailValueKey];
  String? get phoneValidationMessage =>
      this.fieldsValidationMessages[PhoneValueKey];
  String? get categoryValidationMessage =>
      this.fieldsValidationMessages[CategoryValueKey];
  String? get locationValidationMessage =>
      this.fieldsValidationMessages[LocationValueKey];
  String? get descriptionValidationMessage =>
      this.fieldsValidationMessages[DescriptionValueKey];
  String? get npiValidationMessage =>
      this.fieldsValidationMessages[NpiValueKey];
  String? get rccmValidationMessage =>
      this.fieldsValidationMessages[RccmValueKey];
}

extension Methods on FormStateHelper {
  setLastnameValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[LastnameValueKey] = validationMessage;
  setFirstnameValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[FirstnameValueKey] = validationMessage;
  setEmailValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[EmailValueKey] = validationMessage;
  setPhoneValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[PhoneValueKey] = validationMessage;
  setCategoryValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[CategoryValueKey] = validationMessage;
  setLocationValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[LocationValueKey] = validationMessage;
  setDescriptionValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[DescriptionValueKey] = validationMessage;
  setNpiValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[NpiValueKey] = validationMessage;
  setRccmValidationMessage(String? validationMessage) =>
      this.fieldsValidationMessages[RccmValueKey] = validationMessage;

  /// Clears text input fields on the Form
  void clearForm() {
    lastnameValue = '';
    firstnameValue = '';
    emailValue = '';
    phoneValue = '';
    categoryValue = '';
    locationValue = '';
    descriptionValue = '';
    npiValue = '';
    rccmValue = '';
  }

  /// Validates text input fields on the Form
  void validateForm() {
    this.setValidationMessages({
      LastnameValueKey: getValidationMessage(LastnameValueKey),
      FirstnameValueKey: getValidationMessage(FirstnameValueKey),
      EmailValueKey: getValidationMessage(EmailValueKey),
      PhoneValueKey: getValidationMessage(PhoneValueKey),
      CategoryValueKey: getValidationMessage(CategoryValueKey),
      LocationValueKey: getValidationMessage(LocationValueKey),
      DescriptionValueKey: getValidationMessage(DescriptionValueKey),
      NpiValueKey: getValidationMessage(NpiValueKey),
      RccmValueKey: getValidationMessage(RccmValueKey),
    });
  }
}

/// Returns the validation message for the given key
String? getValidationMessage(String key) {
  final validatorForKey = _ArtisanSignUpViewTextValidations[key];
  if (validatorForKey == null) return null;

  String? validationMessageForKey = validatorForKey(
    _ArtisanSignUpViewTextEditingControllers[key]!.text,
  );

  return validationMessageForKey;
}

/// Updates the fieldsValidationMessages on the FormViewModel
void updateValidationData(FormStateHelper model) =>
    model.setValidationMessages({
      LastnameValueKey: getValidationMessage(LastnameValueKey),
      FirstnameValueKey: getValidationMessage(FirstnameValueKey),
      EmailValueKey: getValidationMessage(EmailValueKey),
      PhoneValueKey: getValidationMessage(PhoneValueKey),
      CategoryValueKey: getValidationMessage(CategoryValueKey),
      LocationValueKey: getValidationMessage(LocationValueKey),
      DescriptionValueKey: getValidationMessage(DescriptionValueKey),
      NpiValueKey: getValidationMessage(NpiValueKey),
      RccmValueKey: getValidationMessage(RccmValueKey),
    });
