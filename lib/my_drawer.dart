import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return  Drawer(
      child: ListView(
        children: [
          ListTile(
            title: Text("Home"),
            onTap: () {
              Navigator.pushNamed(context, "/");
            },
          ),
          ListTile(
            title: Text("Subjects"),
            onTap: () {
              Navigator.pushNamed(context, "/subjects");
            },
          ),
          ListTile(
            title: Text("Subjects Detail "),
            onTap: () {
              Navigator.pushNamed(context, "/subjects-detail");
            },
          ),
        ],
      ),
    );
  }
}
