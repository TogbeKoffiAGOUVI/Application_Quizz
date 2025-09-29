import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/phase.dart';
import '../services/api_service.dart';

class PhaseListPage extends StatefulWidget {
  @override
  State<PhaseListPage> createState() => _PhaseListPageState();
}

class _PhaseListPageState extends State<PhaseListPage> {
  List<Phase> phases = [];
  bool loading = true;

  Future<void> loadPhases() async {
    final response = await ApiService.getPhases();
    setState(() {
      phases = response.map<Phase>((json) => Phase.fromJson(json)).toList();
      loading = false;
    });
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
        title: Text('Liste des Phases', style: GoogleFonts.poppins()),
        backgroundColor: Colors.indigo,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: phases.length,
              itemBuilder: (context, index) {
                final phase = phases[index];
                return Card(
                  child: ListTile(
                    title: Text(phase.title, style: GoogleFonts.poppins(fontSize: 18)),
                    subtitle: Text('${phase.points} points', style: GoogleFonts.poppins()),
                    trailing: Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      
                    },
                  ),
                );
              },
            ),
    );
  }
}
