import 'package:artik/core/data/models/core/category.dart';
import 'package:artik/core/data/models/core/paginated_data.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../data/models/auth/login_payload_dto.dart';
import '../../../data/models/auth/auth_response_dto.dart';
import '../../../data/models/auth/login_response_dto.dart';
import '../../../data/models/auth/registration_payload_dto.dart';
import '../../../data/models/auth/registration_response_dto.dart';
import '../../../data/models/core/service.dart';
import '../../../data/models/core/service_response.dart';

part 'api_service.g.dart';

const String baseUrl = 'https://artik.easyiteam.bj/';

@RestApi(baseUrl: baseUrl)
abstract class ApiService {
  factory ApiService(
    Dio dio, {
    String baseUrl,
    ParseErrorLogger errorLogger,
  }) = _ApiService;

  @POST("/auth/login")
  Future<LoginResponseDto> login(@Body() LoginPayloadDto loginPayloadDto);

  @GET("/sessions/me")
  Future<AuthResponseDto> getUser();

  @POST("/auth/register")
  Future<RegistrationResponseDto> register(
    @Body() RegistrationPayloadDto registrationPayloadDto,
  );

  @POST("/auth/verify-otp/{token}")
  Future<RegistrationResponseDto> verifyOtp(
    @Path("token") String token,
    @Body() Map<String, dynamic> body,
  );

  @POST("/auth/set-password/{token}")
  Future setPassword(
    @Path("token") String token,
    @Body() Map<String, dynamic> body,
  );

  @GET("/categories")
  Future<PaginatedData<Category>> getCategories();
  @POST("/services")
  Future<ServiceResponse> createService(@Body() Service service);

  @GET("/services/artisan")
  Future<PaginatedData<ServiceResponse>> getArtisanServices();

  @DELETE("/services/{id}")
  Future<void> deleteService(@Path("id") String id);
}
