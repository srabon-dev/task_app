import 'package:appifylab/app_export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    context.read<HomeCubit>().getBothAppointmentAndEventList(day: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 18),
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<HomeCubit>().getBothAppointmentAndEventList(day: 0);
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  height: 50,
                  width: context.screenWidth,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black)
                  ),
                ),
              ),
              BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  print(state.toString());
                  if (state is HomeLoading) {
                    return SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  } else if (state is HomeError) {
                    return SliverFillRemaining(
                      child: Center(child: Text("No Data Found")),
                    );
                  } else if (state is HomeLoaded) {
                    if (state.entities.isEmpty) {
                      return SliverFillRemaining(
                        child: Center(child: Text("Items List empty")),
                      );
                    }
                    return SliverList(
                      delegate: SliverChildBuilderDelegate((_, index) {
                        return Container(
                          height: 30,
                          width: context.screenWidth,
                        );
                      }, childCount: state.entities.length),
                    );
                  }
                  return SliverFillRemaining();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
