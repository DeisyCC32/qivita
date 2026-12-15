import 'package:flutter/material.dart';
import 'package:qivita/models/medicine.dart';

class PriceInfoSection extends StatelessWidget {
  final Medicine medicine;

  const PriceInfoSection({
    super.key,
    required this.medicine,
  });

  // Format angka menjadi Rupiah.
  String formatRupiah(int value) {
    final formatted = value.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );

    return 'Rp$formatted';
  }

  // Menentukan tampilan harga.
  Widget buildPrice() {
    final min = medicine.minPrice;
    final max = medicine.maxPrice;

    if (min != null && max != null) {
      if (min == max) {
        return Text(
          formatRupiah(min),
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF477C65),
          ),
        );
      }

      return Text(
        '${formatRupiah(min)} - ${formatRupiah(max)}',
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Color(0xFF477C65),
        ),
      );
    }

    // Jika harga hanya tersedia dalam bentuk catatan.
    if (medicine.priceNote != null &&
        medicine.priceNote!.isNotEmpty) {
      return Text(
        medicine.priceNote!,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF477C65),
        ),
      );
    }

    return const Text(
      'Harga belum ditemukan',
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasNumericPrice =
        medicine.minPrice != null && medicine.maxPrice != null;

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
          const Row(
            children: [
              Icon(
                Icons.payments_outlined,
                color: Color(0xFF477C65),
                size: 24,
              ),
              SizedBox(width: 10),
              Text(
                'Informasi Harga',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263B32),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          buildPrice(),

          // Keterangan satuan harga, misalnya per botol atau per dus.
          if (hasNumericPrice &&
              medicine.priceNote != null &&
              medicine.priceNote!.isNotEmpty) ...[
            const SizedBox(height: 5),
            Text(
              medicine.priceNote!,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF52665B),
              ),
            ),
          ],

          const SizedBox(height: 10),

          if (medicine.priceStatus != null)
            Text(
              'Status: ${medicine.priceStatus}',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF52665B),
              ),
            ),

          if (medicine.priceSource != null) ...[
            const SizedBox(height: 5),
            Text(
              'Sumber: ${medicine.priceSource}',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF52665B),
              ),
            ),
          ],

          if (medicine.packageQuantity != null) ...[
            const SizedBox(height: 5),
            Text(
              'Isi kemasan: ${medicine.packageQuantity}',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF52665B),
              ),
            ),
          ],

          const SizedBox(height: 12),

          const Divider(color: Color(0xFFB7CFC0)),

          const SizedBox(height: 5),

          const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.info_outline,
                size: 17,
                color: Color(0xFF52665B),
              ),
              SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Harga merupakan referensi dari daftar yang diberikan '
                  'dan dapat berubah sewaktu-waktu. Harga serta satuan '
                  'kemasan perlu dikonfirmasi kepada penjual sebelum membeli.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF52665B),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
