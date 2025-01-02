import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/signup_provider.dart';
import '../widgets/text_form_custom.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sign up',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<SignupProvider>(
        builder: (context, value, child) => Padding(
          padding: const EdgeInsets.all(15),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                textFormCustom('name', false, value.name),
                const SizedBox(height: 15),
                textFormCustom('phone', false, value.phone),
                const SizedBox(height: 15),
                textFormCustom('email', false, value.email),
                const SizedBox(height: 15),
                textFormCustom('password', true, value.password),
                const SizedBox(height: 15),
                ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        value.checkSignup();
                        if (value.signupSuccess) {
                          print('true');
                        }
                      }
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(15),
                      child: Text(
                        'Sign up',
                        style: TextStyle(fontSize: 25),
                      ),
                    )),
                const SizedBox(height: 15),
                TextButton(
                    onPressed: () {},
                    child: const Text('Login', style: TextStyle(fontSize: 25)))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
