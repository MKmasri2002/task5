import 'package:flutter/material.dart';

class OverviewPage extends StatelessWidget {
  final String name;
  final String city;
  final String age;
  final String nationality;
  final List<String> skills;

  const OverviewPage({
    super.key,
    required this.name,
    required this.city,
    required this.age,
    required this.nationality,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Overview"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Full Name: $name"),
                Text("City: $city"),
                Text("Age: $age"),
                Text("Nationality: $nationality"),
                Text("Skills: ${skills.join(', ')}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
