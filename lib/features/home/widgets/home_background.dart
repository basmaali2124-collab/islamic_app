import 'package:flutter/material.dart';

class HomeBackground extends StatelessWidget {
  const HomeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // ─── Gradient ───
          Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.46,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF3D3522), Color(0xFF6B5E3E)],
              ),
            ),
          ),

          // ─── Glow ───
          Positioned(
            right: -40,
            top: -40,
            child: Opacity(
              opacity: 0.10,
              child: Container(
                width: 300,
                height: 300,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Color(0xFFE8C97A), Colors.transparent],
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            right: -40,
            top: MediaQuery.sizeOf(context).height * 0.075, 
            child: Opacity(
              opacity: 0.3,
              child: Image.asset('assets/images/mosque.png', scale: 2.0),
            ),
          ),

       
          Positioned(
            left: 140,
            top: 0,
            child: Opacity(
              opacity: 0.2,
              child: Image.asset('assets/images/lantern.png', scale: 3.2),
            ),
          ),
        ],
      ),
    );
  }
}