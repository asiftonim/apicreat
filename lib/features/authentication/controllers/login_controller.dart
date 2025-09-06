import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../model/login_response_model.dart';

class LoginController extends GetxController {
  var isLoading = false.obs;
  var loginResponse = Rxn<LoginResponseModel>();

  Future<void> login(String email, String password) async {
    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse("https://api.escuelajs.co/api/v1/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        loginResponse.value = LoginResponseModel.fromJson(data);
        Get.snackbar("Success", "Login Successful");

         // টোকেন সেভ করার জন্য SharedPreferences ব্যবহার করতে পারেন
         final prefs = await SharedPreferences.getInstance();
         prefs.setString("token", loginResponse.value!.accessToken);

      } else {
        Get.snackbar("Error", "Invalid email or password");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
