import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_fonts/google_fonts.dart';

class AnswerPage extends StatefulWidget {
  final Map user;
  final Map theme;

  const AnswerPage({required this.user, required this.theme});

  @override
  State<AnswerPage> createState() => _AnswerPageState();
}

class _AnswerPageState extends State<AnswerPage> {
  List questions = [];
  Map<int, int> selectedOptions = {}; 
  bool loading = false;

  Future<void> loadQuestions() async {
    final res = await http.get(Uri.parse('http://10.0.2.2:8000/api/questions'));
    final all = json.decode(res.body);
    setState(() {
      questions = all.where((q) => q['theme_id'] == widget.theme['id']).toList();
    });
  }

  Future<void> submitAnswers() async {
    final confirm = await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Confirmer', style: GoogleFonts.poppins()),
        content: Text('Valider vos réponses ?', style: GoogleFonts.poppins()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text('Annuler')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text('Valider')),
        ],
      ),
    );

    if (!confirm) return;

    setState(() => loading = true);
    for (var entry in selectedOptions.entries) {
      await http.post(
        Uri.parse('http://10.0.2.2:8000/api/answers'),
        body: {
          'user_id': widget.user['id'].toString(),
          'question_id': entry.key.toString(),
          'option_id': entry.value.toString(),
        },
      );
    }
    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Réponses enregistrées !', style: GoogleFonts.poppins())),
    );
    Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    loadQuestions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(
        title: Text('Répondre au quiz', style: GoogleFonts.poppins()),
        backgroundColor: Colors.indigo,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  Text('Thème : ${widget.theme['title']}', style: GoogleFonts.poppins(fontSize: 18)),
                  SizedBox(height: 10),
                  ...questions.map((q) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(q['content'], style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                              ...q['options'].map<Widget>((opt) => RadioListTile(
                                    title: Text(opt['text'], style: GoogleFonts.poppins()),
                                    value: opt['id'],
                                    groupValue: selectedOptions[q['id']],
                                    onChanged: (val) {
                                      setState(() => selectedOptions[q['id']] = val as int);
                                    },
                                  )),
                            ],
                          ),
                        ),
                      )),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: selectedOptions.length == questions.length ? submitAnswers : null,
                    child: Text('Valider mes réponses', style: GoogleFonts.poppins()),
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
