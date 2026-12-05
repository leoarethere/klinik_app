import 'package:flutter/material.dart';
import 'helpers/user_info.dart';
import 'theme/app_theme.dart';
import 'ui/beranda.dart';
import 'ui/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var token = await UserInfo().getToken();
  runApp(MyApp(token: token));
}

class MyApp extends StatelessWidget {
  final String? token;

  const MyApp({super.key, this.token});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Klinik APP",
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: token == null ? const Login() : const Beranda(),
    );
  }
}

