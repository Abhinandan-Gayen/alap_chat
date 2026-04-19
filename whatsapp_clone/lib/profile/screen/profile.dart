import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlapProfileScreen extends StatefulWidget {
  const AlapProfileScreen({super.key});

  @override
  State<AlapProfileScreen> createState() => _AlapProfileScreenState();
}

class _AlapProfileScreenState extends State<AlapProfileScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              "assest/applogo1.png",
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            SizedBox(width: 5),
            Text("Alap", style: TextStyle(fontSize: 25)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Icon(CupertinoIcons.settings_solid),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // _buildAppBar(),
            _buildProfileHeader(),
            const SizedBox(height: 20),
            _buildMenuOptions(),

            _buildLogOutButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
        CircleAvatar(
          radius: 70,
          // Replace with image
          backgroundImage: NetworkImage(
            "https://i0.wp.com/picjumbo.com/wp-content/uploads/detailed-shot-of-ripples-at-sunset-free-image.jpeg?w=600&quality=80",
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'John Doe',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const Text('@johndoe', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 10),
        const Text(
          'Great to be here!',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildMenuOptions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: Column(
        children: [
          _menuItem(CupertinoIcons.square_pencil, 'Edit Profile'),
          _menuItem(CupertinoIcons.settings, 'Settings'),
          _menuItem(CupertinoIcons.chat_bubble_2, 'Chat History'),
          _menuItem(CupertinoIcons.lock_circle, 'Privacy & Security'),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Color(0xffD9DEFC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF6333E9), size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFF331D6D),
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          CupertinoIcons.right_chevron,
          color: Color(0xFF331D6D),
          size: 25,
        ),
        onTap: () {},
      ),
    );
  }

  Widget _buildLogOutButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF15981),
        // shape: RoundedRectangleAppBorder(borderRadius: BorderRadius.circular(30)),
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
      ),
      onPressed: () {},
      child: const Text(
        'Log Out',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }
}
