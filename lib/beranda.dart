import 'package:flutter/material.dart';
import 'package:app_presensi/karyawan.dart';
import 'package:app_presensi/peta_kehadiran.dart';
import 'package:app_presensi/presensi.dart';

class Beranda extends StatefulWidget {
  @override
  _BerandaState createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  Widget isiKonten = Container();
  bool sembunyi = false;

  @override
  void initState() {
    super.initState();
    isiKonten = Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 80, color: Colors.green),
          SizedBox(height: 20),
          Text(
            'Selamat Datang di',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            'My Absensi',
            style: TextStyle(
              fontSize: 28, 
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget itemMenu(String label, VoidCallback onTap, IconData icon) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.all(0),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: Colors.green),
        title: Text(
          label,
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget menuKiri() {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.grey,
            offset: Offset(3, 2),
            blurRadius: 10,
          ),
        ],
      ),
      child: ListView(
        children: <Widget>[
          itemMenu('Karyawan', () {
            setState(() {
              isiKonten = KaryawanScreen();
            });
          }, Icons.people), // Icon untuk Karyawan
          
          itemMenu('Peta Presensi', () {
            setState(() {
              isiKonten = PetaKehadiranScreen();
            });
          }, Icons.map), // Icon untuk Peta Presensi
          
          itemMenu('Presensi Harian', () {
            setState(() {
              isiKonten = PresensiScreen();
            });
          }, Icons.fingerprint), // Icon untuk Presensi Harian
        ],
      ),
    );
  }

  Widget konten() {
    return Expanded(
      child: isiKonten,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            setState(() {
              sembunyi = !sembunyi;
            });
          },
        ),
        elevation: 0,
        backgroundColor: Colors.green,
        title: Text(
          'Sistem Informasi Presensi',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (!sembunyi) menuKiri(),
          konten(),
        ],
      ),
    );
  }
}