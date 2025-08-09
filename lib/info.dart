import 'package:flutter/material.dart';
import 'package:my_app/overview.dart';

class InfoForm extends StatefulWidget {
  const InfoForm({super.key});

  @override
  State<InfoForm> createState() => _InfoFormState();
}

class _InfoFormState extends State<InfoForm> {
  final TextEditingController fullNameCtrl = TextEditingController();
  final TextEditingController cityCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();
  final TextEditingController nationalityCtrl = TextEditingController();
  final TextEditingController newSkillCtrl = TextEditingController();

  String? chosenSkill;
  List<String> skillsList = ["Coding", "Drawing", "Cooking"];
  List<String> mySkills = [];

  void _insertSkill(String skill) {
    if (skill.isNotEmpty && !skillsList.contains(skill)) {
      setState(() {
        skillsList.add(skill);
        mySkills.add(skill);
        chosenSkill = skill;
      });
      newSkillCtrl.clear();
    }
  }

  void _confirmSkill() {
    if (chosenSkill != null && !mySkills.contains(chosenSkill!)) {
      setState(() {
        mySkills.add(chosenSkill!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Info Form"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            _buildInput(fullNameCtrl, "Full Name"),
            const SizedBox(height: 10),
            _buildInput(cityCtrl, "City"),
            const SizedBox(height: 10),
            _buildInput(ageCtrl, "Age"),
            const SizedBox(height: 10),
            _buildInput(nationalityCtrl, "Nationality"),
            const SizedBox(height: 10),
            TextField(
              controller: newSkillCtrl,
              decoration: InputDecoration(
                labelText: 'Add a new skill',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.teal),
                  onPressed: () => _insertSkill(newSkillCtrl.text.trim()),
                ),
              ),
            ),
            const SizedBox(height: 15),
            DropdownButton<String>(
              hint: const Text("Choose a skill"),
              value: chosenSkill,
              isExpanded: true,
              items: skillsList.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  chosenSkill = value;
                });
              },
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _confirmSkill,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("Add Selected Skill"),
            ),
            const SizedBox(height: 15),
            Text("My Skills: ${mySkills.join(', ')}"),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OverviewPage(
                      name: fullNameCtrl.text.trim(),
                      city: cityCtrl.text.trim(),
                      age: ageCtrl.text.trim(),
                      nationality: nationalityCtrl.text.trim(),
                      skills: mySkills,
                    ),
                  ),
                );
              },
              child: const Text("Save & View Overview"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.grey.shade100,
      ),
    );
  }
}
