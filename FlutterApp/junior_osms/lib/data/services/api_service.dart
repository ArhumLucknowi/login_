import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../models/api_response.dart';
import '../local/secure_storage.dart';
import '../../core/constants/app_constants.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<bool> _hasInternet() async {
    return await Connectivity().checkConnectivity() != ConnectivityResult.none;
  }

  Future<ApiResponse> _request(Future<Response> Function() call) async {
    if (!await _hasInternet()) {
      return ApiResponse(success: false, message: "No internet");
    }

    try {
      final token = await SecureStorage.getToken();

      _dio.options = BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: AppConstants.apiTimeout,
        receiveTimeout: AppConstants.apiTimeout,
        headers: token != null ? {'Authorization': 'Bearer $token'} : {},
      );

      final response = await call();

      return ApiResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        await SecureStorage.clearAll();
      }

      return ApiResponse(
        success: false,
        message: e.response?.data['message'] ?? 'Request failed',
      );
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  Future<ApiResponse> get(String endpoint) => _request(() => _dio.get(endpoint));
  Future<ApiResponse> post(String endpoint, dynamic body) =>
      _request(() => _dio.post(endpoint, data: body));
  Future<ApiResponse> put(String endpoint, dynamic body) =>
      _request(() => _dio.put(endpoint, data: body));
}