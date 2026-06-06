// TODO Implement this library.
import 'package:flutter/material.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xFF0C0516),



      appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
    ),
    body: SafeArea(
    child: SingleChildScrollView(
    child: Padding(
    padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.08),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    SizedBox(height: screenSize.height * 0.02),
    const Text(
    'Get Started',
    style: TextStyle(
    color: Colors.white,
    fontSize: 32,
    fontFamily: 'Inter',
    fontWeight: FontWeight.bold,
    ),
    ),
    SizedBox(height: screenSize.height * 0.04),
    TextField(
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
    labelText: 'Full Name',
    labelStyle: const TextStyle(color: Colors.white60),
    filled: true,
    fillColor: const Color(0xFF1F1536),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
    ),
    ),
    ),
    const SizedBox(height: 16),
    TextField(
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
    labelText: 'Email',
    labelStyle: const TextStyle(color: Colors.white60),
    filled: true,
    fillColor: const Color(0xFF1F1536),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
    ),
    ),
    ),



    const SizedBox(height: 16),
    TextField(
    obscureText: true,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
    labelText: 'Password',
    labelStyle: const TextStyle(color: Colors.white60),
    filled: true,
    fillColor: const Color(0xFF1F1536),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
    ),
    ),
    ),
    const SizedBox(height: 16),
    TextField(
    obscureText: true,
    style: const TextStyle(color: Colors.white),
    decoration: InputDecoration(
    labelText: 'Confirm Password',
    labelStyle: const TextStyle(color: Colors.white60),
    filled: true,
    fillColor: const Color(0xFF1F1536),
    border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(12),
    borderSide: BorderSide.none,
    ),
    ),
    ),
    SizedBox(height: screenSize.height * 0.05),
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFF8A2BE2),
    foregroundColor: Colors.white,
    minimumSize: Size(double.infinity, screenSize.height * 0.065),
    shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(35),
    ),
    ),
    onPressed: () {
// Pindah ke skrin kejayaan setelah mendaftar
    Navigator.pushNamed(context, '/success', arguments: 'Akaun anda telah berjaya dicipta!');
    },
    child: const Text(
    'Sign Up',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    ),
    ),
    ],
    ),
    ),
    ),
    ),
    );
  }
}