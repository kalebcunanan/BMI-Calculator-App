import 'package:flutter/material.dart';
import 'my_drawer.dart';
import 'package:qr_flutter/qr_flutter.dart';

class SubjectsDetail extends StatelessWidget {
  const SubjectsDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Subjects Detail")),
      drawer: MyDrawer(),
      body: Center(
        child: QrImageView(
          data: 'Hello, ITE 304',
          version: QrVersions.auto,
          size: 400.0,
        ),
      ),
    );
  }
}
