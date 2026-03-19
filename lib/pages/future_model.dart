import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:https/models/user_model.dart';

class FutureModel extends StatelessWidget {
  const FutureModel({super.key});

  Future<List<User>> getAllUser() async {
    final response = await http.get(
      Uri.parse('https://reqres.in/api/users'),
      headers: {'x-api-key': 'reqres_20f5dd25c51d43d3a99ccf47e2edb3f2'},
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body) as Map<String, dynamic>;

      final List<Map<String, dynamic>> dataUsers =
          List<Map<String, dynamic>>.from(data['data']);

      return dataUsers.map((e) => User.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Future Models Builder",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        body: FutureBuilder(
          future: getAllUser(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final dataAllUser = snapshot.data ?? [];

            return ListView.separated(
              itemCount: dataAllUser.length,
              separatorBuilder: (context, index) => Divider(),
              itemBuilder: (context, index) {
                final user = dataAllUser[index];

                return ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  title: Text("${user.firstName} ${user.lastName}"),
                  subtitle: Text(user.email),
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal,
                    backgroundImage: NetworkImage(user.avatar),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {},
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
