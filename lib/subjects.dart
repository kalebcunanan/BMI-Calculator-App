import 'package:flutter/material.dart';
import 'my_drawer.dart';

class Subjects extends StatelessWidget {
  const Subjects({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Subjects")),
      drawer: MyDrawer(),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, "/subjects-detail");
          },
          child: Text("Next Screen"),
        ),
      ),
    );
  }
}
