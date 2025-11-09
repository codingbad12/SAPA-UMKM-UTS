import '../models/models.dart';

class MockServices {
  static List<Training> getTrainings() {
    return [
      Training(
        id: '1',
        title: 'Pemasaran Digital untuk UMKM',
        shortDesc: 'Pelajari cara mempromosikan produk melalui media sosial dan platform digital',
        imageUrl: 'assets/images/DIGMARK.webp',
        description: 'Pelatihan ini akan membimbing Anda dalam memahami konsep dasar pemasaran digital khusus untuk UMKM. Topik yang dibahas meliputi strategi konten media sosial, iklan berbayar, SEO dasar, dan analisis performa pemasaran. Cocok untuk pemilik usaha yang ingin memperluas jangkauan pasar secara online.',
        duration: '2 jam',
        level: 'Pemula',
      ),
      Training(
        id: '2',
        title: 'Manajemen Keuangan UMKM',
        shortDesc: 'Konsep dasar pengelolaan keuangan usaha kecil dan menengah',
        imageUrl: 'assets/images/MonMang.jpg',
        description: 'Pelajari cara mengelola keuangan usaha dengan sistematis dan profesional. Materi mencakup pembukuan sederhana, manajemen arus kas, perencanaan anggaran, dan strategi pengembangan keuangan untuk pertumbuhan usaha.',
        duration: '1.5 jam',
        level: 'Pemula',
      ),
      Training(
        id: '3',
        title: 'E-Commerce untuk Pemula',
        shortDesc: 'Panduan lengkap menjual produk secara online',
        imageUrl: 'assets/images/ECommerc.jpg',
        description: 'Panduan komprehensif untuk memulai bisnis e-commerce. Membahas pemilihan platform, pengaturan toko online, manajemen produk, proses transaksi, dan strategi pengembangan bisnis digital.',
        duration: '3 jam',
        level: 'Menengah',
      ),
      Training(
        id: '4',
        title: 'Branding dan Identitas Visual',
        shortDesc: 'Cara membuat brand yang kuat dan menarik pelanggan',
        imageUrl: 'assets/images/Branding.png',
        description: 'Pelajari seni membangun brand yang kuat dan memorable. Topik meliputi positioning brand, desain identitas visual, storytelling, dan strategi komunikasi brand yang efektif untuk UMKM.',
        duration: '2.5 jam',
        level: 'Menengah',
      ),
    ];
  }

  static List<Faq> getFaqs() {
    return [
      Faq(
        id: '1',
        question: 'Bagaimana cara mendaftar sebagai UMKM di platform ini?',
        answer: 'Untuk mendaftar, klik tombol "Daftar" di halaman login, kemudian isi formulir pendaftaran dengan data lengkap UMKM Anda. Setelah verifikasi, akun Anda akan aktif.',
      ),
      Faq(
        id: '2',
        question: 'Bagaimana cara menambahkan produk ke marketplace?',
        answer: 'Masuk ke halaman Marketplace, klik tombol "Tambah" di pojok kanan atas, lalu isi detail produk seperti nama, harga, stok, kategori, dan deskripsi. Tambahkan foto produk untuk meningkatkan daya tarik.',
      ),
      Faq(
        id: '3',
        question: 'Apakah ada biaya untuk menggunakan platform ini?',
        answer: 'Platform ini gratis untuk digunakan. Tidak ada biaya pendaftaran atau komisi penjualan. Kami berkomitmen mendukung UMKM tanpa biaya tersembunyi.',
      ),
      Faq(
        id: '4',
        question: 'Bagaimana cara mengikuti pelatihan?',
        answer: 'Kunjungi halaman Pelatihan, pilih materi yang ingin Anda pelajari, lalu klik untuk mulai. Materi tersedia dalam bentuk video, artikel, dan panduan interaktif.',
      ),
      Faq(
        id: '5',
        question: 'Bagaimana cara mengedit profil UMKM?',
        answer: 'Masuk ke halaman Profil UMKM, klik tombol "Edit Profil", lalu ubah informasi yang ingin diperbarui seperti nama usaha, kategori, alamat, dan kontak.',
      ),
      Faq(
        id: '6',
        question: 'Bagaimana cara menghubungi customer service?',
        answer: 'Anda dapat menghubungi customer service melalui tombol "Hubungi Support" di halaman dashboard, atau melalui email support@sapaumkm.id. Kami siap membantu selama jam kerja.',
      ),
    ];
  }

  static List<GovernmentProgram> getGovernmentPrograms() {
    return [
      GovernmentProgram(
        id: '1',
        type: ProgramType.kur,
        title: 'Kredit Usaha Rakyat (KUR)',
        description: 'Program kredit dengan bunga rendah untuk mendukung pengembangan usaha mikro, kecil, dan menengah. Maksimal pinjaman hingga Rp 500 juta dengan jangka waktu hingga 5 tahun.',
        status: ProgramStatus.available,
        requirements: {
          'Usaha aktif minimal 6 bulan': 'Wajib',
          'Memiliki NIB': 'Wajib',
          'Laporan keuangan sederhana': 'Wajib',
          'Jaminan sesuai ketentuan bank': 'Wajib',
        },
      ),
      GovernmentProgram(
        id: '2',
        type: ProgramType.umi,
        title: 'Pembiayaan Ultra Mikro (UMi)',
        description: 'Program pembiayaan khusus untuk usaha ultra mikro dengan proses yang lebih mudah dan cepat. Cocok untuk usaha dengan omset kecil yang membutuhkan modal kerja.',
        status: ProgramStatus.available,
        requirements: {
          'Usaha aktif minimal 3 bulan': 'Wajib',
          'Omset maksimal Rp 300 juta/tahun': 'Wajib',
          'KTP pemilik usaha': 'Wajib',
        },
      ),
      GovernmentProgram(
        id: '3',
        type: ProgramType.lpdb,
        title: 'LPDB - Dana Bergulir',
        description: 'Dana bergulir dari Lembaga Pengelola Dana Bergulir untuk mendukung pengembangan usaha. Dana dapat digunakan untuk modal kerja, investasi, atau pengembangan usaha.',
        status: ProgramStatus.available,
        requirements: {
          'Usaha terdaftar di KemenKopUKM': 'Wajib',
          'Memiliki proposal usaha': 'Wajib',
          'Laporan keuangan': 'Wajib',
        },
      ),
      GovernmentProgram(
        id: '4',
        type: ProgramType.inkubasi,
        title: 'Program Inkubasi Bisnis',
        description: 'Program bimbingan dan pendampingan untuk pengembangan usaha. Mencakup pelatihan manajemen, akses pasar, dan pendampingan bisnis selama 6-12 bulan.',
        status: ProgramStatus.available,
        requirements: {
          'Usaha baru atau berkembang': 'Wajib',
          'Komitmen mengikuti program': 'Wajib',
          'Proposal bisnis': 'Wajib',
        },
      ),
      GovernmentProgram(
        id: '5',
        type: ProgramType.kur,
        title: 'KUR - Sektor Pertanian',
        description: 'Kredit Usaha Rakyat khusus untuk sektor pertanian dengan bunga lebih rendah dan jangka waktu lebih panjang.',
        status: ProgramStatus.registered,
        registrationDate: DateTime(2024, 3, 15),
        applicationNumber: 'KUR-2024-001234',
      ),
    ];
  }

  static List<ELearningModule> getELearningModules(String trainingId) {
    return [
      ELearningModule(
        id: '1',
        title: 'Pengenalan Konsep Dasar',
        description: 'Memahami konsep dasar dan fundamental dari topik pelatihan',
        content: 'Dalam modul ini, Anda akan mempelajari konsep dasar yang menjadi fondasi untuk memahami materi selanjutnya. Materi mencakup definisi, sejarah, dan pentingnya topik ini dalam konteks UMKM.',
        duration: '30 menit',
        level: 'Pemula',
        resources: ['https://example.com/resource1.pdf'],
        isCompleted: false,
      ),
      ELearningModule(
        id: '2',
        title: 'Implementasi Praktis',
        description: 'Menerapkan konsep yang telah dipelajari dalam praktik nyata',
        content: 'Modul ini akan membimbing Anda dalam mengimplementasikan konsep yang telah dipelajari. Dilengkapi dengan contoh kasus dan langkah-langkah praktis yang dapat langsung diterapkan.',
        duration: '45 menit',
        level: 'Menengah',
        resources: ['https://example.com/resource2.pdf', 'https://example.com/video.mp4'],
        isCompleted: false,
      ),
      ELearningModule(
        id: '3',
        title: 'Optimasi dan Pengembangan',
        description: 'Teknik optimasi dan strategi pengembangan lebih lanjut',
        content: 'Pelajari teknik-teknik optimasi dan strategi pengembangan untuk meningkatkan hasil yang telah dicapai. Modul ini mencakup best practices dan tips dari praktisi berpengalaman.',
        duration: '40 menit',
        level: 'Menengah',
        isCompleted: false,
      ),
    ];
  }

  static List<CommunityTraining> getCommunityTrainings() {
    return [
      CommunityTraining(
        id: '1',
        title: 'Workshop Digital Marketing untuk UMKM',
        description: 'Pelatihan intensif tentang strategi digital marketing untuk meningkatkan penjualan online. Materi meliputi social media marketing, content creation, dan analitik.',
        organizer: 'Komunitas UMKM Digital',
        startDate: DateTime(2024, 4, 15),
        endDate: DateTime(2024, 4, 16),
        location: 'Jakarta Convention Center',
        isRegistered: false,
      ),
      CommunityTraining(
        id: '2',
        title: 'Pelatihan Manajemen Keuangan UMKM',
        description: 'Pelatihan tentang pengelolaan keuangan usaha yang efektif dan efisien. Cocok untuk pemilik usaha yang ingin meningkatkan kemampuan manajemen keuangan.',
        organizer: 'Asosiasi UMKM Indonesia',
        startDate: DateTime(2024, 5, 1),
        endDate: DateTime(2024, 5, 1),
        location: 'Bandung',
        isRegistered: true,
      ),
      CommunityTraining(
        id: '3',
        title: 'Seminar Ekspor untuk Produk Lokal',
        description: 'Pelajari cara mengekspor produk lokal ke pasar internasional. Dibahas prosedur, dokumen, dan strategi ekspor.',
        organizer: 'KADIN Indonesia',
        startDate: DateTime(2024, 5, 20),
        endDate: DateTime(2024, 5, 21),
        location: 'Surabaya',
        isRegistered: false,
      ),
    ];
  }

  static List<ForumPost> getForumPosts() {
    return [
      ForumPost(
        id: '1',
        authorId: 'user1',
        authorName: 'Budi Santoso',
        title: 'Tips Meningkatkan Penjualan Online',
        content: 'Halo semua, saya ingin berbagi pengalaman tentang cara meningkatkan penjualan online. Beberapa strategi yang sudah saya coba dan berhasil adalah...',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        comments: [
          ForumComment(
            id: 'c1',
            postId: '1',
            authorId: 'user2',
            authorName: 'Siti Nurhaliza',
            content: 'Terima kasih sharingnya, sangat membantu!',
            createdAt: DateTime.now().subtract(const Duration(hours: 1)),
          ),
        ],
        likes: 15,
      ),
      ForumPost(
        id: '2',
        authorId: 'user3',
        authorName: 'Ahmad Fauzi',
        title: 'Cara Mendapatkan Sertifikasi Halal',
        content: 'Ada yang tahu proses mendapatkan sertifikasi halal? Saya ingin mengajukan untuk produk makanan yang saya produksi.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        comments: [
          ForumComment(
            id: 'c2',
            postId: '2',
            authorId: 'user4',
            authorName: 'Maya Sari',
            content: 'Saya sudah pernah mengajukan, prosesnya cukup panjang tapi worth it. Bisa saya bantu jelaskan.',
            createdAt: DateTime.now().subtract(const Duration(hours: 12)),
          ),
        ],
        likes: 8,
      ),
      ForumPost(
        id: '3',
        authorId: 'user5',
        authorName: 'Rina Wati',
        title: 'Rekomendasi Platform E-Commerce',
        content: 'Saya baru mulai jualan online, ada yang bisa rekomendasikan platform e-commerce yang cocok untuk UMKM?',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        likes: 12,
      ),
    ];
  }

  static List<ActivityReport> getActivityReports() {
    return [
      ActivityReport(
        id: '1',
        usahaId: '1',
        title: 'Laporan Bulanan Januari 2024',
        description: 'Laporan perkembangan usaha selama bulan Januari 2024. Peningkatan omset sebesar 15% dibandingkan bulan sebelumnya. Penambahan 2 produk baru dan perluasan ke pasar online.',
        reportDate: DateTime(2024, 1, 31),
        status: 'reviewed',
        attachments: ['laporan_januari.pdf'],
      ),
      ActivityReport(
        id: '2',
        usahaId: '1',
        title: 'Laporan Bulanan Februari 2024',
        description: 'Laporan perkembangan usaha bulan Februari. Fokus pada peningkatan kualitas produk dan pelatihan karyawan.',
        reportDate: DateTime(2024, 2, 29),
        status: 'submitted',
      ),
    ];
  }

  static List<Usaha> getUsahaList() {
    return [
      Usaha(
        id: '1',
        name: 'Kanting Bu Dewi',
        category: 'Kuliner',
        status: UsahaStatus.aktif,
        imageUrl: 'assets/images/KantinBu.jpg',
        nib: '1234567890123',
        fullAddress: 'Jl. Mawar No. 15, RT 02/RW 05, Kelurahan Sukajadi',
        city: 'Bandung',
        province: 'Jawa Barat',
        postalCode: '40162',
        phone: '+6281234567890',
        email: 'warungebusari@gmail.com',
        website: null,
        description: 'Warung makan tradisional dengan menu masakan Padang autentik dan cita rasa yang sudah turun temurun dari keluarga.',
        registrationDate: DateTime(2025, 11, 4),
      ),
      Usaha(
        id: '2',
        name: 'Blazer Pria Casual',
        category: 'Fashion',
        status: UsahaStatus.aktif,
        imageUrl: 'assets/images/Blazer.jpg',
        nib: '2345678901234',
        fullAddress: 'Jl. Malioboro No. 123, Kelurahan Gedongtengen',
        city: 'Yogyakarta',
        province: 'DI Yogyakarta',
        postalCode: '55271',
        phone: '+6281234567891',
        email: 'batiknusantara@yahoo.com',
        website: 'https://blazerjas.com',
        description: 'Produksi dan penjualan batik tradisional dengan motif khas nusantara. Kualitas premium dengan pewarna alami.',
        registrationDate: DateTime(2025, 11, 4),
      ),
      Usaha(
        id: '3',
        name: 'Kerajinan Tangan Maju Jaya',
        category: 'Kerajinan',
        status: UsahaStatus.aktif,
        imageUrl: 'assets/images/Kerajinan.jpg',
        nib: '3456789012345',
        fullAddress: 'Jl. Raya Bogor No. 45, Kecamatan Sukmajaya',
        city: 'Depok',
        province: 'Jawa Barat',
        postalCode: '16412',
        phone: '+6281234567892',
        email: 'majujaya@gmail.com',
        website: null,
        description: 'Produksi kerajinan tangan dari bahan daur ulang dan lokal. Menjual berbagai produk kerajinan unik dan ramah lingkungan.',
        registrationDate: DateTime(2025, 10, 28),
      ),
      Usaha(
        id: '4',
        name: 'Toko Roti Segar',
        category: 'Kuliner',
        status: UsahaStatus.aktif,
        imageUrl: 'assets/images/Roti.webp',
        nib: '4567890123456',
        fullAddress: 'Jl. Sudirman No. 78, Kelurahan Menteng',
        city: 'Jakarta Pusat',
        province: 'DKI Jakarta',
        postalCode: '10310',
        phone: '+6281234567893',
        email: 'rotisegar@gmail.com',
        website: null,
        description: 'Toko roti dan kue tradisional dengan resep keluarga. Menggunakan bahan-bahan berkualitas tinggi.',
        registrationDate: DateTime(2025, 10, 25),
      ),
      Usaha(
        id: '5',
        name: 'Bengkel Sejahtera',
        category: 'Jasa',
        status: UsahaStatus.aktif,
        imageUrl: 'assets/images/Bengkel.webp',
        nib: '5678901234567',
        fullAddress: 'Jl. Gatot Subroto No. 12, Kecamatan Cimahi Utara',
        city: 'Cimahi',
        province: 'Jawa Barat',
        postalCode: '40513',
        phone: '+6281234567894',
        email: 'bengkel.sejahtera@gmail.com',
        website: null,
        description: 'Bengkel motor dan mobil dengan teknisi berpengalaman. Melayani perbaikan, servis rutin, dan penjualan sparepart.',
        registrationDate: DateTime(2025, 11, 1),
      ),
    ];
  }
}

