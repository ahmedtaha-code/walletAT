import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:wallet/add_all/show_json.dart';
import 'package:wallet/finger_print/biometric.dart';
import 'package:wallet/homepage.dart';
import 'package:wallet/provider_file/darkmode.dart';
import 'package:wallet/welcome/welcome_start.dart';

void main() async {
  //----------- (Rotate)
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  //-------------
  runApp(
    ChangeNotifierProvider(
      create: (context) => ProviderFile(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    settingData();
  }

  bool loading = true;
  Map? setting;
  Future<void> settingData() async {
    setting = await getSetting();
    if (setting != null || setting!.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        final provider = context.read<ProviderFile>();
        if (setting != null) {
          if (setting!.containsKey("DarkMode") &&
              setting!["DarkMode"] != null) {
            provider.darkLightMode(setting!["DarkMode"]);
          }
          if (setting!.containsKey("BlurAmount") &&
              setting!["BlurAmount"] != null) {
            provider.blurHide(setting!["BlurAmount"]);
          }
          if (setting!.containsKey("Location") &&
              setting!["Location"] != null) {
            provider.location(setting!["Location"]);
          }
        }
      });
      loading = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: ThemeMode.system,
      theme: Provider.of<ProviderFile>(context).reciveTheme,

      debugShowCheckedModeBanner: false, //========
      home: loading
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : setting!.isEmpty
          ? const WelcomeStart()
          : setting != null || setting!.isNotEmpty
          ? (setting!["Biometric"] == true
                ? const Biometric()
                : const HomePage())
          : const HomePage(), //FirsTime
    );
  }
}
