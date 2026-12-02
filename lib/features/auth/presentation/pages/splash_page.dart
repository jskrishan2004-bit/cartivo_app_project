import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../../../../app/routes/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  bool hasNetworkError = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      initializeAuthentication();
    });
  }

  Future<void> initializeAuthentication() async {
    final controller = Get.find<AuthController>();

    final hasTokens = await controller.tokenStorage.hasTokens;

    if (!hasTokens) {
      Get.offAllNamed(AppRoutes.login);
      return;
    }

    final authenticated =
        await controller.checkAuthentication();

    if (authenticated) {
      // checkAuthentication already redirects by role.
      return;
    }

    if (!mounted) return;

    // A network error must not automatically delete
    // potentially valid credentials.
    setState(() {
      hasNetworkError = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: hasNetworkError
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Unable to verify your session.',
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        hasNetworkError = false;
                      });

                      initializeAuthentication();
                    },
                    child: const Text('Retry'),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.find<AuthController>().logout();
                    },
                    child: const Text('Sign in again'),
                  ),
                ],
              )
            : const CircularProgressIndicator(),
      ),
    );
  }
}
