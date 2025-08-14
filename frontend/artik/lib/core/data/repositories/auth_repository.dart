import 'package:artik/core/api/local/local_client.dart';
import 'package:artik/core/data/models/auth/registration_payload_dto.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../app/app.locator.dart';
import '../../../app/app.logger.dart';
import '../../api/remote/api_client.dart';
import '../../helpers/failures.dart';
import '../models/auth/login_payload_dto.dart';

class AuthRepository {
  final _logger = getLogger("AuthRepository");
  final _client = locator<ApiClient>().appService();
  final _localClient = locator<LocalClient>().localService();

  Future<Either<AppFailure, bool>> signIn(
    LoginPayloadDto loginPayloadDto,
  ) async {
    try {
      final result = await _client.login(loginPayloadDto);
      await _localClient.saveToken(result.accessToken);
      final authResponse = await _client.getUser();
      await _localClient.saveCurrentUser(authResponse.user);
      return right(true);
    } on DioException catch (e) {
      AppFailure failure = AppFailure();
      if (e.response?.statusCode == 401) {
        failure.message = "Identifiants incorrects.";
      }
      return left(failure);
    } catch (e) {
      if (e is TypeError) {
        _logger.e(e.stackTrace);
      }
      final failure = AppFailure();
      return left(failure);
    }
  }

  Future<Either<AppFailure, String>> register(
    RegistrationPayloadDto registrationPayloadDto,
  ) async {
    try {
      final result = await _client.register(registrationPayloadDto);

      return right(result.token);
    } on DioException catch (_) {
      AppFailure failure = AppFailure();

      return left(failure);
    } catch (e) {
      if (e is TypeError) {
        _logger.e(e.stackTrace);
      }
      final failure = AppFailure();
      return left(failure);
    }
  }

  Future<Either<AppFailure, String>> verifyOtp(
    String token,
    String code,
  ) async {
    try {
      final payload = {"otp": code};
      final result = await _client.verifyOtp(token, payload);

      return right(result.token);
    } on DioException catch (e) {
      AppFailure failure = AppFailure();
      if (e.response?.statusCode == 401) {
        failure.message = "Code incorrect.";
      }
      return left(failure);
    } catch (e) {
      if (e is TypeError) {
        _logger.e(e.stackTrace);
      }
      final failure = AppFailure();
      return left(failure);
    }
  }

  Future<Either<AppFailure, bool>> setPassword(
    String token,
    String password,
  ) async {
    try {
      final payload = {"password": password};
      await _client.setPassword(token, payload);
      return right(true);
    } on DioException catch (_) {
      AppFailure failure = AppFailure();
      return left(failure);
    } catch (e) {
      if (e is TypeError) {
        _logger.e(e.stackTrace);
      }
      final failure = AppFailure();
      return left(failure);
    }
  }

  Future<Either<String, bool>> logout() async {
    try {
      await _localClient.clearData();
      return right(true);
    } catch (e) {
      _logger.e(e);
      return left("Une erreur est survenue");
    }
  }
}
