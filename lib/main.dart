import 'package:faxi/core/theme/app_theme.dart';
import 'package:faxi/core/theme/theme_controler.dart';
import 'package:faxi/features/auth/pages/login.dart';
import 'package:faxi/home.dart';
import 'package:material_ui/material_ui.dart';
import 'package:splashscreen/splashscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var themeControler = await ThemeControler.create();
  runApp(MyApp(themeControler: themeControler));
}

class MyApp extends StatelessWidget {
  final ThemeControler themeControler;
  const MyApp({super.key, required this.themeControler});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
debugShowCheckedModeBanner: false,
      themeMode: themeControler.themeMode,
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: SplashScreen.timer(
        logo: Image.asset("assets/images/logo.png"),
        title: Text("تاکسی یار"),
        foregroundColor: Color(0XFFFFFFFF),
        backgroundImage: DecorationImage(
          image: AssetImage("assets/images/backsplash.jpg"),
          fit: BoxFit.fill,
        ),
        duration: Duration(seconds: 8),
        destination: SplashDestination.page(
          Login(),
        ),
      ),
    );
  }
}
