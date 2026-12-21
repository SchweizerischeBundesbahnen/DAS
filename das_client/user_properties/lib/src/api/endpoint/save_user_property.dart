import 'dart:convert';
import 'dart:io';

import 'package:http_x/component.dart';
import 'package:user_properties/src/api/dto/user_property_value_dto.dart';
import 'package:user_properties/src/api/endpoint/user_properties_response.dart';

class const SaveUserPropertyRequest({
  required final Client httpClient,
  required final String baseUrl,
  required final String key,
  required final UserPropertyValueDto value,
  final Map<String, String>? headers,
}) {
  Future<UserPropertiesResponse> call() async {
    final url = Uri.https(baseUrl, 'driver/v1/user-properties/$key');
    final response = await httpClient.put(
      url,
      headers: {
        ...?headers,
        HttpHeaders.contentTypeHeader: 'application/json',
      },
      body: jsonEncode(value),
    );
    return UserPropertiesResponse.fromHttpResponse(response);
  }
}
