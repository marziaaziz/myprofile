import 'package:flutter/material.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal.shade600,
        centerTitle: true,
        title: Text("My Profile"),
      ),

      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 70,
                  backgroundImage: AssetImage("assets/mrz.webp"),
                ),
                SizedBox(height: 16),
                Text(
                  "Marzia Aziz",
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  "Flutter Developer ",
                  style: TextStyle(fontSize: 17, color: Colors.blueGrey),
                ),
                SizedBox(height: 10),
                Text(
                  "A creative and passionate mobile developer "
                  "who loves turning ideas into beautiful apps.",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          SizedBox(height: 24),

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  ContactTile(Icons.email, "marziaaziz@gmail.com"),
                  Divider(),
                  ContactTile(Icons.phone, "+92 300 1234567"),
                  Divider(),
                  ContactTile(Icons.location_on, "Gilgit, Pakistan"),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),

          Text(
            "Connect with me:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SocialButton(Icons.link, "LinkedIn Coming Soon"),
              SocialButton(Icons.code, "GitHub Coming Soon"),
              SocialButton(Icons.email_outlined, "Email Contact Soon"),
            ],
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: Icon(Icons.info_outline),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AboutScreen()),
          );
        },
      ),
    );
  }
}

class ContactTile extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContactTile(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(text, style: TextStyle(fontSize: 16)),
    );
  }
}

class SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const SocialButton(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(label)));
      },
      icon: Icon(icon, size: 30, color: Colors.teal),
    );
  }
}
