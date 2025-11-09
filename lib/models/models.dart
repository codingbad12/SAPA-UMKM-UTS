// Data Pemilik (Owner Data)
class OwnerData {
  final String nik; // NIK (Nomor Induk Kependudukan) - Wajib
  final String namaLengkap; // Nama Lengkap Pemilik - Wajib
  final String npwp; // NPWP Pribadi - Wajib
  final String alamat; // Alamat Pemilik - Wajib
  
  OwnerData({
    required this.nik,
    required this.namaLengkap,
    required this.npwp,
    required this.alamat,
  });
}

class UmkmProfile {
  final String id;
  final String name;
  final String category;
  final String address;
  final String phone;
  UmkmProfile({required this.id, required this.name, required this.category, required this.address, required this.phone});
  factory UmkmProfile.sample() => UmkmProfile(id: '1', name: 'Toko Kue Contoh', category: 'Makanan', address: 'Jl. Contoh No.1', phone: '081234567890');
}

class Product {
  final String id;
  final String name;
  final String description;
  final int price;
  final int stock;
  final List<String> images;
  Product({required this.id, required this.name, required this.description, required this.price, required this.stock, this.images = const []});
}

class Training {
  final String id;
  final String title;
  final String shortDesc;
  final String imageUrl;
  final String description;
  final String duration;
  final String level;
  
  Training({
    required this.id, 
    required this.title, 
    required this.shortDesc,
    required this.imageUrl,
    required this.description,
    required this.duration,
    required this.level,
  });
}

class Faq {
  final String id;
  final String question;
  final String answer;
  Faq({required this.id, required this.question, required this.answer});
}

enum UsahaStatus { aktif, pending, nonAktif }
enum SkalaUsaha { mikro, kecil }

// Data Usaha (Business Data) - sesuai dokumentasi
class Usaha {
  final String id;
  final String name; // Nama Usaha - Wajib
  final String category; // Sektor Usaha - Wajib
  final UsahaStatus status;
  final String imageUrl;
  final String nib; // NIB - Wajib
  final String fullAddress; // Alamat Lokasi Usaha - Wajib
  final String city;
  final String province;
  final String postalCode;
  final String phone;
  final String email;
  final String? website;
  final String description;
  final DateTime registrationDate;
  
  // Fields baru sesuai dokumentasi
  final String? kodeKbli; // Kode KBLI - Wajib
  final SkalaUsaha? skalaUsaha; // Skala Usaha (Mikro/Kecil) - Wajib
  final int? estimasiModal; // Estimasi Modal Usaha - Wajib
  final OwnerData? ownerData; // Data Pemilik
  
  Usaha({
    required this.id,
    required this.name,
    required this.category,
    required this.status,
    required this.imageUrl,
    required this.nib,
    required this.fullAddress,
    required this.city,
    required this.province,
    required this.postalCode,
    required this.phone,
    required this.email,
    this.website,
    required this.description,
    required this.registrationDate,
    this.kodeKbli,
    this.skalaUsaha,
    this.estimasiModal,
    this.ownerData,
  });

  String get statusText {
    switch (status) {
      case UsahaStatus.aktif:
        return 'Aktif';
      case UsahaStatus.pending:
        return 'Pending';
      case UsahaStatus.nonAktif:
        return 'Non-Aktif';
    }
  }
  
  String get skalaUsahaText {
    switch (skalaUsaha) {
      case SkalaUsaha.mikro:
        return 'Mikro';
      case SkalaUsaha.kecil:
        return 'Kecil';
      case null:
        return '-';
    }
  }
}

// Category A: Layanan Publik & Perizinan
enum PermitType { nib, brand, halal, sni, other }
enum PermitStatus { draft, submitted, inReview, approved, rejected }

class PermitApplication {
  final String id;
  final String usahaId;
  final PermitType type;
  final PermitStatus status;
  final String? permitNumber; // Nomor izin jika sudah disetujui
  final DateTime submissionDate;
  final DateTime? approvalDate;
  final String? notes;
  final Map<String, dynamic>? additionalData; // Data tambahan sesuai jenis izin
  
  PermitApplication({
    required this.id,
    required this.usahaId,
    required this.type,
    required this.status,
    this.permitNumber,
    required this.submissionDate,
    this.approvalDate,
    this.notes,
    this.additionalData,
  });
  
  String get typeText {
    switch (type) {
      case PermitType.nib:
        return 'Izin Usaha (NIB)';
      case PermitType.brand:
        return 'Registrasi Merek';
      case PermitType.halal:
        return 'Sertifikasi Halal';
      case PermitType.sni:
        return 'Sertifikasi SNI';
      case PermitType.other:
        return 'Sertifikasi Lainnya';
    }
  }
  
  String get statusText {
    switch (status) {
      case PermitStatus.draft:
        return 'Draft';
      case PermitStatus.submitted:
        return 'Telah Diajukan';
      case PermitStatus.inReview:
        return 'Dalam Review';
      case PermitStatus.approved:
        return 'Disetujui';
      case PermitStatus.rejected:
        return 'Ditolak';
    }
  }
}

// Category B: Program Pemberdayaan Pemerintah
enum ProgramType { kur, umi, lpdb, inkubasi }
enum ProgramStatus { available, registered, inProcess, approved, rejected }

class GovernmentProgram {
  final String id;
  final ProgramType type;
  final String title;
  final String description;
  final ProgramStatus status;
  final DateTime? registrationDate;
  final String? applicationNumber;
  final Map<String, dynamic>? requirements;
  
  GovernmentProgram({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.status,
    this.registrationDate,
    this.applicationNumber,
    this.requirements,
  });
  
  String get typeText {
    switch (type) {
      case ProgramType.kur:
        return 'KUR (Kredit Usaha Rakyat)';
      case ProgramType.umi:
        return 'UMi (Pembiayaan Ultra Mikro)';
      case ProgramType.lpdb:
        return 'LPDB (Dana Bergulir)';
      case ProgramType.inkubasi:
        return 'Program Inkubasi/Bimbingan';
    }
  }
}

// Category C: Pelaporan & Data Usaha
class ActivityReport {
  final String id;
  final String usahaId;
  final String title;
  final String description;
  final DateTime reportDate;
  final List<String>? attachments;
  final String? status; // submitted, reviewed, etc.
  
  ActivityReport({
    required this.id,
    required this.usahaId,
    required this.title,
    required this.description,
    required this.reportDate,
    this.attachments,
    this.status,
  });
}

// Category D: Komunitas & Jaringan
class ForumPost {
  final String id;
  final String authorId;
  final String authorName;
  final String title;
  final String content;
  final DateTime createdAt;
  final List<ForumComment>? comments;
  final int likes;
  
  ForumPost({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.title,
    required this.content,
    required this.createdAt,
    this.comments,
    this.likes = 0,
  });
}

class ForumComment {
  final String id;
  final String postId;
  final String authorId;
  final String authorName;
  final String content;
  final DateTime createdAt;
  
  ForumComment({
    required this.id,
    required this.postId,
    required this.authorId,
    required this.authorName,
    required this.content,
    required this.createdAt,
  });
}

class CommunityTraining {
  final String id;
  final String title;
  final String description;
  final String organizer;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final bool isRegistered;
  
  CommunityTraining({
    required this.id,
    required this.title,
    required this.description,
    required this.organizer,
    required this.startDate,
    required this.endDate,
    required this.location,
    this.isRegistered = false,
  });
}

// Category E: Peningkatan Kompetensi
class TrainingRegistration {
  final String id;
  final String trainingId;
  final String userId;
  final DateTime registrationDate;
  final String status; // registered, completed, inProgress
  final double? progress; // Progress pembelajaran (0-100)
  
  TrainingRegistration({
    required this.id,
    required this.trainingId,
    required this.userId,
    required this.registrationDate,
    required this.status,
    this.progress,
  });
}

class ELearningModule {
  final String id;
  final String title;
  final String description;
  final String content; // HTML atau markdown content
  final String duration;
  final String level;
  final List<String>? resources; // Link ke resources tambahan
  final bool isCompleted;
  
  ELearningModule({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.duration,
    required this.level,
    this.resources,
    this.isCompleted = false,
  });
}