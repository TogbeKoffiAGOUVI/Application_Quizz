import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HomePage extends StatefulWidget {
  final Map user;
  const HomePage({required this.user});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List scores = [];

  Future<void> fetchScores() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2:8000/api/scores/${widget.user['id']}'),
    );
    setState(() => scores = json.decode(response.body));
  }

  @override
  void initState() {
    super.initState();
    fetchScores();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(
        title: Text('Statistiques', style: GoogleFonts.poppins()),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bienvenue, ${widget.user['name']}', style: GoogleFonts.poppins(fontSize: 20)),
            SizedBox(height: 20),
            Text('Points cumulés par phase :', style: GoogleFonts.poppins(fontSize: 16)),
            SizedBox(height: 10),
            ...scores.map((score) => Card(
              child: ListTile(
                leading: Icon(Icons.star, color: Colors.indigo),
                title: Text(score['phase']['title'], style: GoogleFonts.poppins()),
                trailing: Text('${score['points']} pts', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              ),
            )),
          ],
        ),
      ),
      
    );
  }
}
