import 'package:flutter/material.dart';

import 'login.dart';
import 'register.dart';
import 'services/book_api.dart';

class GetStartScreen extends StatelessWidget {
  const GetStartScreen({super.key, this.api});

  final BookApi? api;

  void _openLogin(BuildContext context) {
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => LoginScreen(api: api)));
  }

  void _openRegister(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => RegisterScreen(api: api)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 254, 238, 224),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(26, 20, 26, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE0F0EA),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      color: Color(0xFF167D76),
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'library',
                    style: TextStyle(
                      color: Color(0xFF182A3A),
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.6,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 34),
              const Text(
                'Your library',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF182A3A),
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.2,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'A little place for all the stories you love.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF71808B),
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              const _BookIllustration(),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => _openRegister(context),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF167D76),
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                child: const Text('Get started'),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account?',
                    style: TextStyle(color: Color(0xFF71808B), fontSize: 14),
                  ),
                  TextButton(
                    onPressed: () => _openLogin(context),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF167D76),
                      textStyle: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    child: const Text('Log in'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookIllustration extends StatelessWidget {
  const _BookIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 230,
            height: 230,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFE8F1EB),
            ),
          ),
          Positioned(
            bottom: 30,
            child: Container(
              width: 238,
              height: 26,
              decoration: BoxDecoration(
                color: const Color(0xFFD8E5DC),
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1F182A3A),
                    blurRadius: 16,
                    offset: Offset(0, 7),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 18,
            top: 59,
            child: Transform.rotate(
              angle: -0.16,
              child: const _IllustratedBook(
                cover: Color(0xFFE2A66F),
                icon: Icons.local_florist_rounded,
                size: 128,
              ),
            ),
          ),
          Positioned(
            right: 18,
            top: 52,
            child: Transform.rotate(
              angle: 0.15,
              child: const _IllustratedBook(
                cover: Color(0xFF7C9C86),
                icon: Icons.nightlight_round,
                size: 128,
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -3),
            child: Transform.rotate(
              angle: -0.025,
              child: const _IllustratedBook(
                cover: Color(0xFF167D76),
                icon: Icons.auto_stories_rounded,
                size: 158,
                height: 208,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IllustratedBook extends StatelessWidget {
  const _IllustratedBook({
    required this.cover,
    required this.icon,
    required this.size,
    this.height = 174,
  });

  final Color cover;
  final IconData icon;
  final double size;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: height,
      child: Stack(
        children: [
          Positioned(
            left: 8,
            right: 0,
            top: 5,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF3EBDD),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x25182A3A),
                    blurRadius: 15,
                    offset: Offset(0, 9),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 12,
            top: 0,
            bottom: 7,
            child: Container(
              decoration: BoxDecoration(
                color: cover,
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  colors: [cover.withValues(alpha: 0.82), cover],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x30182A3A),
                    blurRadius: 11,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: const Color(0xFFE7D8B8), size: size * 0.27),
                  const SizedBox(height: 12),
                  Container(
                    width: size * 0.38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7D8B8).withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: size * 0.25,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE7D8B8).withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 6,
            top: 8,
            bottom: 14,
            child: Container(
              width: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
