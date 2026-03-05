import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/routing/routes.dart';
import 'package:ecommerce_app/features/home/views/home_screen.dart';
import 'package:ecommerce_app/features/login/cubit/login_cubit.dart';
import 'package:ecommerce_app/features/login/cubit/login_states.dart';
import 'package:ecommerce_app/features/login/widgets/custom_button.dart';
import 'package:ecommerce_app/features/login/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatelessWidget {
  final SharedPreferences prefs;
  LoginScreen({super.key, required this.prefs});
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    int passwordLength = passwordController.text.length;
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: BlocProvider(
        create: (context){
          return LoginCubit(Dio(), prefs);
        },
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state){
            if(state is LoginSuccessState){
              print('success');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Login Successful!'),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pushReplacementNamed(context, Routes.homeScreen);
            }
            if(state is ErrorLoginState){
              print(state.message.toString());
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state){
            return Scaffold(
                body: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Form(
                    key: loginFormKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 100,
                          width: 100,
                          child: Image.asset('assets/images/store.png'),
                        ),
                        SizedBox(height: 15,),
                        Text('Login',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),),
                        SizedBox(height: 20,),
                        CustomTextformfield(
                          controller: usernameController, hintText: 'User name',
                          validator: (value){
                            if(value == null || value.isEmpty){
                              return 'Please enter your username';
                            } else{
                              return null;
                            }
                          },
                        ),
                        SizedBox(height: 20,),
                        CustomTextformfield(
                          controller: passwordController, hintText: 'Password',
                          obscureText: true,
                          validator: (value){
                            if(value == null || value.isEmpty){
                              if(passwordLength <= 6){
                                return 'Password must be longer than 6 characters';
                              }
                              return 'Password cannot be empty';
                            } else{
                              return null;
                            }
                          },
                        ),
                        SizedBox(height: 5,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text('Forget your password?',
                              style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16
                              ),),
                          ],
                        ),
                        SizedBox(height: 20,),
                        state is LoginLoadingState ?
                            Center(child: CircularProgressIndicator())
                            : CustomButton(
                            onPressed: (){
                              if(loginFormKey.currentState!.validate()){
                                context.read<LoginCubit>().login(
                                    username: usernameController.text,
                                    password: passwordController.text,
                                );
                              }
                            },
                            text: 'Login'),
                        SizedBox(height: 20,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Don't have an account?"),
                            SizedBox(width: 5,),
                            Text('SignUp',
                              style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16
                              ),)
                          ],
                        )
                      ],
                    ),
                  ),
                )
            );
          },

        ),
      ),
    );
  }
}
