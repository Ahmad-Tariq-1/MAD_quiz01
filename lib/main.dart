import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String? _validationMessage;

  @override
  Widget build(BuildContext context) {
    // ✅ Detect current screen orientation
    final Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ✅ Profile picture (your local image)
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/myphoto.jpg'),
              ),

              const SizedBox(height: 20),

              // ✅ RichText (Name + Email)
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(color: Colors.black, fontSize: 18),
                  children: [
                    TextSpan(
                      text: "Ahmed Tariq\n",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
                    ),
                    TextSpan(
                      text: "ahmedtariq@example.com",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ✅ Container with background color and padding
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Hi! I'm Ahmed Tariq, a Flutter developer passionate about building modern, cross-platform mobile apps.",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              // ✅ TextField with validation
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Enter new username",
                  border: const OutlineInputBorder(),
                  errorText: _validationMessage,
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_usernameController.text.trim().isEmpty) {
                      _validationMessage = "Username cannot be empty!";
                    } else {
                      _validationMessage = null;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Username updated to: ${_usernameController.text}",
                          ),
                        ),
                      );
                    }
                  });
                },
                child: const Text("Update Username"),
              ),

              const SizedBox(height: 20),

              // ✅ Orientation text at bottom
              Text(
                "Current Orientation: ${orientation == Orientation.portrait ? "Portrait" : "Landscape"}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
