import 'package:flutter/material.dart';
import 'package:login_and_signup/services/api_service.dart';

class LoginProvider extends ChangeNotifier {
  bool loginSuccess = false;
  var email = TextEditingController();
  var password = TextEditingController();

  Future<void> checkLogin() async {
    var res = await ApiService.Login(email.text, password.text);
    loginSuccess = res ? true : false;
    notifyListeners();
  }
}
