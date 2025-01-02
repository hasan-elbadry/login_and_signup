import 'package:dio/dio.dart';

class ApiService {
  static var dio = Dio();

  static Future<bool> Login(String email, String password) async {
    var res = await dio.post('https://student.valuxapps.com/api/login',
        data: <String, dynamic>{
          'email': email,
          'password': password,
        });
    return res.data['status'] == true ? true : false;
  }

  static Future<bool> Signup(
      String email, String password, String phone, String name) async {
    var res = await dio.post('https://student.valuxapps.com/api/register',
        data: <String, dynamic>{
          'phone': phone,
          'name': name,
          'email': email,
          'password': password,
        });
    return res.data['status'] == true ? true : false;
  }
}
