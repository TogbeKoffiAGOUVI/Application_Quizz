import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_fonts/google_fonts.dart';

class QuizPage extends StatefulWidget {
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List phases = [];
  List themes = [];
  List questions = [];
  Map<int, int> selectedAnswers = {};
  int step = 0;
  int selectedPhaseId = 0;
  int selectedThemeId = 0;

  Future<void> loadPhases() async {
    final res = await http.get(Uri.parse('http://localhost:8000/api/phases'));
    setState(() => phases = json.decode(res.body));
  }

  Future<void> loadThemes(int phaseId) async {
    final res = await http.get(Uri.parse('http://localhost:8000/api/themes'));
    final allThemes = json.decode(res.body);
    setState(() {
      themes = allThemes.where((t) => t['phase_id'] == phaseId).toList();
      step = 1;
      selectedPhaseId = phaseId;
    });
  }

  Future<void> loadQuestions(int themeId) async {
    final res = await http.get(Uri.parse('http://localhost:8000/api/questions'));
    final allQuestions = json.decode(res.body);
    setState(() {
      questions = allQuestions.where((q) => q['theme_id'] == themeId).toList();
      step = 2;
      selectedThemeId = themeId;
      selectedAnswers.clear();
    });
  }

  Future<void> submitAnswer(int questionId, int optionId) async {
    await http.post(
      Uri.parse('http://localhost:8000/api/answers'),
      body: {
        'user_id': '1', 
        'question_id': questionId.toString(),
        'option_id': optionId.toString(),
      },
    );
  }

  @override
  void initState() {
    super.initState();
    loadPhases();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[50],
      appBar: AppBar(
        title: Text('Quiz', style: GoogleFonts.poppins()),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: step == 0
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Choisissez une phase :', style: GoogleFonts.poppins(fontSize: 18)),
                  SizedBox(height: 10),
                  ...phases.map((phase) => Card(
                        child: ListTile(
                          title: Text(phase['title'], style: GoogleFonts.poppins()),
                          trailing: Icon(Icons.arrow_forward_ios),
                          onTap: () => loadThemes(phase['id']),
                        ),
                      )),
                ],
              )
            : step == 1
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Thèmes de la phase sélectionnée :', style: GoogleFonts.poppins(fontSize: 18)),
                      SizedBox(height: 10),
                      ...themes.map((theme) => Card(
                            child: ListTile(
                              title: Text(theme['title'], style: GoogleFonts.poppins()),
                              trailing: Icon(Icons.arrow_forward_ios),
                              onTap: () => loadQuestions(theme['id']),
                            ),
                          )),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () => setState(() => step = 0),
                        child: Text('Retour aux phases', style: GoogleFonts.poppins()),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                      ),
                    ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Questions du thème sélectionné :', style: GoogleFonts.poppins(fontSize: 18)),
                        SizedBox(height: 10),
                        ...questions.map((q) => Card(
                              child: Padding(
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(q['content'], style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                                    ...q['options'].map<Widget>((opt) => ListTile(
                                          title: Text(opt['text'], style: GoogleFonts.poppins()),
                                          leading: Icon(
                                            selectedAnswers[q['id']] == opt['id']
                                                ? Icons.radio_button_checked
                                                : Icons.radio_button_unchecked,
                                            color: Colors.indigo,
                                          ),
                                          onTap: () {
                                            setState(() {
                                              selectedAnswers[q['id']] = opt['id'];
                                            });
                                            submitAnswer(q['id'], opt['id']);
                                          },
                                        )),
                                  ],
                                ),
                              ),
                            )),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () => setState(() => step = 1),
                          child: Text('Retour aux thèmes', style: GoogleFonts.poppins()),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}
