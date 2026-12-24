import 'package:http_x/component.dart';
import 'package:user_properties/src/api/endpoint/user_properties_response.dart';

class const UserPropertiesRequest({
  required final Client httpClient,
  required final String baseUrl,
  final Map<String, String>? headers,
}) {
  static const appVersionHeader = 'X-App-Version';

  Future<UserPropertiesResponse> call() async {
    final url = Uri.https(baseUrl, 'driver/v1/user-properties');
    final response = await httpClient.get(url, headers: headers);
    return UserPropertiesResponse.fromHttpResponse(response);
  }
}
