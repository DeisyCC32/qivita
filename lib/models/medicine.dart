
class Medicine {
  final String id;
  final String name;
  final String type;
  final String? image;

  // Rating dan harga boleh kosong jika belum tersedia.
  final double? rating;
  final int? minPrice;
  final int? maxPrice;
  final String? priceNote;

  final String? benefits;
  final String? ingredients;
  final String? usage;
  final String? warnings;
  final String? netWeight;

  final String? bpomNumber;
  final String bpomStatus;
  final String halalStatus;

  // Toko referensi. Stok tidak otomatis dianggap tersedia.
  final List<MedicineStore> stores;

  final List<String> sourceUrls;
  final DateTime? lastVerified;
  final String verificationNote;

  const Medicine({
    required this.id,
    required this.name,
    required this.type,
    this.image,
    this.rating,
    this.minPrice,
    this.maxPrice,
    this.priceNote,
    this.benefits,
    this.ingredients,
    this.usage,
    this.warnings,
    this.netWeight,
    this.bpomNumber,
    this.bpomStatus = 'Belum diverifikasi',
    this.halalStatus = 'Belum diverifikasi',
    this.stores = const [],
    this.sourceUrls = const [],
    this.lastVerified,
    this.verificationNote = 'Data awal dari daftar penelitian kelompok.',
  });
}

class MedicineStore {
  final String name;
  final String address;
  final int? minPrice;
  final int? maxPrice;
  final String availability;

  const MedicineStore({
    required this.name,
    required this.address,
    this.minPrice,
    this.maxPrice,
    this.availability = 'Belum dikonfirmasi',
  });
}
