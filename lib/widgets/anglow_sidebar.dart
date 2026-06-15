import 'package:flutter/material.dart';
import '../theme/anglow_colors.dart';

class AnglowSidebar extends StatelessWidget {
  const AnglowSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: const BoxDecoration(
        color: AnglowColors.sidebar,
        border: Border(right: BorderSide(color: AnglowColors.border, width: 0.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(children: [
            Container(
              width: 34, height: 34,
              decoration: BoxDecoration(color: AnglowColors.purple, borderRadius: BorderRadius.circular(9)),
              child: const Center(child: Text('A', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16))),
            ),
            const SizedBox(width: 10),
            RichText(text: const TextSpan(
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: AnglowColors.textPrimary),
              children: [
                TextSpan(text: 'ang'),
                TextSpan(text: 'low', style: TextStyle(color: AnglowColors.purple)),
              ],
            )),
          ]),
        ),
        const SizedBox(height: 32),
        _navSection('GENERAL'),
        _navItem(Icons.inventory_2_outlined, 'Productos', true),
      ]),
    );
  }

  Widget _navSection(String label) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
    child: Text(label, style: const TextStyle(fontSize: 10, letterSpacing: 1.2, color: AnglowColors.textMuted)),
  );

  Widget _navItem(IconData icon, String label, bool active) => Container(
    decoration: BoxDecoration(
      color: active ? AnglowColors.purpleLight : Colors.transparent,
      border: Border(left: BorderSide(color: active ? AnglowColors.purple : Colors.transparent, width: 2)),
    ),
    child: ListTile(
      dense: true,
      leading: Icon(icon, size: 18, color: active ? AnglowColors.purple : AnglowColors.textMuted),
      title: Text(label, style: TextStyle(
        fontSize: 13,
        color: active ? AnglowColors.purple : AnglowColors.textMuted,
        fontWeight: active ? FontWeight.w500 : FontWeight.normal,
      )),
      onTap: () {},
    ),
  );
}