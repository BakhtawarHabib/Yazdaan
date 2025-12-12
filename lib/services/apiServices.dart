import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yazdaan/constants/shared_ref.dart';
import 'package:yazdaan/login/login_screen.dart';
import 'package:yazdaan/services/apiUrls.dart';
import 'package:yazdaan/widgets/globalDialog.dart';
import 'package:yazdaan/widgets/showLoaderDialog.dart';
import '../config/utils.dart';

class ApiServices {
  static String exceptionFormat(url, code, res) =>
      'EndPoint => $url\nStatus Code => $code\nResponse => $res';
  static Future<String?> getMethod({
    required String feedUrl,
    bool useToken = false,
  }) async {
    Map<String, String> headers = {'Content-Type': 'application/json'};

    if (useToken) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    var request = http.Request('GET', Uri.parse('${ApiUrls.baseUrl}$feedUrl'));
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    String result = await response.stream.bytesToString();

    logger.i(
      'EndPoint => ${request.url}\nStatus Code => ${response.statusCode}\nResponse => $result',
    );

    if (response.statusCode == 200) {
      return result;
    } else if (response.statusCode == 401) {
      await removeUserData();
      Get.offAll(
        () => LoginScreen(),
        transition: Transition.rightToLeft,
        duration: const Duration(milliseconds: 600),
      );
      return result;
    }
    return result;
  }

  static Future<String?> postMethod({
    required BuildContext context,
    required String feedUrl,
    Map<String, dynamic>? fields,
    bool useToken = false,
    bool isShowLoader = true,
  }) async {
    if (context != null && isShowLoader == true) {
      showLoaderDialog(context);
    }

    try {
      Map<String, String> headers = {
        'Content-Type': 'application/json; charset=UTF-8',
      };

      if (useToken) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString("token");
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
      }

      final response = await http.post(
        Uri.parse('${ApiUrls.baseUrl}$feedUrl'),
        headers: headers,
        body: fields != null ? jsonEncode(fields) : null,
      );

      logger.i(
        'EndPoint => ${ApiUrls.baseUrl}$feedUrl\n'
        'Status Code => ${response.statusCode}\n'
        'Response => ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (context != null) Get.back();
        return response.body;
      } else {
        if (context != null) Get.back();

        final jd = jsonDecode(response.body);
        await showCupertinoDialog(
          context: context,
          builder: (context) => GlobalDialog(message: jd["message"].toString()),
        );
        return null;
      }
    } catch (error, stackTrace) {
      if (context != null) Get.back();

      log('Error => $error');
      logger.e('StackTrace => $stackTrace');

      await showCupertinoDialog(
        context: context,
        builder: (context) => GlobalDialog(message: "Something went wrong"),
      );

      return null;
    }
  }

  static Future<String?> postMultiPartQuery({
    required String feedUrl,
    Map<String, String>? fields,
    Map<String, String>? files,
    bool returnAnyResponse = false,
  }) async {
    try {
      var headers = {"Content-Type": "multipart/form-data"};
      var request = http.MultipartRequest('POST', Uri.parse('$feedUrl'));
      if (fields != null) {
        request.fields.addAll(fields);
      }
      if (files != null) {
        files.forEach((key, value) async {
          request.files.add(
            await http.MultipartFile.fromPath(
              key,
              value,
              filename: value.split("/").last,
            ),
          );
        });
      }
      request.headers.addAll(headers);
      http.StreamedResponse response = await request.send();
      String resBody = await response.stream.bytesToString();
      logger.i(exceptionFormat(request.url, response.statusCode, resBody));
      final jd = json.decode(resBody);
      logger.d('Decoded Response => $jd');
      if (returnAnyResponse) return resBody;
      if (response.statusCode == 200) {
        return resBody;
      } else {
        debugPrint('error');
        return null;
      }
    } catch (error) {
      debugPrint('Error => $error');
      logger.e(
        'Error: ApiService -> postMultiPartMethod -> API Do = $feedUrl, Error => $error',
      );
      return null;
    }
  }

  static Future<String?> putMethod({
    required BuildContext context,
    required String feedUrl,
    Map<String, dynamic>? fields,
    bool useToken = false,
  }) async {
    try {
      Map<String, String> headers = {
        'Content-Type': 'application/json; charset=UTF-8',
      };

      if (useToken) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString("token");
        log(token.toString());
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
      }

      final response = await http.put(
        Uri.parse('${ApiUrls.baseUrl}$feedUrl'),
        headers: headers,
        body: fields != null ? jsonEncode(fields) : null,
      );

      logger.i(
        'EndPoint => ${ApiUrls.baseUrl}$feedUrl\n'
        'Status Code => ${response.statusCode}\n'
        'Response => ${response.body}',
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.body;
      } else {
        final jd = jsonDecode(response.body);
        await showCupertinoDialog(
          context: context,
          builder: (context) => GlobalDialog(message: jd["message"].toString()),
        );
        return null;
      }
    } catch (error, stackTrace) {
      if (context != null) Get.back(); // Hide loader

      log('Error => $error');
      logger.e('StackTrace => $stackTrace');

      await showCupertinoDialog(
        context: context,
        builder: (context) => GlobalDialog(message: "Something went wrong"),
      );

      return null;
    }
  }

  static Future<dynamic> multipartPutMethod({
    required BuildContext context,
    required String feedUrl,
    required bool useToken,
    required Map<String, String> fields,
    File? file,
    String fileField = "file",
  }) async {
    final uri = Uri.parse('${ApiUrls.baseUrl}$feedUrl');
    final request = http.MultipartRequest("PUT", uri);

    if (useToken) {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';
      request.headers['Authorization'] = "Bearer $token";
    }

    request.fields.addAll(fields);

    if (file != null) {
      request.files.add(
        await http.MultipartFile.fromPath(fileField, file.path),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.body;
    } else {
      throw Exception("Failed: ${response.statusCode} ${response.body}");
    }
  }

  static Future<String?> deleteMethod({
    required BuildContext context,
    required String feedUrl,
    bool useToken = false,
    bool isShowLoader = true,
  }) async {
    if (isShowLoader) {
      showLoaderDialog(context);
    }

    try {
      Map<String, String> headers = {
        'Content-Type': 'application/json; charset=UTF-8',
      };

      if (useToken) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString("token");
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
      }

      final response = await http.delete(
        Uri.parse('${ApiUrls.baseUrl}$feedUrl'),
        headers: headers,
      );

      logger.i(
        'EndPoint => ${ApiUrls.baseUrl}$feedUrl\n'
        'Status Code => ${response.statusCode}\n'
        'Response => ${response.body}',
      );

      if (isShowLoader) Get.back(); // hide loader

      if (response.statusCode == 200 || response.statusCode == 204) {
        return response.body.isNotEmpty ? response.body : "Deleted";
      } else {
        final jd = jsonDecode(response.body);
        await showCupertinoDialog(
          context: context,
          builder: (context) => GlobalDialog(message: jd["message"].toString()),
        );
        return null;
      }
    } catch (error, stackTrace) {
      if (isShowLoader) Get.back();
      log('Error => $error');
      logger.e('StackTrace => $stackTrace');

      await showCupertinoDialog(
        context: context,
        builder:
            (context) => const GlobalDialog(message: "Something went wrong"),
      );

      return null;
    }
  }

  static Future<String?> patchMethod({
    required BuildContext context,
    required String feedUrl,
    Map<String, dynamic>? fields,
    bool useToken = false,
    bool isShowLoader = true,
  }) async {
    if (isShowLoader) {
      showLoaderDialog(context);
    }

    try {
      Map<String, String> headers = {
        'Content-Type': 'application/json; charset=UTF-8',
      };

      if (useToken) {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString("token");
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
      }

      final response = await http.patch(
        Uri.parse('${ApiUrls.baseUrl}$feedUrl'),
        headers: headers,
        body: fields != null ? jsonEncode(fields) : null,
      );

      logger.i(
        'EndPoint => ${ApiUrls.baseUrl}$feedUrl\n'
        'Status Code => ${response.statusCode}\n'
        'Response => ${response.body}',
      );

      if (isShowLoader) Get.back(); // hide loader

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.body;
      } else {
        final jd = jsonDecode(response.body);
        await showCupertinoDialog(
          context: context,
          builder: (context) => GlobalDialog(message: jd["message"].toString()),
        );
        return null;
      }
    } catch (error, stackTrace) {
      if (isShowLoader) Get.back();
      log('Error => $error');
      logger.e('StackTrace => $stackTrace');

      await showCupertinoDialog(
        context: context,
        builder:
            (context) => const GlobalDialog(message: "Something went wrong"),
      );

      return null;
    }
  }
}
