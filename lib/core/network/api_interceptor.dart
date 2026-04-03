import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // .env에서 공공데이터포털 API 키 로드
    final apiKey = dotenv.env['PUBLIC_DATA_API_KEY'] ?? '';

    // 공공데이터포털은 기본으로 query parameter에 serviceKey를 요구함
    options.queryParameters.addAll({
      'serviceKey': apiKey,
    });

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 에러 발생 공통 로직 (로깅, 에러 변환 등)
    super.onError(err, handler);
  }
}
