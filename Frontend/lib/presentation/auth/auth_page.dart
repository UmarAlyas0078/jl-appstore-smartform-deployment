import 'package:smart_form_deployment/presentation/auth/auth_controller.dart';
import 'package:flutter/material.dart';

import '../../app/services/app_get_view_stateful.dart';
import '../../di/client_module.dart';

class AuthPage extends GetStatefulWidget<AuthController> {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> with ClientModule {
  AuthController get controller => widget.controller;

  @override
  Widget build(BuildContext context) {
    controller.handleRedirect();
    return Scaffold(
      body: Container(
        color: Colors.white,
        width: double.infinity,
        height: double.infinity,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
