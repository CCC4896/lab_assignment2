import 'package:flutter/material.dart';
import '/services/image_generation_service.dart';
import 'poster_screen.dart';

class InputScreen extends StatefulWidget {
  const InputScreen({super.key, required this.title});

  final String title;

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final TextEditingController typeController = TextEditingController();
  final TextEditingController appearanceController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController styleController = TextEditingController();

  void generatePoster(String prompt) async {
    final image = await ImageGenerationService.generateImage(prompt);

    if (mounted) {
      Navigator.pop(context); 
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => PosterScreen(image: image)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 76, 175, 173),
        foregroundColor: const Color.fromARGB(255, 255, 255, 255),
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              TextField(
                controller: typeController,
                decoration: InputDecoration(
                  labelText: 'Event Duration (hours)',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: appearanceController,
                decoration: InputDecoration(
                  labelText: 'Event Budget (RM)',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Expected Participants',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: styleController,
                decoration: InputDecoration(
                  labelText: 'Event Theme and Location',
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: MaterialButton(
                  color: const Color.fromARGB(255, 157, 76, 175),
                  onPressed: () {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => Center(child: CircularProgressIndicator()),
                    );

                    String prompt = """
                      Create a professional event poster.

                      Event:
                      Duration: ${typeController.text} hours
                      Budget: ${appearanceController.text}
                      Participants: ${nameController.text}
                      Theme and location: ${styleController.text}

                      Style:
                      Modern, clean, realistic, high-quality

                      Layout:
                      - Big event title at top
                      - Event details in the middle
                      - Decorative graphics matching the theme
                      - Balanced composition

                      Make it look like a real advertisement poster.
                      High resolution, sharp, detailed.Avoid blur, distortion, or messy layout.
                      """;
                    generatePoster(prompt);
                  },
                  child: Text(
                    'GENERATE POSTER',
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}