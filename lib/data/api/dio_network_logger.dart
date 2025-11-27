import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class DioNetworkLogger extends Interceptor {
  final _log = Logger();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final message = err.message;
    final uri = err.requestOptions.uri.toString();
    final data = err.response?.data?.toString();
    _log.e('$message on $uri: $data');

    super.onError(err, handler);
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final uri = options.uri.toString();
    final headers = options.headers.entries
        .map((e) => '${e.key}: ${e.value}')
        .join('\n');
    final data = options.data.toString();
    _log.i('<- $uri\n$headers\n$data');

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    final code = response.statusCode;
    final uri = response.requestOptions.uri.toString();
    final headers = response.headers.map.entries
        .map((e) => "${e.key}: ${e.value.join(" ")}")
        .join('\n');
    final data = response.data.toString().replaceAll('\n', '');
    _log.i('-> [$code] $uri\n$headers\n$data');

    super.onResponse(response, handler);
  }
}
