class QuestModel {
  final int id;
  final String title;
  final String rank;
  final String reward;
  final String imageUrl;
  final String desc;
  final String location;
  final String difficulty;
  final int rewardGold;
  bool isTaken;

  QuestModel({
    required this.id,
    required this.title,
    required this.rank,
    required this.reward,
    required this.imageUrl,
    required this.desc,
    required this.location,
    required this.difficulty,
    required this.rewardGold,
    this.isTaken = false,
  });
}
