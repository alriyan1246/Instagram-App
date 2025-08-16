import 'package:flutter/material.dart';
import 'package:instagram/Screens/SignUp/signupscreen.dart';
import 'package:instagram/Widgets/uihelper.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          // Added padding for better alignment
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              UiHelper.CustomImage(imgurl: "img_1.png"),
              SizedBox(
                height: 20,
              ),
              UiHelper.CustomTextField(
                controller: emailController,
                text: "Email",
                tohide: false,
                textinputtype: TextInputType.emailAddress
              ),
              SizedBox(
                height: 15,
              ),
              UiHelper.CustomTextField(
                controller: passwordController,
                text: "Password",
                tohide: true,
                textinputtype: TextInputType.text
              ),
              SizedBox(
                height: 5,
              ), // A small space between the password field and the button

              // The modified section for the "Forgot password?" button
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  UiHelper.CustomTextButton(
                    text: "Forgot password?",
                    callback: () {},
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              UiHelper.CustomButton(callback: () {}, buttonname: "Log In"),
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UiHelper.CustomImage(imgurl: "Icon.png"),
                  UiHelper.CustomTextButton(
                    text: "Log in with Facebook",
                    callback: () {},
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "OR",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(fontSize: 15, color: Colors.grey)
                  ),
                  UiHelper.CustomTextButton(text: "Sign Up", callback: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
                  })
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
