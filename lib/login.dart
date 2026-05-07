import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _usernameController =  TextEditingController();
  final _passwordController =  TextEditingController();
  final _formKey =  GlobalKey<FormState>();
  String? sectionSelected;
  bool darkMdde = false;
  bool agree = false;
  double age = 0;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void login(){

    if (_formKey.currentState!.validate()){

    }

      String uname = _usernameController.text.trim();
      String passw = _passwordController.text.trim();
      print(sectionSelected);
      print(darkMdde);
      print(agree);
      print(age.toInt());

      if(uname == "admin" && passw == "admin123")
        {
          Navigator.pushNamed(context, "/",arguments: {"unameKey": uname});
        }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Username or Password is Incorrect"), backgroundColor: Colors.red,));
      }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: TextFormField(
                validator: (value){

                  if (value == null || value.isEmpty){
                    return "This is a required field";
                  }

                  if(!value.contains("@")){
                    return "Invalid Email";

                  }

                  return null;


                  },
                controller: _usernameController,
                decoration: InputDecoration(
                  label: Text("Username"),
                  hintText: ("Input your Username"),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: TextFormField(
                validator: (value){

                  if (value == null || value.isEmpty){
                    return "This is a required field";
                  }

                  return null;


                },
                controller: _passwordController,
                decoration: InputDecoration(
                  label: Text("Password"),
                  hintText: ("Input your Password"),
                ),
                obscureText: true,
              ),
            ),
            
            
            DropdownButtonFormField(
              validator: (value){

                if(value == null){
                      return "this is a required field";

                }

                return null;

              },
              initialValue: sectionSelected,
                decoration: InputDecoration(labelText: "Section" ),
                items: [
                  "ITE301",
                  "ITE302",
                  "ITE303",
                  "ITE304",
                ].map((e)=>DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (value){
                setState(() {
                  sectionSelected =  value;
                });
                }),
            
            SwitchListTile(title: Text("Turn on dark Mode:"), value: darkMdde, onChanged: (value) {
              setState(() {
                darkMdde = value;
              });
            }),

            CheckboxListTile(title: Text("I agree to the terms"), value: agree, onChanged: (value){
              setState(() {
                agree = value!;
              });
            }),

            Text("Age: ${age.toInt()}"),
            Slider(min:0, max:100, value: age, onChanged: (value){
              setState(() {
                age = value;
              });
            }),
            
            
            Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              width: double.infinity,
              child: ElevatedButton(onPressed: login,
               child: Text("Login")),
            ),
          ],
        ),
      ),
    );
  }
}
