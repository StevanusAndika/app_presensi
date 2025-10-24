import 'package:flutter/material.dart';

class PresensiScreen extends StatefulWidget {
  @override
  _PresensiScreenState createState() => _PresensiScreenState();
}

class _PresensiScreenState extends State<PresensiScreen> {
  Widget item(int x) {
    return Column(
      children: <Widget>[
        Card(
          elevation: 0.0,
          child: ListTile(
            onTap: () {},
            title: Text('Data Presensi Hari $x'),
            subtitle: Text('Status: Hadir - Tanggal: ${DateTime.now().day}/$x/2024'),
            leading: Icon(Icons.check_circle, color: Colors.green),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Container(
        padding: EdgeInsets.all(50),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          child: Icon(Icons.add),
        ),
      ),
      body: Card(
        margin: EdgeInsets.all(20),
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Presensi Harian',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: List.generate(30, (x) {
                    return item(x + 1);
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}