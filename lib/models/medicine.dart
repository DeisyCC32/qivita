
class Medicine {
  final String id;
  final String name;

  // Lokasi gambar di folder assets.
  // Boleh null jika gambar belum tersedia.
  final String? image;

  // Data opsional, tidak boleh diisi dengan perkiraan.
  final double? rating;
  final int? minPrice;
  final int? maxPrice;

  final String? benefits;
  final String? ingredients;
  final String? usage;
  final String? warnings;
  final String? netWeight;

  final String? bpomNumber;
  final String halalStatus;

  // Toko hanya dimasukkan setelah keberadaan produk dikonfirmasi.
  final List<MedicineStore> stores;

  // Sumber yang digunakan untuk memverifikasi informasi produk.
  final List<String> sourceUrls;
  final DateTime? lastVerified;

  const Medicine({
    required this.id,
    required this.name,
    this.image,
    this.rating,
    this.minPrice,
    this.maxPrice,
    this.benefits,
    this.ingredients,
    this.usage,
    this.warnings,
    this.netWeight,
    this.bpomNumber,
    this.halalStatus = 'Belum diverifikasi',
    this.stores = const [],
    this.sourceUrls = const [],
    this.lastVerified,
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
