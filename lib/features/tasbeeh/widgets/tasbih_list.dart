import 'package:flutter/material.dart';

class TasbihListWidget extends StatelessWidget {
  final Map<String, int> tasbihs;
  final String currentTasbih;
  final bool isExpanded;
  final ValueChanged<bool> onExpansionChanged;
  final ValueChanged<String> onTap;
  final VoidCallback showAddDialog;

  const TasbihListWidget({
    super.key,
    required this.tasbihs,
    required this.currentTasbih,
    required this.isExpanded,
    required this.onExpansionChanged,
    required this.onTap,
    required this.showAddDialog,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEDE8DC)),
        ),
        child: ExpansionTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          collapsedShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Your Tasbihs',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Color(0xFF1A1A1A),
            ),
          ),
          trailing: GestureDetector(
            onTap: isExpanded ? showAddDialog : null,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: isExpanded
                    ? const Color(0xFF3D3522)
                    : const Color(0xFFF0EBE0),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isExpanded ? Icons.add : Icons.keyboard_arrow_down_rounded,
                size: 18,
                color: isExpanded ? Colors.white : const Color(0xFF3D3522),
              ),
            ),
          ),
          onExpansionChanged: onExpansionChanged,
          children: tasbihs.keys.map((tasbih) {
            final isSelected = tasbih == currentTasbih;
            return GestureDetector(
              onTap: () => onTap(tasbih),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFF3D3522)
                      : const Color(0xFFFBF6EC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      tasbih.length > 30
                          ? '${tasbih.substring(0, 28)}…'
                          : tasbih,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF1A1A1A),
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.white.withValues(alpha:0.2)
                            : const Color(0xFFEDE8DC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${tasbihs[tasbih]}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF3D3522),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: isSelected
                          ? Colors.white60
                          : const Color(0xFFBBAA88),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
