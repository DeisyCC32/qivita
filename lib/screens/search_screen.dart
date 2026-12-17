
import 'package:flutter/material.dart';
import 'package:qivita/data/medicine_data.dart';
import 'package:qivita/models/medicine.dart';
import 'package:qivita/screens/detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController =
      TextEditingController();

  List<Medicine> searchResults = [];

  void searchMedicine(String query) {
    setState(() {
      if (query.trim().isEmpty) {
        searchResults = [];
      } else {
        searchResults = medicineList.where((medicine) {
          return medicine.name
                  .toLowerCase()
                  .contains(query.toLowerCase()) ||
              medicine.type
                  .toLowerCase()
                  .contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pencarian',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SEARCH FIELD
              TextField(
                controller: searchController,
                onChanged: searchMedicine,

                decoration: InputDecoration(
                  hintText: 'Cari nama atau jenis produk...',
                  prefixIcon: const Icon(
                    Icons.search,
                    color: Color(0xFF477C65),
                  ),

                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            searchController.clear();
                            searchMedicine('');
                          },
                        )
                      : null,

                  filled: true,
                  fillColor: const Color(0xFFF5F7F4),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // SEARCH RESULT
              if (searchController.text.isEmpty) ...[
                const Text(
                  'Cari Produk',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263B32),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Masukkan nama atau jenis obat tradisional '
                  'Cina yang ingin kamu cari.',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
              ] else if (searchResults.isEmpty) ...[
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 55,
                          color: Colors.grey,
                        ),

                        SizedBox(height: 12),

                        Text(
                          'Produk tidak ditemukan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 6),

                        Text(
                          'Coba gunakan kata kunci lain.',
                          style: TextStyle(
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                Text(
                  'Hasil Pencarian (${searchResults.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF263B32),
                  ),
                ),

                const SizedBox(height: 14),

                Expanded(
                  child: ListView.builder(
                    itemCount: searchResults.length,

                    itemBuilder: (context, index) {
                      final medicine = searchResults[index];

                      return Card(
                        elevation: 0,
                        color: Colors.white,

                        margin: const EdgeInsets.only(
                          bottom: 12,
                        ),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: const BorderSide(
                            color: Color(0xFFE5EAE6),
                          ),
                        ),

                        child: ListTile(
                          contentPadding:
                              const EdgeInsets.all(10),

                          leading: Container(
                            width: 55,
                            height: 55,

                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F7F4),
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),

                            child: medicine.image != null &&
                                    medicine.image!.isNotEmpty
                                ? ClipRRect(
                                    borderRadius:
                                        BorderRadius.circular(10),

                                    child: Image.asset(
                                      medicine.image!,
                                      fit: BoxFit.contain,

                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return const Icon(
                                          Icons.medication_outlined,
                                          color: Color(0xFF477C65),
                                        );
                                      },
                                    ),
                                  )
                                : const Icon(
                                    Icons.medication_outlined,
                                    color: Color(0xFF477C65),
                                  ),
                          ),

                          title: Text(
                            medicine.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF263B32),
                            ),
                          ),

                          subtitle: Padding(
                            padding: const EdgeInsets.only(
                              top: 5,
                            ),
                            child: Text(medicine.type),
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                            color: Color(0xFF477C65),
                          ),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    DetailScreen(
                                  medicine: medicine,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
