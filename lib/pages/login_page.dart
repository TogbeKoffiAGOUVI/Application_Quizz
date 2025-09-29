import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'register_page.dart';
import 'main_page.dart'; 
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  bool loading = false;

  Future<void> login() async {
    setState(() => loading = true);
    final response = await http.post(
      Uri.parse('http://localhost:8000/api/login'), 
      body: {'email': emailController.text},
    );

    final data = json.decode(response.body);
    setState(() => loading = false);

    if (data['status'] == 'existing') {
      
      Navigator.pushReplacement(context, MaterialPageRoute(
        builder: (_) => MainPage(user: data['user']),
      ));
    } else {
      Navigator.push(context, MaterialPageRoute(
        builder: (_) => RegisterPage(email: emailController.text),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(
        title: Text('Connexion', style: GoogleFonts.poppins()),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Entrez votre email', style: GoogleFonts.poppins(fontSize: 18)),
            SizedBox(height: 20),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            loading
              ? CircularProgressIndicator()
              : ElevatedButton(
                  onPressed: login,
                  child: Text('Continuer', style: GoogleFonts.poppins()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
