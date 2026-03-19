import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// void main() {
//   runApp(const MyApp());
// }

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late String name;
  late String email;
  List<Map<String, dynamic>> users = [];

  @override
  void initState() {
    // TODO: implement initState
    name = "Gaada Nama";
    email = "Gaada Email";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Http'),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: users.map((user) {
                  return Text(
                    "Name : ${user["first_name"]} ${user["last_name"]}",
                  );
                }).toList(),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  var baok = await http.get(
                    Uri.parse("https://reqres.in/api/users"),
                    headers: {
                      "x-api-key": "reqres_20f5dd25c51d43d3a99ccf47e2edb3f2",
                    },
                  );

                  final Map<String, dynamic> responseData =
                      json.decode(baok.body) as Map<String, dynamic>;

                  if (baok.statusCode == 200) {
                    final List<Map<String, dynamic>> data =
                        List<Map<String, dynamic>>.from(responseData["data"]);

                    data.forEach((user) {
                      setState(() {
                        users.add(user);
                      });
                    });
                  }
                },
                child: const Text("Get Users"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
