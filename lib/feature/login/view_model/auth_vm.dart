import 'package:get/get.dart';

class AuthVM extends GetxController {
  var isLoggedIn = false.obs;

  Future<bool> login(String email, String password) async {
    if (email == 'kuvaka@tech.com' && password == 'password123') {
      isLoggedIn.value = true;
      return true;
    }
    return false;
  }
}
