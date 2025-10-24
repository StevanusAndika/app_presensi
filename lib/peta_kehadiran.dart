import 'package:flutter/material.dart';

class PetaKehadiranScreen extends StatefulWidget {
  @override
  _PetaKehadiranScreenState createState() => _PetaKehadiranScreenState();
}

class _PetaKehadiranScreenState extends State<PetaKehadiranScreen> {
  Widget item(int x) {
    return Column(
      children: <Widget>[
        Card(
          elevation: 0.0,
          child: ListTile(
            onTap: () {},
            title: Text('Lokasi Presensi $x'),
            subtitle: Text('Deskripsi lokasi $x'),
            leading: Icon(Icons.location_on),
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
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: Icon(Icons.add_location),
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
                'Peta Kehadiran',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: List.generate(50, (x) {
                    return item(x);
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