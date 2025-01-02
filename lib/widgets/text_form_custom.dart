import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget textFormCustom(
    String title, bool isPassword, TextEditingController data) {
  return TextFormField(
    validator: (value) {
      if (value == null || value.isEmpty) return 'please enter an message';
      return null;
    },
    controller: data,
    obscureText: isPassword,
    decoration: InputDecoration(
        label: Text(title),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
  );
}
