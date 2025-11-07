import 'package:appifylab/app_export.dart';
import 'package:dartz/dartz.dart';

class HomeRepository extends IHomeRepository {
  final IApiClient client;

  HomeRepository(this.client);

  @override
  Future<Either<Failure, List<AppointmentModel>>> getAppointmentList({
    String? token,
    required String url,
  }) async {
    final response = await client.get(url: url, token: token);

    return response.fold(
      (ifLeft) {
        return Left(ifLeft);
      },
      (ifRight) {
        final appointmentList = appointmentModelFromJson(ifRight.data);
        return Right(appointmentList);
      },
    );
  }

  @override
  Future<Either<Failure, List<EventModel>>> getEventList({
    String? token,
    required String url,
  }) async {
    final response = await client.get(url: url, token: token);

    return response.fold(
      (ifLeft) {
        return Left(ifLeft);
      },
      (ifRight) {
        final eventList = eventModelFromJson(ifRight.data);
        return Right(eventList);
      },
    );
  }
}
