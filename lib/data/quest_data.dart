import '../models/quest_model.dart';

final List<QuestModel> questData = [
  QuestModel(
    id: 1,
    title: 'Selamatkan Desa Ravenmoor',
    rank: 'C',
    reward: 'Pedang Besi + 500 Gold',
    imageUrl: 'https://picsum.photos/id/15/400/300',
    desc:
        'Sebuah desa kecil di ujung hutan sedang diserang gerombolan goblin liar. Bantu penduduk desa mengusir ancaman tersebut sebelum semua hasil panen habis dijarah.',
    location: 'Hutan Barat, Desa Ravenmoor',
    difficulty: 'Mudah',
    rewardGold: 500,
  ),
  QuestModel(
    id: 2,
    title: 'Buru Naga Gunung Api',
    rank: 'A',
    reward: 'Sisik Naga + 5000 Gold',
    imageUrl: 'https://picsum.photos/id/23/400/300',
    desc:
        'Naga api raksasa telah menghancurkan beberapa desa di lereng Gunung Ignar. Raja membutuhkan petualang berani untuk memburu dan menundukkan makhluk tersebut.',
    location: 'Puncak Gunung Ignar',
    difficulty: 'Sangat Sulit',
    rewardGold: 5000,
  ),
  QuestModel(
    id: 3,
    title: 'Temukan Artefak Kuno',
    rank: 'B',
    reward: 'Cincin Mistik + 2000 Gold',
    imageUrl: 'https://picsum.photos/id/42/400/300',
    desc:
        'Seorang arkeolog melaporkan keberadaan artefak kuno di reruntuhan kuil bawah tanah. Jaga dirimu, karena kuil itu dikabarkan dipenuhi jebakan mematikan.',
    location: 'Reruntuhan Kuil Kuno, Gua Selatan',
    difficulty: 'Menengah',
    rewardGold: 2000,
  ),
  QuestModel(
    id: 4,
    title: 'Antar Paket ke Kerajaan Utara',
    rank: 'D',
    reward: '200 Gold',
    imageUrl: 'https://picsum.photos/id/60/400/300',
    desc:
        'Seorang pedagang membutuhkan kurir terpercaya untuk mengantarkan paket penting ke raja di kerajaan utara. Rute perjalanan melewati hutan biasa tanpa bahaya besar.',
    location: 'Rute Kerajaan Utara',
    difficulty: 'Sangat Mudah',
    rewardGold: 200,
  ),
  QuestModel(
    id: 5,
    title: 'Kalahkan Raja Lich',
    rank: 'S',
    reward: 'Jubah Keabadian + 50000 Gold',
    imageUrl: 'https://picsum.photos/id/75/400/300',
    desc:
        'Raja Lich yang abadi telah bangkit kembali dari tidur panjangnya dan berencana menyelimuti dunia dengan kegelapan abadi. Hanya petualang terkuat yang mampu menghadapinya.',
    location: 'Kastil Kegelapan, Tanah Terlarang',
    difficulty: 'Ekstrem',
    rewardGold: 50000,
  ),
  QuestModel(
    id: 6,
    title: 'Kumpulkan Tanaman Obat',
    rank: 'E',
    reward: 'Ramuan Penyembuhan x5 + 100 Gold',
    imageUrl: 'https://picsum.photos/id/82/400/300',
    desc:
        'Apoteker desa membutuhkan beberapa tanaman langka yang hanya tumbuh di tepi Danau Kristal. Tugas ringan namun penting untuk kelangsungan hidup penduduk sekitar.',
    location: 'Tepi Danau Kristal',
    difficulty: 'Sangat Mudah',
    rewardGold: 100,
  ),
];
