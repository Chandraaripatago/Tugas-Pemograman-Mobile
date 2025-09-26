import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Gabungan',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(), // Halaman utama sekarang adalah HomePage
    );
  }
}

// Widget utama yang mengatur navigasi
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // Melacak tab yang sedang aktif

  // Daftar widget untuk setiap tab
  static const List<Widget> _widgetOptions = <Widget>[
    FormPage(),
    ColumnExamplePage(),
    RowExamplePage(),
  ];

  // Fungsi untuk mengubah tab
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Flutter Gabungan'),
      ),
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Form',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.view_headline),
            label: 'Column',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.view_week),
            label: 'Row',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.teal,
        onTap: _onItemTapped,
      ),
    );
  }
}

// 1. Widget untuk Halaman Form
class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Nama Lengkap',
                icon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Nama tidak boleh kosong';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Data Valid!')),
                  );
                }
              },
              child: const Text('Kirim'),
            ),
          ],
        ),
      ),
    );
  }
}

// 2. Widget untuk Contoh Column
class ColumnExamplePage extends StatelessWidget {
  const ColumnExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.lightBlue[50],
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Icon(Icons.star, size: 50, color: Colors.amber),
          Text('Satu', style: TextStyle(fontSize: 24)),
          SizedBox(height: 20),
          Icon(Icons.favorite, size: 50, color: Colors.red),
          Text('Dua', style: TextStyle(fontSize: 24)),
          SizedBox(height: 20),
          Icon(Icons.thumb_up, size: 50, color: Colors.green),
          Text('Tiga', style: TextStyle(fontSize: 24)),
        ],
      ),
    );
  }
}

// 3. Widget untuk Contoh Row
class RowExamplePage extends StatelessWidget {
  const RowExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.green[50],
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Icon(Icons.local_pizza, size: 50, color: Colors.orange),
          Text('Pizza', style: TextStyle(fontSize: 24)),
          Icon(Icons.cake, size: 50, color: Colors.pink),
          Text('Kue', style: TextStyle(fontSize: 24)),
          Icon(Icons.coffee, size: 50, color: Colors.brown),
          Text('Kopi', style: TextStyle(fontSize: 24)),
        ],
      ),
    );
  }
}