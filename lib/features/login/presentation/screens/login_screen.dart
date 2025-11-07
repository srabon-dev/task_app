import 'package:appifylab/app_export.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(
        repository: LoginRepository(sl<IApiClient>()),
        localService: sl<ILocalService>(),
      ),
      child: _View(),
    );
  }
}

class _View extends StatefulWidget {
  const _View();

  @override
  State<_View> createState() => _ViewState();
}

class _ViewState extends State<_View> {
  final email = TextEditingController();
  final password = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Screen"),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 18,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(
                      hintText: "Please enter email",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: Colors.black.withValues(alpha: 0.4)
                        )
                    ),
                  ),
                  validator: TextFieldValidator.email(),
                ),
                TextFormField(
                  controller: password,
                  decoration: InputDecoration(
                      hintText: "Please enter password",
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black.withValues(alpha: 0.4)
                      )
                    ),
                  ),
                  validator: TextFieldValidator.password(),
                ),
                SizedBox(
                  height: 48,
                  width: context.screenWidth,
                  child: ElevatedButton(
                    onPressed: () {
                      if(_formKey.currentState!.validate()){
                        context.read<LoginCubit>().login(email: email.text.trim(), password: password.text);
                      }
                    },
                    child: BlocConsumer<LoginCubit, LoginState>(
                      listener: (context, state) {
                        if(state is LoginError && state.message.isNotEmpty){
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
                        }
                        if(state is LoginCompleted && state.entities.token.isNotEmpty){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> HomeScreen()));
                        }
                      },
                      builder: (context, state) {
                        if(state is LoginLoading){
                          return CircularProgressIndicator();
                        }
                        return Text("Login");
                      },
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
