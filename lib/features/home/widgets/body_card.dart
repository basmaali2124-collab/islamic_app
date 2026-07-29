import 'package:flutter/material.dart';
import 'package:islamic_app/app_color.dart';

class CardItem {
  final String url;
  final String title;
  final String subtitle;
  final void Function(BuildContext context) onTap;
  final Color accentColor;

  const CardItem({
    required this.url,
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.accentColor,
  });
}

class BodyCard extends StatelessWidget {
  final CardItem item;
  const BodyCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => item.onTap(context),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE8DCC8), width: 1.2),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: item.accentColor.withValues(alpha:0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Image.asset(
                  item.url,
                  scale: 9,
                  color: item.accentColor,
                ),
              ),
            ),

            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: item.accentColor.withValues(alpha:0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: item.accentColor,
                size: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}