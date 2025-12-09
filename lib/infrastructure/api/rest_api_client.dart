import 'package:get/get.dart';

// import '../environment/env.dart';
import 'rest_api_interceptor.dart';

class RestApiClient extends GetConnect {
  final GetHttpClient client = GetHttpClient();

  RestApiClient({
    RestApiInterceptor? restApiInterceptor,
  }) {
    client.baseUrl = "https://yove.nathan-descombes.fr/api";
    // client.baseUrl = "http://10.0.2.2:8000/api";
    // client.baseUrl = "http://127.0.0.1:8000/api";
    client.timeout = Duration(seconds: 15);
    client.addRequestModifier<Object?>(
        (request) => restApiInterceptor!.requestModifier(request));
    client.addResponseModifier((request, response) =>
        restApiInterceptor?.responseModifier(request, response));
  }
}
