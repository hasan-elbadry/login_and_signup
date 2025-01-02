import 'package:flutter/material.dart';
import 'package:login_and_signup/providers/login_provider.dart';
import 'package:login_and_signup/screens/signup_screen.dart';
import 'package:provider/provider.dart';

import '../widgets/text_form_custom.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Login',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Consumer<LoginProvider>(
            builder: (context, value, child) => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                textFormCustom('email', false, value.email),
                const SizedBox(height: 15),
                textFormCustom('password', true, value.password),
                const SizedBox(height: 15),
                ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        value.checkLogin();
                        if (value.loginSuccess) {
                          print('true');
                        }
                      }
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(15),
                      child: Text(
                        'Login',
                        style: TextStyle(fontSize: 25),
                      ),
                    )),
                const SizedBox(height: 15),
                TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ));
                    },
                    child:
                        const Text('Sign up', style: TextStyle(fontSize: 25)))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
