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
              Text("Nama : $name"),
              Text("Email : $email"),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  var baok = await http.get(
                    Uri.parse("https://reqres.in/api/users/2"),
                    headers: {
                      "x-api-key": "reqres_20f5dd25c51d43d3a99ccf47e2edb3f2",
                    },
                  );

                  Map<String, dynamic> responseData =
                      json.decode(baok.body) as Map<String, dynamic>;

                  if (baok.statusCode == 200) {
                    setState(() {
                      var user = responseData["data"];
                      email = user["email"] ?? "Email tidak ada";
                      name =
                          "${user["first_name"] ?? ""} ${user["last_name"] ?? ""}";
                    });
                  }
                },
                child: Text("Get Data"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
