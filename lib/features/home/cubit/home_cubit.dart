import 'package:appifylab/app_export.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final IHomeRepository repository;
  final ILocalService localService;

  HomeCubit({required this.repository, required this.localService,}) : super(HomeInitial());

  Future<void> getBothAppointmentAndEventList({required int day}) async {
    try{
      emit(HomeLoading());
      final token = await localService.getToken();

      final appointment = await repository.getAppointmentList(url: ApiUrls.appointmentList(days: day), token: token);
      final event = await repository.getEventList(url: ApiUrls.eventList(days: day), token: token);

      List<HomeEntities> items = [];

      appointment.fold((ifLeft){

      }, (ifRight){
        if(ifRight.isNotEmpty){
          for(AppointmentModel item in ifRight){
            items.add(HomeEntities(id: item.id, slug: item.zoomMeetingLink, name: item.status));
          }
        }
      });

      event.fold((ifLeft) {

      }, (ifRight){
        for(EventModel item in ifRight){
          items.add(HomeEntities(id: item.id, slug: item.slug, name: item.eventName));
        }
      });

      emit(HomeLoaded(items));
    }catch(e){
      emit(HomeError(e.toString()));
    }
  }
}
