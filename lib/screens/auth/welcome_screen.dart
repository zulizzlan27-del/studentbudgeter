// TODO Implement this library.
import 'package:flutter/material.dart';
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(0.03, -1.00),
            end: Alignment(0.97, 1.00),
            colors: [
              Color(0xFF7F3AA1),
              Color(0xFF0F083B),
              Color(0xFF5416B5),
              Color(0xFF0C0516),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: screenSize.width * 0.08,
                vertical: screenSize.height * 0.03,



            ),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                const Spacer(flex: 2),
            Container(
              width: screenSize.width * 0.4,
              height: screenSize.width * 0.4,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage("https://placehold.co/160x160"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: screenSize.height * 0.04),
            const Text(
              'Welcome !',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: screenSize.height * 0.02),
            const Text(
              'Grow Your Funds, Grow Your Future',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(flex: 3),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0C0516),
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, screenSize.height * 0.065),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
              ),
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: const Text(
                'Sign in',
                style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: screenSize.height * 0.02),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/signup'),
            child: const Text(
              'Sign up',
              style: TextStyle(
                color: Color(0xFF8A2BE2),
                fontSize: 20,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 10),
          ],
        ),
      ),
    ),
    ),
    );
  }
}