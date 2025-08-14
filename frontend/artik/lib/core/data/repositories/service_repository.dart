import 'package:artik/app/app.locator.dart';
import 'package:artik/app/app.logger.dart';
import 'package:artik/core/api/remote/api_client.dart';
import 'package:artik/core/data/models/core/service.dart';
import 'package:artik/core/data/models/core/service_response.dart';
import 'package:artik/core/helpers/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class ServiceRepository {
  final _logger = getLogger("ServiceRepository");
  final _client = locator<ApiClient>().appService();

  Future<Either<AppFailure, ServiceResponse>> createService(
      Service service) async {
    try {
      final result = await _client.createService(service);
      return right(result);
    } on DioException catch (e) {
      final failure = AppFailure();
      _logger.e(e.message, e);
      return left(failure);
    } catch (e) {
      if (e is TypeError) _logger.e(e.stackTrace);
      return left(AppFailure());
    }
  }

  Future<Either<AppFailure, List<ServiceResponse>>> getArtisanServices() async {
    try {
      final result = await _client.getArtisanServices();
      return right(result.values);
    } on DioException catch (e) {
      final failure = AppFailure();
      _logger.e(e.message, e);
      return left(failure);
    } catch (e) {
      if (e is TypeError) _logger.e(e.stackTrace);
      return left(AppFailure());
    }
  }

  Future<Either<AppFailure, bool>> deleteService(String id) async {
    try {
      await _client.deleteService(id);
      return right(true);
    } on DioException catch (e) {
      final failure = AppFailure();
      _logger.e(e.message, e);
      return left(failure);
    } catch (e) {
      if (e is TypeError) _logger.e(e.stackTrace);
      return left(AppFailure());
    }
  }
}
