import 'package:flutter/material.dart';
import 'package:responsive_design/login_screen.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Responsive Design'),
      ),
      body: Center(
        child: Container(
          color: Colors.grey,
          padding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxHeight: 800),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 600) {
                return Row(
                  children: [
                    _buildAvatar(),
                    const SizedBox(width: 20),
                    Expanded(
                      child: _buildcontent(context),
                    ),
                  ],
                );
              } else {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildAvatar(),
                    SizedBox(height: 20),
                    _buildcontent(context),
                  ],
                );
              }
            },
          ),
        ),
      ),
    );
  }
}

//function that retunrns widget
Widget _buildAvatar() {
  return Container(
    width: 100,
    height: 100,
    decoration: BoxDecoration(
      color: Colors.pinkAccent,
      shape: BoxShape.circle,
    ),
    child: Icon(Icons.person, size: 50, color: Colors.white),
  );
}

Widget _buildcontent(BuildContext context) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start, //left justifies the column
    children: [
      Text(
        'Hishi Bista',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      Text('Major: Computer Science'),
      Text('Favorite Class: CS220'),
      SizedBox(height: 20),
      ElevatedButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => LoginScreen()));
        },
        child: Text('Log In'),
      ),
    ],
  );
}
