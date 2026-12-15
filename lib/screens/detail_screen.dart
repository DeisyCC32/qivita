
import 'package:flutter/material.dart';
import 'package:qivita/models/medicine.dart';

class DetailScreen extends StatelessWidget {
  final Medicine medicine;

  const DetailScreen({
    super.key,
    required this.medicine,
  });

  static const Color primaryColor = Color(0xFF263B32);
  static const Color accentColor = Color(0xFF477C65);
  static const Color backgroundColor = Color(0xFFF8F7F2);

  String formatPrice(int price) {
    final value = price.toString();
    final buffer = StringBuffer();

    for (int i = 0; i < value.length; i++) {
      buffer.write(value[i]);

      final remaining = value.length - i - 1;

      if (remaining > 0 && remaining % 3 == 0) {
        buffer.write('.');
      }
    }

    return 'Rp$buffer';
  }

  String getPriceText() {
    if (medicine.minPrice != null &&
        medicine.maxPrice != null) {
      if (medicine.minPrice == medicine.maxPrice) {
        return formatPrice(medicine.minPrice!);
      }

      return '${formatPrice(medicine.minPrice!)} - '
          '${formatPrice(medicine.maxPrice!)}';
    }

    if (medicine.minPrice != null) {
      return 'Mulai ${formatPrice(medicine.minPrice!)}';
    }

    if (medicine.maxPrice != null) {
      return 'Hingga ${formatPrice(medicine.maxPrice!)}';
    }

    return 'Belum tersedia';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Detail Produk',
          style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: primaryColor,
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRODUCT IMAGE
            Container(
              width: double.infinity,
              height: 260,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: medicine.image != null &&
                      medicine.image!.isNotEmpty
                  ? Image.asset(
                      medicine.image!,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image_outlined,
                          size: 60,
                          color: Colors.grey,
                        );
                      },
                    )
                  : const Icon(
                      Icons.medication_outlined,
                      size: 70,
                      color: accentColor,
                    ),
            ),

            const SizedBox(height: 22),

            // PRODUCT NAME
            Text(
              medicine.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),

              decoration: BoxDecoration(
                color: const Color(0xFFE6EFE8),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Text(
                medicine.type,
                style: const TextStyle(
                  color: accentColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 22),

            // PRICE
            _buildPriceCard(),

            const SizedBox(height: 24),

            // PRODUCT INFORMATION
            _buildSection(
              title: 'Manfaat Produk',
              icon: Icons.spa_outlined,
              content: medicine.benefits,
            ),

            _buildSection(
              title: 'Komposisi',
              icon: Icons.science_outlined,
              content: medicine.ingredients,
            ),

            _buildSection(
              title: 'Cara Penggunaan',
              icon: Icons.medication_outlined,
              content: medicine.usage,
            ),

            _buildSection(
              title: 'Peringatan Penggunaan',
              icon: Icons.warning_amber_rounded,
              content: medicine.warnings,
              warning: true,
            ),

            const SizedBox(height: 10),

            // PRODUCT LEGAL INFORMATION
            const Text(
              'Informasi Legalitas',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 14),

            _buildInfoRow(
              icon: Icons.verified_outlined,
              title: 'Nomor BPOM',
              value: medicine.bpomNumber ?? 'Belum tersedia',
            ),

            _buildInfoRow(
              icon: Icons.fact_check_outlined,
              title: 'Status BPOM',
              value: medicine.bpomStatus,
            ),

            _buildInfoRow(
              icon: Icons.verified_user_outlined,
              title: 'Sertifikasi Halal',
              value: medicine.halalStatus,
            ),

            if (medicine.netWeight != null &&
                medicine.netWeight!.isNotEmpty)
              _buildInfoRow(
                icon: Icons.inventory_2_outlined,
                title: 'Isi Kemasan',
                value: medicine.netWeight!,
              ),

            const SizedBox(height: 24),

            // STORE INFORMATION
            const Text(
              'Ketersediaan di Palembang',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 14),

            if (medicine.stores.isEmpty)
              _buildEmptyStore()
            else
              ...medicine.stores.map(
                (store) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFE5EAE6),
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.store_outlined,
                            color: accentColor,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              store.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Text(
                        store.address,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        store.availability,
                        style: const TextStyle(
                          color: accentColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),

                      if (store.minPrice != null ||
                          store.maxPrice != null) ...[
                        const SizedBox(height: 8),

                        Text(
                          'Harga: ${store.minPrice != null ? formatPrice(store.minPrice!) : '-'}'
                          ' - '
                          '${store.maxPrice != null ? formatPrice(store.maxPrice!) : '-'}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // VERIFICATION NOTE
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(
                color: const Color(0xFFE6EFE8),
                borderRadius: BorderRadius.circular(14),
              ),

              child: Text(
                medicine.verificationNote,
                style: const TextStyle(
                  color: Color(0xFF52665B),
                  fontSize: 12,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Informasi dalam katalog ini bertujuan untuk '
              'edukasi. Bukan pengganti diagnosis atau '
              'anjuran pengobatan dari tenaga kesehatan. '
              'Selalu periksa petunjuk pada kemasan produk.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFFE6EFE8),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Perkiraan Harga',
            style: TextStyle(
              color: Color(0xFF52665B),
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            getPriceText(),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),

          if (medicine.priceNote != null &&
              medicine.priceNote!.isNotEmpty) ...[
            const SizedBox(height: 8),

            Text(
              medicine.priceNote!,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF52665B),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required String? content,
    bool warning = false,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: warning
            ? const Color(0xFFFFF3E7)
            : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: warning
              ? const Color(0xFFFFDFC0)
              : const Color(0xFFE5EAE6),
        ),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: warning ? Colors.deepOrange : accentColor,
                size: 22,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            content == null || content.trim().isEmpty
                ? 'Informasi belum tersedia.'
                : content,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Color(0xFF52665B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE5EAE6),
          ),
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: accentColor,
            size: 21,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    color: primaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStore() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),

      child: const Column(
        children: [
          Icon(
            Icons.store_mall_directory_outlined,
            size: 36,
            color: Colors.grey,
          ),

          SizedBox(height: 10),

          Text(
            'Informasi toko belum tersedia.',
            style: TextStyle(
              color: Colors.black54,
            ),
          ),

          SizedBox(height: 5),

          Text(
            'Silakan konfirmasi ketersediaan produk '
            'kepada toko terkait.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.black45,
            ),
          ),
        ],
      ),
    );
  }
}
