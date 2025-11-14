import 'package:shared_preferences/shared_preferences.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:a/globals/booking_provider.dart';
import 'package:a/globals/service_provider.dart';
import 'package:a/globals/auth_provider.dart';
import 'package:a/globals/app_state.dart';
import 'package:a/pages/home_page.dart';

@NowaGenerated()
late final SharedPreferences sharedPrefs;

@NowaGenerated()
main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPrefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

@NowaGenerated({'visibleInNowa': false})
class MyApp extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<BookingProvider>(
      create: (context) => BookingProvider(),
      child: ChangeNotifierProvider<ServiceProvider>(
        create: (context) => ServiceProvider(),
        child: ChangeNotifierProvider<AuthProvider>(
          create: (context) => AuthProvider(),
          child: ChangeNotifierProvider<AppState>(
            create: (context) => AppState(),
            builder: (context, child) => MaterialApp(
              theme: AppState.of(context).theme,
              initialRoute: 'HomePage',
              routes: {'HomePage': (context) => const HomePage()},
            ),
          ),
        ),
      ),
    );
  }
}
