import 'package:flutter/material.dart';
import 'package:flutter_httppreq/models/user.dart';
import 'package:flutter_httppreq/services/api_services.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'DummyJSON Users',
      debugShowCheckedModeBanner: false, // Opsional: menghilangkan banner debug
      home: UserPage(),
    );
  }
}

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();

    return Scaffold(
      appBar: AppBar(
        title: const Text("DummyJSON Users"),
      ),
      // Menambahkan tipe <List<User>> agar snapshot.data terdeteksi tipe datanya
      body: FutureBuilder<List<User>>(
        future: api.fetchUsers(),
        builder: (context, snapshot) {
          // 1. Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Error State
          if (snapshot.hasError) {
            return Center(
              child: Text('Terjadi Kesalahan: ${snapshot.error}'),
            );
          }

          // 3. Data Handling
          final users = snapshot.data;
          if (users == null || users.isEmpty) {
            return const Center(child: Text('No users found'));
          }

          // 4. Success State (Menampilkan List)
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                title: Text('${user.firstName} ${user.lastName}'),
                subtitle: Text(user.email),
                trailing: Icon(
                  (user.gender?.toLowerCase() == 'male')
                      ? Icons.male
                      : Icons.female,
                  // Opsional: Memberi warna ikon biar lebih jelas
                  color: (user.gender?.toLowerCase() == 'male') 
                      ? Colors.blue 
                      : Colors.pink,
                ),
              );
            },
          );
        },
      ),
    );
  }
}