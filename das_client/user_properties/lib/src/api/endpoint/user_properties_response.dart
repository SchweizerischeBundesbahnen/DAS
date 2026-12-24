import 'dart:convert';

import 'package:http_x/component.dart';
import 'package:user_properties/src/api/dto/user_properties_response_dto.dart';

class const UserPropertiesResponse({
  required final Map<String, String> headers,
  required final UserPropertiesResponseDto body,
}) {
  factory fromHttpResponse(Response response) {
    final status = response.statusCode;
    final isSuccess = status >= 200 && status < 300;
    if (isSuccess) {
      final body = utf8.decode(response.bodyBytes);
      final json = jsonDecode(body) as Map<String, dynamic>;
      final userProperties = UserPropertiesResponseDto.fromJson(json);
      return UserPropertiesResponse(
        headers: response.headers,
        body: userProperties,
      );
    }
    // Failure
    throw HttpException.fromResponse(response);
  }
}
