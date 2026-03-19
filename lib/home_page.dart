import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<List<Map<String, dynamic>>> getAllUser() async {
    final response = await http.get(
      Uri.parse("https://reqres.in/api/users"),
      headers: {"x-api-key": "reqres_20f5dd25c51d43d3a99ccf47e2edb3f2"},
    );

    final Map<String, dynamic> responseBody =
        json.decode(response.body) as Map<String, dynamic>;

    final List<Map<String, dynamic>> users = List<Map<String, dynamic>>.from(
      responseBody["data"],
    );

    return users; // 🔥 penting
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('future builder'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: getAllUser(),
        builder: (context, snapshot) {
          // ⏳ loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ error
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          // 📦 data
          final users = snapshot.data ?? [];

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) => ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(users[index]["avatar"]),
              ),
              title: Text(users[index]["first_name"]),
              subtitle: Text(users[index]["last_name"]),
              trailing: Icon(Icons.abc),
            ),
          );
        },
      ),
    );
  }
}
