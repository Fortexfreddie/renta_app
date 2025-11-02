import 'package:flutter/material.dart';
import 'package:renta_app/widgets/custom_button.dart';
import 'package:renta_app/widgets/custom_textfield.dart';
import 'package:renta_app/widgets/terms_and_conditions_sheet.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus(); 
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 32, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image(
                      image: const AssetImage("assets/image_1.1.png"),
                      height: 300,
                      width: 300,
                    ),
                  ),

                  const Text(
                    "Create Account",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    "Join us to book your dream staycation",
                    style: TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  CustomTextField(
                    controller: _nameController,
                    label: "Name",
                    hintText: "Enter your full name",
                    prefixIcon: Icons.person_outline,
                    keyboardType: TextInputType.name,
                  ),

                  const SizedBox(height: 16),

                  CustomTextField(
                    controller: _emailController,
                    label: "Email",
                    hintText: "Enter your email",
                    prefixIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 16),

                  CustomTextField(
                    controller: _passwordController,
                    label: "Password",
                    hintText: "Create a password",
                    prefixIcon: Icons.lock_outline,
                    isPassword: true,
                  ),

                  const SizedBox(height: 24),

                  CustomButton(
                    text: "Sign Up",
                    onPressed: () {
                      // Handle signup logic here
                    },
                  ),

                  const SizedBox(height: 16),

                  // Center(
                  //   child: TextButton(
                  //     onPressed: () {
                  //       Navigator.pop(context);
                  //     },
                  //     child: const Text(
                  //       "Already have an account? Login",
                  //       style: TextStyle(color: Colors.blue),
                  //     ),
                  //   ),
                  // ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Already have an account? "),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          "Login",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("By signing up, you agree to our "),
                      GestureDetector(
                        onTap: () {
                          _showTermsAndConditions(context);
                        },
                        child: const Text(
                          "Terms & Conditions",
                          style: TextStyle(
                            // color: Colors.blue,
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
        ),
      ),
    );
  }


  void _showTermsAndConditions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return const TermsAndConditionsSheet();
      },
    );
  }
}