import 'package:velocity_x/velocity_x.dart';

const symbolRegex =
    "[`~!@#\$%^&*()_-+=<>?:\"{}|,.///;'\\[]·~！@#￥%……&*（）——-+={}|《》？：“”【】、；‘’，。、]";

RegExp passwordRegex =
    RegExp(r'^(?=.*?[a-zA-Z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');

String? emptyValidator(String? s) {
  if (s.isEmptyOrNull) {
    return "Veuillez entrer une valeur.";
  }
  return null;
}

String? emailValidator(String? s) {
  if (s.isEmptyOrNull) {
    return "Veuillez entrer une valeur.";
  }

  if (!isEmail(s)) {
    return "Veuillez entrer un email correct.";
  }

  return null;
}

String? passwordValidator(String? s) {
  if (s.isEmptyOrNull) {
    return "Veuillez entrer une valeur.";
  }

  if (!passwordRegex.hasMatch(s!)) {
    return "Veuillez entrer un mot de passe correct.";
  }

  return null;
}

bool isEmail(String? s) {
  if (s == null) return false;
  return s.validateEmail();
}
