import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("About Me"),
        backgroundColor: Colors.teal.shade600,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: ListView(
          children: [
            section("Education"),
            simpleCard("BS Computer Science — KIU Gilgit"),

            section("Skills"),
            Wrap(
              spacing: 10,
              children: [
                skillChip("Flutter"),
                skillChip("Web Dev"),
                skillChip("UI/UX"),
                skillChip("Dart"),
                skillChip("GitHub"),
              ],
            ),

            section("Hobbies"),
            SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                HobbyCard(
                  icon: Icons.code,
                  title: "Coding",
                  subtitle: "Creating awesome apps",
                ),
                HobbyCard(
                  icon: Icons.menu_book_rounded,
                  title: "Reading",
                  subtitle: "Learning new ideas",
                ),
                HobbyCard(
                  icon: Icons.explore,
                  title: "Exploring Tech",
                  subtitle: "Discovering innovations",
                ),
                HobbyCard(
                  icon: Icons.brush_rounded,
                  title: "Graphic Design",
                  subtitle: "Designing UI & posters",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget section(title) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 6),
        child: Text(title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      );

  Widget simpleCard(text) => Card(
        color: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Text(text, style: TextStyle(fontSize: 16)),
        ),
      );

  Widget skillChip(text) => Chip(
        backgroundColor: Colors.teal.shade300,
        label: Text(text, style: TextStyle(color: Colors.white)),
      );
}

// ✅ HobbyCard Widget Added Here ✅
class HobbyCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const HobbyCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 36, color: Colors.teal.shade700),
          SizedBox(height: 10),
          Text(title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(fontSize: 12, color: Colors.black54),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
