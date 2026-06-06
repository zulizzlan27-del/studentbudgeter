// TODO Implement this library.
import 'package:flutter/material.dart';
class SuccessScreen extends StatelessWidget {

  const SuccessScreen({super.key});
  @override
  Widget build(BuildContext context) {
  final screenSize = MediaQuery.of(context).size;
// Menerima mesej dinamik dari skrin sebelum ini (Daftar atau Lupa Kata Laluan)
  final String message = ModalRoute.of(context)?.settings.arguments as String? ??
  'Successfully!';
  return Scaffold(
  backgroundColor: const Color(0xFF0C0516),
  body: SafeArea(
  child: Padding(
  padding: EdgeInsets.symmetric(horizontal: screenSize.width * 0.08),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.center,
  children: [
  const Spacer(),
// Ikon Tanda Semak Sukses (Glow Neon / Teal)
  Container(
  width: 100,
  height: 100,
  decoration: const BoxDecoration(
  shape: BoxShape.circle,
  color: Color(0xFF1F1536),
  ),
  child: const Icon(
  Icons.check_circle_outline,
  size: 70,
  color: Color(0xFF00FFFF), // Teal neon dari warna flow figma anda
  ),
  ),
  const SizedBox(height: 30),
  Text(
  message,
  textAlign: TextAlign.center,
  style: const TextStyle(
  color: Colors.white,
  fontSize: 26,
  fontFamily: 'Inter',
  fontWeight: FontWeight.bold,
  ),
  ),
  const Spacer(),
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
// Kembali semula ke skrin log masuk
  Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  },
  child: const Text(
  'Back to Login',
  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  ),
  ),
  const SizedBox(height: 20),
  ],
  ),
  ),
  ),
  );
  }
}