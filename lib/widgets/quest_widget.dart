import 'package:flutter/material.dart';
import '../models/quest_model.dart';
import '../pages/detail_quest_page.dart';

class QuestWidget extends StatefulWidget {
  final QuestModel quest;
  final VoidCallback onUpdate;

  const QuestWidget({super.key, required this.quest, required this.onUpdate});

  @override
  State<QuestWidget> createState() => _QuestWidgetState();
}

class _QuestWidgetState extends State<QuestWidget> {
  Color _rankColor(String rank) {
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
    final quest = widget.quest;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailQuestPage(
              quest: quest,
              onTakeQuest: () => setState(() {}),
            ),
          ),
        ).then((_) => widget.onUpdate());
      },
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.purpleAccent.withAlpha(50)),
        ),
        child: Row(
          children: [
            // Status icon
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: quest.isTaken ? Colors.green.withAlpha(40) : Colors.white.withAlpha(20),
                border: Border.all(
                  color: quest.isTaken ? Colors.greenAccent : Colors.white30,
                  width: 2,
                ),
              ),
              child: Icon(
                quest.isTaken ? Icons.check : Icons.circle_outlined,
                color: quest.isTaken ? Colors.greenAccent : Colors.white54,
                size: 18,
              ),
            ),
            const SizedBox(width: 10),

            // Quest image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                quest.imageUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 56, height: 56,
                  color: Colors.purple.shade800,
                  child: const Icon(Icons.image_not_supported, color: Colors.white38),
                ),
              ),
            ),
            const SizedBox(width: 12),

            // Title & Rank
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(quest.title,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: _rankColor(quest.rank).withAlpha(50),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: _rankColor(quest.rank).withAlpha(150)),
                        ),
                        child: Text('Rank ${quest.rank}',
                            style: TextStyle(color: _rankColor(quest.rank), fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Text(quest.rewardGold.toString() + ' Gold',
                          style: const TextStyle(color: Colors.amber, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.white38),
          ],
        ),
      ),
    );
  }
}
