import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_view.dart' as my_views;
import 'signup_view.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  bool showLogin = true;

  // Controller untuk login
  final loginUsernameController = TextEditingController();
  final loginPasswordController = TextEditingController();

  // Controller untuk signup
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void _goToSignup() => setState(() => showLogin = false);
  void _goToLogin() => setState(() => showLogin = true);

  void _login() {
    // Dummy username & password
    const dummyUsername = 'admin';
    const dummyPassword = '123456';

    if (loginUsernameController.text == dummyUsername &&
        loginPasswordController.text == dummyPassword) {
      // Berhasil login, masuk ke home
      Get.offAllNamed('/home');
    } else {
      // Tampilkan error
      Get.snackbar('Login Gagal', 'Username atau password salah',
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF007BC1), Color(0xFF6EC6FF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: showLogin
            ? my_views.LoginView(
                key: const ValueKey('login'),
                usernameController: loginUsernameController,
                passwordController: loginPasswordController,
                onSignUpTap: _goToSignup,
                onLoginSuccess: _login,
              )
            : SignupView(
                key: const ValueKey('signup'),
                onLoginTap: _goToLogin,
                usernameController: usernameController,
                emailController: emailController,
                passwordController: passwordController,
                onSignupTap: () {
                  // aksi signup sukses
                  _goToLogin();
                },
              ),
      ),
    );
  }
}