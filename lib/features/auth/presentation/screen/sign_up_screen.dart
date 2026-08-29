import 'package:ecommerce/app/extensions/utility_extension.dart';
import 'package:ecommerce/app/validators.dart';
import 'package:ecommerce/features/auth/presentation/screen/verify_otp_screen.dart';
import 'package:ecommerce/features/auth/presentation/widgets/app_logo.dart';
import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailEditingController =
  TextEditingController();

  final TextEditingController _firstNameEditingController =
  TextEditingController();

  final TextEditingController _lastNameEditingController =
  TextEditingController();

  final TextEditingController _mobileNumberEditingController =
  TextEditingController();

  final TextEditingController _locationEditingController =
  TextEditingController();

  final TextEditingController _passwordEditingController =
  TextEditingController();

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              autovalidateMode:
              AutovalidateMode.onUserInteraction,
              child: Column(
                spacing: 8,
                children: [
                  const SizedBox(height: 16),

                  const AppLogo(
                    width: 100,
                    height: 100,
                  ),

                  const SizedBox(height: 16),

                  Text(
                    'Sign Up',
                    style: context.textTheme.titleLarge,
                  ),

                  Text(
                    'Create an account with details',
                    style: context.textTheme.labelLarge,
                  ),

                  const SizedBox(height: 24),

                  TextFormField(
                    controller: _emailEditingController,
                    textInputAction: TextInputAction.next,
                    keyboardType:
                    TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'Email',
                    ),
                    validator: Validators.validateEmail,
                  ),

                  TextFormField(
                    controller:
                    _firstNameEditingController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      hintText: 'First name',
                    ),
                    validator: (input) =>
                        Validators.validateText(
                          input,
                          massage: 'Enter your first name',
                        ),
                  ),

                  TextFormField(
                    controller:
                    _lastNameEditingController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    decoration: const InputDecoration(
                      hintText: 'Last name',
                    ),
                    validator: (input) =>
                        Validators.validateText(
                          input,
                          massage: 'Enter your last name',
                        ),
                  ),

                  TextFormField(
                    controller:
                    _mobileNumberEditingController,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      hintText: 'Mobile number',
                    ),
                    validator:
                    Validators.validatePhoneNumber,
                  ),

                  TextFormField(
                    controller:
                    _locationEditingController,
                    textInputAction: TextInputAction.next,
                    keyboardType:
                    TextInputType.streetAddress,
                    decoration: const InputDecoration(
                      hintText: 'Location',
                    ),
                    validator: (input) =>
                        Validators.validateText(
                          input,
                          massage: 'Enter your location',
                        ),
                  ),

                  TextFormField(
                    controller:
                    _passwordEditingController,
                    textInputAction: TextInputAction.done,
                    obscureText: true,
                    obscuringCharacter: '*',
                    decoration: const InputDecoration(
                      hintText: 'Password',
                    ),
                    validator:
                    Validators.validatePassword,
                  ),

                  const SizedBox(height: 16),

                  FilledButton(
                    onPressed: _onTapSignUpButton,
                    child: const Text('Sign Up'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onTapSignUpButton() {
    // 1. Validate all fields
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Get email
    final String email =
    _emailEditingController.text.trim();

    // 3. Go to OTP screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VerifyOtpScreen(
          email: email,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailEditingController.dispose();
    _firstNameEditingController.dispose();
    _lastNameEditingController.dispose();
    _mobileNumberEditingController.dispose();
    _locationEditingController.dispose();
    _passwordEditingController.dispose();

    super.dispose();
  }
}