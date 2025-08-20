import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_coding_albertus/config/themes/app_themes.dart';
import 'package:test_coding_albertus/core/constants/assets.dart';
import 'package:test_coding_albertus/core/shared_widgets/albertus_button.dart';
import 'package:test_coding_albertus/main/presentation/login/getx/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: GestureDetector(
          onTap: (){
            
          },
          child: Container(
            height: MediaQuery.of(context).size.height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                    mainLauncherIcon,
                  width: 100,
                ),

                Text(
                    'Image Gallery',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Text(
                    'Welcome back',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                ),

                Container(
                  margin: EdgeInsets.all(20),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        // USERNAME OR EMAIL

                        // LABEL
                        Padding(
                            padding: EdgeInsets.only(left: 14),
                          child: Text(
                            'Username or Email',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                              color: AppThemes.darkGrey
                            ),
                          ),
                        ),

                        // TEXT FORM FIELD
                        Container(
                          margin: EdgeInsets.only(left: 14, bottom: 44, right: 14),
                          height: 50,
                          child: TextFormField(
                            controller: controller.usernameEmailController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.person_outline_rounded,
                                color: AppThemes.darkGrey,
                              ),

                              border: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: AppThemes.darkGrey
                                ),
                                borderRadius: BorderRadius.all(Radius.circular(4))
                              ),

                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppThemes.darkGrey
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(4))
                                ),

                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppThemes.darkGrey
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(4))
                                ),

                              hintText: 'Enter your username or email',
                              hintStyle: TextStyle(
                                  color: AppThemes.darkGrey
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 0)
                            ),
                          ),
                        ),


                        // PASSWORD
                        Padding(
                          padding: EdgeInsets.only(left: 14),
                          child: Text(
                            'Username or Email',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: AppThemes.darkGrey
                            ),
                          ),
                        ),

                        // TEXT FORM FIELD
                        Container(
                          margin: EdgeInsets.only(left: 14, bottom: 44, right: 14),
                          height: 50,
                          child: TextFormField(
                            controller: controller.passwordController,
                            decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.person_outline_rounded,
                                  color: AppThemes.darkGrey,
                                ),

                                suffixIcon: InkWell(
                                  onTap: (){

                                  },
                                  child: Icon(
                                    Icons.remove_red_eye_outlined,
                                    color: AppThemes.darkGrey
                                  ),
                                ),

                                border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppThemes.darkGrey
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(4))
                                ),

                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppThemes.darkGrey
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(4))
                                ),

                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: AppThemes.darkGrey
                                    ),
                                    borderRadius: BorderRadius.all(Radius.circular(4))
                                ),

                                hintText: 'Enter your password',
                                hintStyle: TextStyle(
                                    color: AppThemes.darkGrey
                                ),
                                contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 0)

                            ),
                            obscureText: true,
                          ),
                        ),


                        // LOGIN BUTTON
                        Container(
                          margin: EdgeInsets.only(left: 14, right: 14, bottom: 30),
                          width: double.infinity,
                          child: AlbertusButton(
                              onPressed: () async {
                                await controller.loginUsernamePassword();
                              },
                            buttonText: 'Log In',
                            boldText: true,
                          ),
                        ),

                        // LOGIN AS GUEST
                        Container(
                          margin: EdgeInsets.only(left: 14, right: 14, bottom: 30),
                          width: double.infinity,
                          child: AlbertusButton(
                            onPressed: (){

                            },
                            buttonText: 'Continue as Guest',
                            boldText: false,
                            buttonColor: AppThemes.whiteFFFCFB,
                            buttonTextColor: AppThemes.black0F0E0E,
                          ),
                        ),

                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: (){

                            },
                            child: Text(
                              "Don't have an account? Sign Up"
                            ),
                          ),
                        ),

                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: (){

                            },
                            child: Text(
                                "Forgot Password"
                            ),
                          ),
                        )




                      ],
                    ),
                  )
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
