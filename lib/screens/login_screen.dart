

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';

class loginScreen extends StatefulWidget {
  static const String id = 'login_screen';


  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  
  final String hardcodePassword = "123456@";
  bool _isPasswordVisible = false;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0x999A4CC8) ,
      appBar: AppBar(
        backgroundColor: Color(0x5C9A4CC8),
        title: const Text ("Login"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              //logo
              Image.asset(
                'assets/images/black-logo-batman-png-1.png',
                width: 250,
                height: 150,

              ),

              Text(
                "File RIPPER",
                style: TextStyle(
                  fontSize: 18.0,
                  color:Color(0xFF8D8E98),
                ),

              ),

              SizedBox(height: 10.0,),

              // password
              TextFormField(
                controller: passwordController,
                obscureText: !_isPasswordVisible,
                decoration:  InputDecoration(
                  labelText: "password",
                  border:OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon:  Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: (){
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  )
                ),
                validator: (value){
                  if(value == null || value.isEmpty){
                    return "Please Enter Password";
                  }
                 /* if(value.length<6){
                    return" Passowrd must be at least 6 char";
                  }*/

                  return null;
                },
              ),

              const SizedBox(height: 24,),

              // Login Button

              ElevatedButton(
                onPressed: () {
                  if(passwordController.text == hardcodePassword){
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Login Succesful"))
                    );
                }
                  else{
                    ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              "Wrong Password!",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          backgroundColor: Colors.pinkAccent,


                        )
                    );
                  }
                  },
                child: const Text("Login"),
              ),



            ],
          ),
        )
      ),

    );
  }
}
