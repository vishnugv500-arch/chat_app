import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jichat/services/auth/auth_gate.dart';
import 'package:jichat/services/auth/auth_service.dart';
import 'package:jichat/components/buttonF.dart';
import 'package:jichat/components/textField.dart';

class RegisterPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController confpassController = TextEditingController();

  final void Function()? onTap;
  final authService = AuthService();
  RegisterPage({super.key, required this.onTap});

  Future<void> register(BuildContext context) async {
    try {
      if (passController.text == confpassController.text) {
        final email = emailController.text.trim();
        final pass = passController.text.trim();
        final name = nameController.text.trim();

        if (email.isEmpty || !email.contains("@") || !email.contains(".")) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Please enter a valid email address")),
          );
          return;
        }

        await authService.createWithEmailPassword(name, email, pass);

        Get.offAll(AuthGate());
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Passwords do not match")));
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          reverse: true,
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // SizedBox(
              //   height: MediaQuery.of(context).size.height*0.15,
              //   child: Icon(
              //     Icons.message,
              //     size: 60,
              //     color: Theme.of(context).colorScheme.primary,
              //   ),
              // ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.1),
              Text(
                "create an account for you",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 30),
              MytextField(
                teXt: "Name",
                obse: false,
                contRoller: nameController,
              ),
              SizedBox(height: 10),
              MytextField(
                teXt: "E-mail",
                obse: false,
                contRoller: emailController,
              ),
              SizedBox(height: 10),
              MytextField(
                teXt: "Password",
                obse: true,
                contRoller: passController,
              ),
              SizedBox(height: 10),
              MytextField(
                teXt: "Confirm Password",
                obse: true,
                contRoller: confpassController,
              ),
              SizedBox(height: 50),
              Mybutton(button: 'Register', onTap: () => register(context)),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not a member? ",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  GestureDetector(
                    onTap: onTap,
                    child: Text(
                      "Login now",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
