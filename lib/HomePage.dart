import 'package:flutter/material.dart';
import 'package:pizza_app/AddStudentpage.dart';
import 'package:pizza_app/ListStudentpage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Flutter FireStore CRUD'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) {
                  return Addstudentpage();
                }));
              },
              child: const Text('Add', style: TextStyle(fontSize: 20.0)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple, // ✅ corrected
              ),
            )
          ],
        ),
      ),
      body: Liststudentpage(),
    );
  }
}
