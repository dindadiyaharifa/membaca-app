// book.dart

enum ContentType {
  text,
  pdf,
}

class Book {
  final String name;
  final String image;
  final double rate;
  final int page;
  final String language;
  final String description;
  final ContentType contentType;
  final String content;

  Book({
    required this.name,
    required this.image,
    required this.rate,
    required this.page,
    required this.language,
    required this.description,
    required this.contentType,
    required this.content,
  });
}

List<Book> listBook = [
  Book(
    name: 'Petualangan Menuju Hutan',
    image: 'images/book_petualangan-menuju-hutan.jpg',
    description:
        'Sapi melihat Tupai sedang menangis tersedu-sedu. Rupanya Tupai bermain terlalu jauh dan terlampau lelah untuk kembali. Sapi berniat mengantar Tupai yang malang, tetapi rupanya ada yang mengawasi mereka. Siapakah itu? Perjalanan kembali ke hutan ternyata tidak mudah. Yuk, kita ikuti petualangan mereka.',
    rate: 1.7,
    page: 26,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/petualangan_menjuju_hutan.pdf',
  ),

  Book(
    name: 'Kimo Mari Berteman',
    image: 'images/book_kimo-mari-berteman.png',
    description:
        'Kimo ingin sekali punya teman, tetapi ia selalu merasa malu untuk menyapa lebih dulu. Suatu hari, ia melihat seorang anak baru yang berdiri sendirian dan tampak kebingungan. Kimo pun memberanikan diri mendekat, meski ada beberapa anak lain yang memperhatikan mereka. Berhasilkah Kimo mengajak anak baru itu berteman? Yuk, ikuti kisah Kimo belajar berani dan menemukan arti persahabatan.',
    rate: 3.5,
    page: 24,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/kimo_mari_berteman.pdf',
  ),

  Book(
    name: 'Awan Lalat',
    image: 'images/book_awan-lalat.jpg',
    description:
        'Awan panik saat melihat rumah dan sekitarnya dipenuhi lalat yang beterbangan tanpa henti. Ia mencoba mengusirnya, tetapi lalat-lalat itu justru semakin banyak. Rupanya ada penyebab tersembunyi yang membuat mereka datang bergerombol. Dengan rasa penasaran dan sedikit keberanian, Awan berusaha mencari tahu sumber masalahnya. Berhasilkah Awan mengatasi gangguan lalat tersebut? Yuk, ikuti kisah seru dan penuh pelajaran ini!',
    rate: 3.1,
    page: 28,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/awan_lalat.pdf', // pastikan file pdf benar-benar ada
  ),

  Book(
    name: 'Ramuan Kebun dari Nenek',
    image: 'images/book_ramuan-kebun-dari-nenek.jpg',
    description:
        'Kebun Nenek yang biasanya hijau dan segar tiba-tiba layu dan dipenuhi hama. Awan pun merasa sedih melihat tanaman kesayangan Nenek terancam rusak. Dengan tenang, Nenek menyiapkan ramuan rahasia dari bahan-bahan alami yang ada di dapur dan kebun. Namun, proses membuat ramuan itu membutuhkan kesabaran dan kerja sama. Berhasilkah mereka menyelamatkan kebun tercinta? Yuk, ikuti kisah hangat tentang usaha, pengetahuan, dan cinta terhadap alam ini!',
    rate: 2.5,
    page: 27,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/ramuan_dari_kebun_nenek.pdf',
  ),

  Book(
    name: 'Tari Si Bunga Matahari',
    image: 'images/book_tari-si-bunga-matahari.png',
    description:
        'Tari adalah gadis ceria yang sangat menyukai bunga matahari karena selalu tampak tegak dan menghadap matahari dengan penuh semangat. Suatu hari, Tari merasa sedih dan kehilangan percaya diri saat menghadapi tantangan baru. Namun, ia teringat filosofi bunga matahari yang selalu tumbuh menghadap cahaya. Dengan dukungan orang-orang di sekitarnya, Tari belajar untuk bangkit dan bersinar dengan caranya sendiri. Yuk, ikuti kisah inspiratif Tari dalam menemukan keberanian dan rasa percaya dirinya!',
    rate: 4.0,
    page: 26,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/tari_si_bunga_matahari.pdf',
  ),

  Book(
    name: 'Monster Kasur',
    image: 'images/book_monster-kasur.jpg',
    description:
        'Hasta tak pernah tidur nyenyak. Setiap malam dia harus terbangun karena tubuhnya gatal-gatal. Hingga suatu ketika, Hasta masuk ke Negeri Kasur. Hasta tak percaya. Negeri itu ada di dalam kamar Hasta bahkan di atas tempat tidurnya. Hasta dituntut harus bertanggung jawab atas kerusakan Negeri Kasur. Hasta harus membebaskan Negeri Kasur dari serangan monster Mumut, Mukmuk, Motu, dan Mokus. Monster itu merupakan jelmaan dari kebiasaan Hasta yang tak menjaga kebersihan tempat tidurnya. Bagaimana Hasta bisa mengalahkan monster-monster itu? Bacalah buku ini agar kalian sadar akan kebersihan.',
    rate: 1.3,
    page: 34,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/monster_kasur.pdf', 
  ),
  
  Book(
    name: 'Iiih...Jorok',
    image: 'images/book_ih-jorok.jpg',
    description:
        'Ru sering membuang sampah di laci mejanya. Garagara perbuatan Ru, kelas menjadi tidak nyaman. Meski teman-teman sudah menegurnya, Ru tidak peduli. Hingga suatu hari, sesuatu terjadi di kelas. Kejadian itu membuat Ru jera. Kira-kira apa yang terjadi, ya? Yuk, ikuti kisah Ru di buku ini.',
    rate: 3.4,
    page: 26,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/ih_jorok.pdf', 
  ),

  Book(
    name: 'Ayo, Berayun, Momo!',
    image: 'images/book_ayo-berayun-momo.png',
    description:
        'Buku ini bercerita tentang Momo. Momo adalah siamang penakut. Ia tidak pernah mau berayun. Dulu, Momo pernah hamper terjatuh. Ia takut akan terulang lagi. Namun, seekor anak burung jatuh dari sarangnya. Momo sangat ingin menolonya. Ya, ampun, bagaimana caranya? Haruskah ia memberanikan diri berayun lagi?',
    rate: 5.0,
    page: 24,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/ayo_berayun_momo.pdf', 
  ),

    Book(
    name: 'Odang Pintar',
    image: 'images/book_odang-pintar.png',
    description:
        'Odang, Kulut, dan Iting sama-sama bingung!Mengapa tidak? Odang meluncur mundur, Kulut melaju ke depan,sedangkan Iting berlari ke samping.Bagaimana caranya bisa bergerak ke arah yang sama?Alhasil, Odang mendapat ide sehingga ketiganya bisameluncur satu arah ke tempat yang mereka tuju.',
    rate: 4.3,
    page: 24,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/odang-pinter.pdf', 
  ),

  Book(
    name: 'Ada Monster di Kolam',
    image: 'images/book_ada-monster-di-kolam.png',
    description:
        'Apakah kalian punya kolam di rumah?Bagaimana jika kalian memelihara ikan di kolam,jumlah ikannya makin hari makin berkurang?Kalian tentu panik, bukan? Tentu banyak pertanyaanyang muncul di dalam pikiran.Ke mana ikannya menghilang?Kalian tentu menduga-duga, apakah mati?Apakah dimakan kucing? Ataukah, dimakan burung?Temukan jawabannya di buku ini!',
    rate: 3.8,
    page: 24,
    language: 'Indonesia',
    contentType: ContentType.pdf,
    content: 'assets/pdf/ada_monster_di_kolam.pdf', 
  ),
];