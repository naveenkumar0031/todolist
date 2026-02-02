import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  TextEditingController txtedit = TextEditingController();
  List<String> tasklist = [];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "TODO LIST APP ",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 25,
              color: Colors.red,
            ),
          ),
          backgroundColor: Colors.yellowAccent,
        ),

        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: TextField(
                      controller: txtedit,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter Task"),
                      ),
                    ),
                  ),
                ),
                MaterialButton(
                  height: 50,
                  child: Text("ADD"),
                  color: Colors.blue,
                  shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                  onPressed: () {
                    setState(() {
                      tasklist.add(txtedit.text);
                      txtedit.clear();
                    });
                  },
                ),
              ],
            ),
            Flexible(
              child: ListView.builder(
                itemCount: tasklist.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          child: Text(tasklist[index]),
                          padding: EdgeInsets.all(10),
                        ),
                      ),
                      MaterialButton(
                        child: Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          setState(() {
                            tasklist.removeAt(index);
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
