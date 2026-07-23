import 'package:database_topic/Home_Page.dart';
import 'package:database_topic/data/local/DB_helper.dart';
import 'package:database_topic/db_provider.dart';
import 'package:database_topic/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => DbProvider(dbHepler: DbHelper.getInstance),),
    ChangeNotifierProvider(create: (_) {ThemeProvider provider = ThemeProvider();
      provider.loadTheme();
        return provider;
      },
    ),
  ],
  child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

   DbHelper db = DbHelper.getInstance;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      themeMode: context.watch<ThemeProvider>().getThemeValue()
          ? ThemeMode.dark : ThemeMode.light,
      darkTheme: ThemeData.dark(),
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}


