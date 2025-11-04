import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:social_media/components/custom_button.dart';
import 'package:social_media/components/custom_container.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'lib/assets/images/instagram.png',
                height: screenHeight * 0.2,
                width: screenWidth * 1,
              ),
              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Enter your username',
                ),
              ),

              SizedBox(height: 10),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),

                  labelText: 'Enter your password',
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (value) {}),
                      Text('Remember me'),
                    ],
                  ),
                  Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.pinkAccent),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomButton(
                text: 'login',
                corner: 5,
                onTap: () {
                  context.go('/home');
                },
                buttonColor: Colors.pinkAccent,
                textColor: Colors.white,
              ),
              SizedBox(height: 10),
              CustomContainer(
                imagePath: 'lib/assets/images/fb.png',
                text: 'Login with Facebook',
              ),
              SizedBox(height: 10),
              Text('OR', style: TextStyle(color: Colors.grey)),
              SizedBox(height: 10),
              Text.rich(
                TextSpan(
                  text: 'Don\'t have an account? ',
                  style: TextStyle(color: Colors.black, fontSize: 15),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Sign Up',
                      // This is the style for the "Sign Up" part
                      style: TextStyle(
                        color: Colors.pinkAccent,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
