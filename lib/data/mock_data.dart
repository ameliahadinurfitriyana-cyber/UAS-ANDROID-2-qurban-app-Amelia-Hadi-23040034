import 'package:uuid/uuid.dart';
import '../models/announcement_model.dart';
import '../models/qurban_animal_model.dart';
import '../models/rt_model.dart';
import '../models/transaction_model.dart';
import '../models/user_model.dart';

class MockData {
  static final _uuid = const Uuid();

  static final qurbanAnimals = <QurbanAnimalModel>[
    QurbanAnimalModel(
      id: _uuid.v4(),
      name: 'Kambing',
      price: 3500000,
      description: 'Kambing qurban untuk warga RT.',
    ),
    QurbanAnimalModel(
      id: _uuid.v4(),
      name: 'Domba',
      price: 2500000,
      description: 'Domba qurban ideal untuk target keluarga.',
    ),
    QurbanAnimalModel(
      id: _uuid.v4(),
      name: 'Sapi',
      price: 12000000,
      description: 'Sapi qurban untuk target kolektif RT.',
    ),
  ];

  static final rts = <RTModel>[
    RTModel(
      id: _uuid.v4(),
      namaRt: 'RT 001',
      ketuaRt: 'Pak Jaya',
      phone: '081234567890',
      status: 'Aktif',
    ),
    RTModel(
      id: _uuid.v4(),
      namaRt: 'RT 002',
      ketuaRt: 'Bu Siti',
      phone: '082345678901',
      status: 'Aktif',
    ),
    RTModel(
      id: _uuid.v4(),
      namaRt: 'RT 003',
      ketuaRt: 'Pak Hadi',
      phone: '083456789012',
      status: 'Aktif',
    ),
  ];

  static final users = <UserModel>[
    UserModel(
      id: _uuid.v4(),
      fullName: 'Administrator',
      email: 'admin@qurban.app',
      phone: '081100112233',
      address: 'Kantor RT 001',
      rtId: rts.first.id,
      role: 'admin',
      status: 'Aktif',
      targetAnimalId: qurbanAnimals.first.id,
    ),
    UserModel(
      id: _uuid.v4(),
      fullName: 'Budi Santoso',
      email: 'budi@example.com',
      phone: '081200112233',
      address: 'Jl. Mawar No. 12',
      rtId: rts.first.id,
      role: 'user',
      status: 'Aktif',
      targetAnimalId: qurbanAnimals[0].id,
    ),
    UserModel(
      id: _uuid.v4(),
      fullName: 'Siti Aminah',
      email: 'siti@example.com',
      phone: '081300112233',
      address: 'Jl. Melati No. 7',
      rtId: rts[1].id,
      role: 'user',
      status: 'Aktif',
      targetAnimalId: qurbanAnimals[1].id,
    ),
    UserModel(
      id: _uuid.v4(),
      fullName: 'Andi Pratama',
      email: 'andi@example.com',
      phone: '081400112233',
      address: 'Jl. Dahlia No. 15',
      rtId: rts[2].id,
      role: 'user',
      status: 'Aktif',
      targetAnimalId: qurbanAnimals[2].id,
    ),
  ];

  static final credentials = <String, String>{
    'admin@qurban.app': 'admin123',
    'budi@example.com': 'qurban123',
    'siti@example.com': 'qurban123',
    'andi@example.com': 'qurban123',
  };

  static final transactions = <TransactionModel>[
    TransactionModel(
      id: _uuid.v4(),
      userId: users[1].id,
      amount: 1500000,
      type: 'Setoran',
      description: 'Setoran awal tabungan qurban',
      createdBy: users[0].id,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    TransactionModel(
      id: _uuid.v4(),
      userId: users[1].id,
      amount: 350000,
      type: 'Setoran',
      description: 'Tambahan setoran minggu ini',
      createdBy: users[0].id,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TransactionModel(
      id: _uuid.v4(),
      userId: users[2].id,
      amount: 900000,
      type: 'Setoran',
      description: 'Setoran qurban RT 002',
      createdBy: users[0].id,
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  static final announcements = <AnnouncementModel>[
    AnnouncementModel(
      id: _uuid.v4(),
      title: 'Panitia Qurban RT 001',
      content: 'Pendaftaran hewan qurban dibuka mulai tanggal 1 Ramadan.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    AnnouncementModel(
      id: _uuid.v4(),
      title: 'Saldo Target',
      content: 'Pastikan saldo tabungan mencapai target sebelum H-7 Idul Adha.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  static const defaultTargetAmount = 4500000.0;
}
