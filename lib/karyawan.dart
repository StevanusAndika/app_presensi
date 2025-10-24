import 'package:flutter/material.dart';

class KaryawanScreen extends StatefulWidget {
  @override
  _KaryawanScreenState createState() => _KaryawanScreenState();
}

class _KaryawanScreenState extends State<KaryawanScreen> {
  Widget item(int x) {
    return Column(
      children: <Widget>[
        Card(
          elevation: 2.0,
          margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: ListTile(
            onTap: () {},
            title: Text('isi daftar karyawan ke $x'),
            subtitle: Text('subtitle: id $x'),
            leading: Icon(Icons.supervised_user_circle, color: Colors.green),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        child: Icon(Icons.add),
      ),
      body: Container(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Data Karyawan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: List.generate(4, (x) {
                  return item(x);
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}