import 'package:database_topic/theme_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingPage  extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: Consumer<ThemeProvider>(builder: (ctx,provider,__){
        return SwitchListTile.adaptive(
          title: Text('Dark Mode'),
            subtitle: Text('Change Theme Mode here'),
            value: provider.getThemeValue(),
            onChanged: (value) async{
               await provider.updateTheme(value: value);
        });
      }),



    );
  }
}