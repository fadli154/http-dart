import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// void main() {
//   runApp(MyPost());
// }

class MyPost extends StatefulWidget {
  const MyPost({super.key});

  @override
  State<MyPost> createState() => _MyPostState();
}

class _MyPostState extends State<MyPost> {
  late String data = "kocak";
  final TextEditingController nameC = TextEditingController();
  final TextEditingController jobC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text("Post"),
          centerTitle: true,
          backgroundColor: Colors.teal,
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameC,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Name",
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: jobC,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Job",
                  ),
                ),
                SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    var response = await http.post(
                      Uri.parse("https://reqres.in/api/users"),
                      body: {"name": nameC.text, "job": jobC.text},
                      headers: {
                        "x-api-key": "reqres_20f5dd25c51d43d3a99ccf47e2edb3f2",
                      },
                    );

                    Map<dynamic, dynamic> translate =
                        json.decode(response.body) as Map<dynamic, dynamic>;

                    setState(() {
                      data = translate["job"];
                    });
                  },
                  child: Text("Submit"),
                ),
                SizedBox(height: 40),
                Text(data),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
