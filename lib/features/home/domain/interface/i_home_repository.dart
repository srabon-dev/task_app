import "package:appifylab/app_export.dart";
import "package:dartz/dartz.dart";

abstract class IHomeRepository {
  Future<Either<Failure, List<EventModel>>> getEventList({String? token, required String url});
  Future<Either<Failure, List<AppointmentModel>>> getAppointmentList({String? token, required String url});
}