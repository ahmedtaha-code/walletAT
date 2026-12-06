import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wallet/homepage.dart';
import 'package:wallet/provider_file/darkmode.dart';

class Biometric extends StatefulWidget {
  const Biometric({super.key});

  @override
  State<Biometric> createState() => _BiometricState();
}

class _BiometricState extends State<Biometric> {
  Future<void> biometric(BuildContext context) async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final prov = context.read<ProviderFile>();
      bool ch = await prov.biometricBool(context);
      if (ch == true && context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    biometric(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          height: 250,
          width: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "FingerPrint Authentication",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              Consumer<ProviderFile>(
                builder: (context, value, child) {
                  return IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF757575),
                    ),
                    splashColor: const Color(0xffF44336),
                    highlightColor: const Color(0xffF44336),
                    splashRadius: 9,
                    onPressed: () async {
                      bool check = await value.biometricBool(context);
                      if (check == true && context.mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.fingerprint, size: 80),
                  );
                },
              ),
              const SizedBox(height: 20),
              const Text(
                "Tap the button to verify your identity and continue",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
