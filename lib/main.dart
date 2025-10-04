import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:second_project/Controller/acebus_controller.dart';
import 'package:second_project/Controller/categery_controller.dart';
import 'package:second_project/Controller/discover_controller.dart';
import 'package:second_project/Controller/notification_controller.dart';
import 'package:second_project/Shared/Shared_screen/display_screen.dart';
import 'package:second_project/Shared/Shared_screen/langouge_screen.dart';
import 'package:second_project/Shared/Shared_screen/notification_screen.dart';
import 'package:second_project/Shared/Shared_screen/previouslogin_screen.dart';
import 'package:second_project/Shared/Shared_screen/privacy_screen.dart';
import 'package:second_project/Shared/Shared_screen/qrcode_screen.dart';
import 'package:second_project/Shared/Shared_screen/report_screen.dart';
import 'package:second_project/Shared/Shared_screen/security_screen.dart';
import 'package:second_project/Shared/Shared_screen/settings_screen.dart';
import 'package:second_project/Shared/Shared_screen/support_screen.dart';
import 'package:second_project/Shared/Shared_themes/shared_color.dart';
import 'package:second_project/Shared/Shared_themes/theme_mode.dart';
import 'package:second_project/User/User_view/about_screen.dart';
import 'package:second_project/User/User_view/account_screen.dart';
import 'package:second_project/Controller/buy_controller.dart';
import 'package:second_project/Controller/company_controller.dart';
import 'package:second_project/User/User_view/chat_screen.dart';
import 'package:second_project/firebase_options.dart';
import 'package:second_project/Controller/map_controller.dart';
import 'package:second_project/Shared/Shared_screen/Introductory_screen.dart';
import 'package:second_project/Controller/payment_controller.dart';
import 'package:second_project/Shared/Shared_screen/Payment_screen.dart';
import 'package:second_project/Controller/navigation_controller.dart';
import 'package:second_project/Shared/Shared_screen/navigation_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Shared/Shared_themes/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AwesomeNotifications().initialize(
      'resource://drawable/ic_stat_acebus',
      [
        NotificationChannel(
            channelShowBadge: true,
            channelKey: 'basic_channel',
            channelName: 'Updates about Your account',
            channelDescription: 'notification channel forbasic tests')
      ],
      debug: false);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MyApp(), // Wrap your app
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
    exsistinfo();
    check();
    currentTheme.addListener(() {
      print('Changes');
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => Navigationcontroller()),
        BlocProvider(create: (context) => ticketscontroller()),
        BlocProvider(create: (context) => Tripcontroller()),
        BlocProvider(create: (context) => Mapcontroller()),
        BlocProvider(create: (context) => categerycontroller()),
        BlocProvider(create: (context) => paymentcontroller()),
        BlocProvider(create: (context) => buycontroller()),
        BlocProvider(create: (context) => notificationcontroller()),
        BlocProvider(create: (context) => companycontroller())
      ],
      child: MaterialApp(
        // ignore: deprecated_member_use
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: Sharedcolors.light(context),
        darkTheme: Sharedcolors.dark(context),
        themeMode: currentTheme.currentTheme(),
        home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Navigationbar_screen();
            } else if (exsistuser == false) {
              return Introductory_screen();
            } else {
              return previouslogin_screen();
            }
          },
        ),
        debugShowCheckedModeBanner: false,
        routes: {
          'account': (context) => Account_screen(),
          'about': (context) => About_screen(),
          'Payment': (context) => Payment_screen(),
          'support': (context) => Support_screen(),
          'settings': (context) => Settings_screen(),
          'Privacy': (context) => Privacy_screen(),
          'Security': (context) => Security_screen(),
          'Notification': (context) => Notification_scrren(),
          'Language': (context) => Language_screen(),
          'Display': (context) => Display_screen(),
          'qrcode': (context) => Qrcode_screen(),
          'Report': (context) => Report_screen(),
          'chatBot': (context) => Chat_screen()
        },
      ),
    );
  }

  check() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    try {
      String theme = sharedPreferences.getString('currentTheme')!;
      // ignore: unnecessary_null_comparison
      if (theme == 'dark') {
        myTheme.isDark = 'dark';
      } else if (theme == 'light') {
        myTheme.isDark = 'light';
      } else {
        myTheme.isDark = 'system';
      }
    } catch (e) {
      myTheme.isDark = 'light';
    }
    setState(() {});
  }

  exsistinfo() async {
    SharedPreferences shared = await SharedPreferences.getInstance();
    try {
      List<String> info = shared.getStringList('logininfo')!;
      // ignore: unnecessary_null_comparison
      if (info != null) {
        exsistuser = true;
      } else {
        exsistuser = false;
      }
    } catch (e) {
      exsistuser = false;
    }
    setState(() {});
  }
}
