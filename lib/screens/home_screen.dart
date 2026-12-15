
import 'package:flutter/material.dart';
import 'package:qivita/data/medicine_data.dart';
import 'package:qivita/models/medicine.dart';
import 'package:qivita/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Qivita',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              const Text(
                'Discover Traditional Chinese Medicine',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF263B32),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Temukan informasi produk obat tradisional '
                'Cina yang tersedia di Palembang.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 24),

              // WELCOME CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6EFE8),
                  borderRadius: BorderRadius.circular(18),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.spa_outlined,
                      size: 36,
                      color: Color(0xFF477C65),
                    ),

                    SizedBox(height: 12),

                    Text(
                      'Welcome to Qivita',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263B32),
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      'Your guide to traditional Chinese medicine.',
                      style: TextStyle(
                        color: Color(0xFF52665B),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // PRODUCT SECTION
              const Text(
                'Daftar Produk',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                '${medicineList.length} produk tersedia',
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 16),

              // PRODUCT GRID
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount =
                      constraints.maxWidth >= 600 ? 3 : 2;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),

                    itemCount: medicineList.length,

                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 14,
                      mainAxisSpacing: 14,
                      childAspectRatio: 0.72,
                    ),

                    itemBuilder: (context, index) {
                      final medicine = medicineList[index];

                      return MedicineCard(
                        medicine: medicine,
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// PRODUCT CARD
class MedicineCard extends StatelessWidget {
  final Medicine medicine;

  const MedicineCard({
    super.key,
    required this.medicine,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              medicine: medicine,
            ),
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE5EAE6),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRODUCT IMAGE
            Expanded(
              flex: 6,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),

                decoration: const BoxDecoration(
                  color: Color(0xFFF5F7F4),
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),

                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: medicine.image != null &&
                          medicine.image!.isNotEmpty
                      ? Image.asset(
                          medicine.image!,
                          width: double.infinity,
                          fit: BoxFit.contain,
                          errorBuilder:
                              (context, error, stackTrace) {
                            return const Icon(
                              Icons.broken_image_outlined,
                              size: 42,
                              color: Colors.grey,
                            );
                          },
                        )
                      : const Icon(
                          Icons.medication_outlined,
                          size: 42,
                          color: Color(0xFF477C65),
                        ),
                ),
              ),
            ),

            // PRODUCT INFORMATION
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(10),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      medicine.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263B32),
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      medicine.type,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Row(
                      children: [
                        Text(
                          'Lihat detail',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF477C65),
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        SizedBox(width: 4),

                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 13,
                          color: Color(0xFF477C65),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
