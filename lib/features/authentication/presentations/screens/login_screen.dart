import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../core/common/custom_text.dart';
import '../../../../core/common/custom_textformfield.dart';
import '../../../../core/utils/constants/app_colors.dart';
import '../../../../core/utils/constants/logo_path.dart';
import '../../../../routes/app_routes.dart';
import '../../controllers/login_controller.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final LoginController loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 50.h, horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Image(
                  image: AssetImage(LogoPath.appLogo),
                  height: 120.h,
                  width: 120.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(
                      text: 'Log in',
                      fontSize: 24.sp,
                    ),
                    Text(
                      "hello, Welcome back to your account",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            CustomTextFormField(
              hintText: "Enter Your Email Address",
              controller: emailController,
            ),
            SizedBox(height: 20),
            CustomTextFormField(
              controller: passwordController,
              hintText: "Enter Password",
              obscureText: true,
              suffixIcon: IconButton(
                icon: const Icon(Icons.visibility_off, color: Colors.grey),
                onPressed: () {},
              ),
            ),
            SizedBox(height: 5.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Forgot password?",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                )
              ],
            ),
            SizedBox(height: 60.h),
            Obx(() {
              return ElevatedButton(
                onPressed: loginController.isLoading.value
                    ? null
                    : () {
                  loginController.login(
                    emailController.text,
                    passwordController.text,
                  );
                },
                child: Center(
                  child: loginController.isLoading.value
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Log in"),
                ),
              );
            }),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Don't have an account?",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.toNamed(AppRoute.signUpScreen);
                  },
                  child: const Text(
                    " Sign up",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
