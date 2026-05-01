import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final int level;
  final String rank;

  const HeaderWidget({super.key, required this.name, required this.role, required this.level, required this.rank});

  Color get _rankColor {
    switch (rank.toUpperCase()) {
      case 'S': return const Color(0xFFFFD700);
      case 'A': return Colors.redAccent;
      case 'B': return Colors.purpleAccent;
      case 'C': return Colors.blueAccent;
      case 'D': return Colors.greenAccent;
      default:  return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A0B7A), Color(0xFFD72D4E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.purpleAccent.withAlpha(60), blurRadius: 12, spreadRadius: 2)],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 38,
                backgroundColor: Colors.purple.shade800,
                child: Text(name.isNotEmpty ? name[0].toUpperCase() : '?',
                    style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
              ),
              Positioned(
                bottom: -4,
                left: 0, right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(999),
                      color: Colors.redAccent,
                    ),
                    child: Text('Lv.$level',
                        style: const TextStyle(color: Colors.amber, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: Colors.yellowAccent, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                Text(role, style: const TextStyle(color: Color(0xFFFC4902), fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: _rankColor.withAlpha(40),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _rankColor.withAlpha(150), width: 2),
            ),
            child: Text(rank.toUpperCase(),
                style: TextStyle(fontSize: 36, color: _rankColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
