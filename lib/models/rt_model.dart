class RTModel {
  final String id;
  final String namaRt;
  final String ketuaRt;
  final String phone;
  final String status;

  RTModel({
    required this.id,
    required this.namaRt,
    required this.ketuaRt,
    required this.phone,
    required this.status,
  });

  RTModel copyWith({
    String? id,
    String? namaRt,
    String? ketuaRt,
    String? phone,
    String? status,
  }) {
    return RTModel(
      id: id ?? this.id,
      namaRt: namaRt ?? this.namaRt,
      ketuaRt: ketuaRt ?? this.ketuaRt,
      phone: phone ?? this.phone,
      status: status ?? this.status,
    );
  }
}
