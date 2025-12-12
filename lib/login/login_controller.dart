import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:yazdaan/config/utils.dart';
import 'package:yazdaan/otpVerification/otpScreen.dart';
import 'package:yazdaan/services/apiServices.dart';
import 'package:yazdaan/services/apiUrls.dart';

class LoginController extends GetxController {
  final TextEditingController uIDController = TextEditingController(
    text: "NAA453",
  );
  final TextEditingController passwordController = TextEditingController(
    text: "password123",
  );
  final TextEditingController emailController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  Future<void> uidLoginApi(
    BuildContext context,
    String uid,
    String password,
  ) async {
    Map<String, String> body = {"uid": uid, "password": password};
    await ApiServices.postMethod(
          feedUrl: ApiUrls.login,
          fields: body,
          context: context,
        )
        .then((res) async {
          if (res == null) return;
          dynamic data = jsonDecode(res);
          log(data.toString());

          Get.to(
            () => OtpVerificationScreen(password: password, uid: uid),
            transition: Transition.rightToLeft,
            duration: const Duration(milliseconds: 600),
          );
          update();
        })
        .onError((error, stackTrace) {
          logger.e('Error => $error');
          logger.e('StackTrace => $stackTrace');
        });
  }
}
