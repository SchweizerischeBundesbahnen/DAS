import 'package:http_x/component.dart';
import 'package:user_properties/src/api/endpoint/user_properties_response.dart';

class const UserPropertyRequest({
  required final Client httpClient,
  required final String baseUrl,
  required final String key,
  final Map<String, String>? headers,
}) {
  Future<UserPropertiesResponse> call() async {
    final url = Uri.https(baseUrl, 'driver/v1/user-properties/$key');
    final response = await httpClient.get(url, headers: headers);
    return UserPropertiesResponse.fromHttpResponse(response);
  }
}
