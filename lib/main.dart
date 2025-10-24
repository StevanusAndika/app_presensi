import 'package:app_presensi/beranda.dart';
import 'package:flutter/material.dart';

main() => runApp(new AppPresensi());

class AppPresensi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return new MaterialApp(
      title: 'Presensi Online',
      theme: ThemeData(
        primaryColor: Colors.green
      ),
      home: Beranda()
    );
  }
}