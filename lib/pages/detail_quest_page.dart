import 'package:flutter/material.dart';
import '../models/quest_model.dart';

class DetailQuestPage extends StatefulWidget {
  final QuestModel quest;
  final VoidCallback onTakeQuest;

  const DetailQuestPage({super.key, required this.quest, required this.onTakeQuest});

  @override
  State<DetailQuestPage> createState() => _DetailQuestPageState();
}

class _DetailQuestPageState extends State<DetailQuestPage> {
  late bool _isTaken;

  @override
  void initState() {
    super.initState();
    _isTaken = widget.quest.isTaken;
  }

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
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0D0D2B), Color(0xFF1A0A3D), Color(0xFF2D0060)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Hero Image + AppBar overlay
            Stack(
              children: [
                SizedBox(
                  height: 260,
                  width: double.infinity,
                  child: Image.network(quest.imageUrl, fit: BoxFit.cover),
                ),
                Container(
                  height: 260,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black.withAlpha(200)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                SafeArea(
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      Container(
                        margin: const EdgeInsets.only(right: 16),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: _rankColor(quest.rank).withAlpha(200),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('RANK ${quest.rank}',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
                      )
                    ],
                  ),
                ),
                Positioned(
                  bottom: 16, left: 20, right: 20,
                  child: Text(quest.title,
                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ),
              ],
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Status taken badge
                    if (_isTaken)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.green.withAlpha(40),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.greenAccent.withAlpha(120)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle, color: Colors.greenAccent, size: 18),
                            SizedBox(width: 8),
                            Text('Quest Sudah Diambil', style: TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),

                    _infoRow(Icons.description_outlined, 'Deskripsi', quest.desc),
                    const SizedBox(height: 16),
                    _infoRow(Icons.location_on_outlined, 'Lokasi', quest.location),
                    const SizedBox(height: 16),
                    _infoRow(Icons.bolt, 'Tingkat Kesulitan', quest.difficulty),
                    const SizedBox(height: 16),
                    _infoRow(Icons.card_giftcard, 'Reward', quest.reward),
                    const SizedBox(height: 16),
                    _infoRow(Icons.monetization_on_outlined, 'Gold', '${quest.rewardGold} Gold'),
                    const SizedBox(height: 32),

                    // Ambil Quest Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isTaken ? Colors.grey.shade700 : Colors.purpleAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          elevation: _isTaken ? 0 : 8,
                          shadowColor: Colors.purpleAccent.withAlpha(100),
                        ),
                        icon: Icon(_isTaken ? Icons.check_circle : Icons.add_task),
                        label: Text(
                          _isTaken ? 'Quest Sudah Diambil' : 'Ambil Quest',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
                        ),
                        onPressed: _isTaken
                            ? null
                            : () {
                                setState(() => _isTaken = true);
                                widget.quest.isTaken = true;
                                widget.onTakeQuest();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Quest "${quest.title}" berhasil diambil!'),
                                    backgroundColor: Colors.green.shade700,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.purpleAccent.withAlpha(40)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.purpleAccent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(color: Colors.purple.shade200, fontSize: 11, letterSpacing: 1)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
