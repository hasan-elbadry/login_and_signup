import 'package:flutter/material.dart';
import 'package:login_and_signup/services/api_service.dart';

class SignupProvider extends ChangeNotifier {
  bool signupSuccess = false;
  var email = TextEditingController();
  var password = TextEditingController();
  var name = TextEditingController();
  var phone = TextEditingController();

  Future<void> checkSignup() async {
    var res = await ApiService.Signup(
        email.text, password.text, phone.text, name.text);
    signupSuccess = res ? true : false;
    notifyListeners();
  }
}
