import 'package:flutter/material.dart';
import 'reusable_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  double height = 1.78;
  double weight = 60;
  int age = 27;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void calculate() {
    if (_formKey.currentState!.validate()) {
      String name = _nameController.text.trim();

      Navigator.pushNamed(context, "/results", arguments: {
        "nameKey": name,
        "heightKey": height,
        "weightKey": weight,
        "ageKey": age
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Please enter your name"),
            backgroundColor: Colors.red,
          )
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
        backgroundColor: Colors.grey.shade100,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            ReusableCard(
              child: TextFormField(
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "This is a required field";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: "Name",
                  labelStyle: TextStyle(color: Colors.teal),
                ),
              ),
            ),

            ReusableCard(
              child: Column(
                children: [
                  Text("HEIGHT (m)", style: TextStyle(fontSize: 16)),
                  Text(
                    height.toStringAsFixed(2),
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                  ),
                  Slider(
                    activeColor: Colors.teal,
                    min: 0.5,
                    max: 2.5,
                    value: height,
                    onChanged: (value) {
                      setState(() {
                        height = value;
                      });
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: Row(
                children: [

                  Expanded(
                    child: ReusableCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("WEIGHT (kg)", style: TextStyle(fontSize: 16)),
                          Text(
                            weight.toInt().toString(),
                            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  setState(() { weight--; });
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                  foregroundColor: Colors.teal,
                                ),
                                child: Text("-", style: TextStyle(fontSize: 20)),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() { weight++; });
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                  foregroundColor: Colors.teal,
                                ),
                                child: Text("+", style: TextStyle(fontSize: 20)),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),


                  Expanded(
                    child: ReusableCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("AGE", style: TextStyle(fontSize: 16)),
                          Text(
                            age.toString(),
                            style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ElevatedButton(
                                onPressed: () {
                                  setState(() { age--; });
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                  foregroundColor: Colors.teal,
                                ),
                                child: Text("-", style: TextStyle(fontSize: 20)),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() { age++; });
                                },
                                style: ElevatedButton.styleFrom(
                                  shape: CircleBorder(),
                                  padding: EdgeInsets.all(15),
                                  foregroundColor: Colors.teal,
                                ),
                                child: Text("+", style: TextStyle(fontSize: 20)),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Container(
              width: double.infinity,
              height: 80,
              child: TextButton(
                onPressed: calculate,
                style: TextButton.styleFrom(
                  backgroundColor: Colors.teal.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.zero),
                  ),
                ),
                child: Text(
                  "CALCULATE",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}