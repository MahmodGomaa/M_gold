import 'package:dio/dio.dart';
import 'api_constants.dart';

class DioHelper {
  static late Dio dio;

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError:
            true, // استلام البيانات حتى لو حدث خطأ من السيرفر
        connectTimeout: const Duration(seconds: 20), // مهلة الاتصال 20 ثانية
        receiveTimeout: const Duration(
          seconds: 20,
        ), // مهلة استلام البيانات 20 ثانية
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  static Future<Response> getData({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
    String? token,
  }) async {
    final res = await dio.get(endPoint, queryParameters: queryParameters);
    return res;
  }
}
