import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  //ngambil data dari fire base
  final _auth = FirebaseAuth.instance;

  Future<void> _login() async{
    try{
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text, 
        password: _passwordController.text
      );
    }on FirebaseAuthException catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:Text(e.message?? 'Login gagal'))
      );
    }
  }

  Future<void> _register() async{
    try{
      await _auth.createUserWithEmailAndPassword(
        email: _emailController.text, 
        password: _passwordController.text
      );
    }on FirebaseAuthException catch(e){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content:Text(e.message?? 'Register gagal'))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login atau register'),
      ),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          TextField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: "Masukan email" 
            ),
          ),
          TextField(
            controller: _passwordController,
            decoration: InputDecoration(
              labelText: "password",
            ),
            obscureText: true,
          ),
          Row(
            mainAxisAlignment: .center,
            children: [
              ElevatedButton(
                onPressed: _login, 
                child: Text("Login")
              ),
              ElevatedButton(
                onPressed: _register, 
                child: Text("Register")
              ),
            ],
          )
        ],
      ),
    );
  }
}