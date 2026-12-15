
import 'package:qivita/models/medicine.dart';

// Referensi toko di Palembang.
// Alamat cabang dan stok belum dikonfirmasi.
List<MedicineStore> _storeLeads(List<String> names) {
  return names.map((name) {
    return MedicineStore(
      name: name,
      address: 'Palembang, alamat cabang belum diverifikasi',
      availability: 'Stok belum dikonfirmasi',
    );
  }).toList();
}

// ============================================================
// KATALOG OBAT TRADISIONAL CINA QIVITA
// Total: 15 produk
//
// Catatan:
// 1. Harga merupakan referensi listing, bukan harga resmi.
// 2. Harga dan stok toko Palembang belum dikonfirmasi.
// 3. Informasi medis dan legalitas perlu dicocokkan
//    dengan kemasan serta sumber resmi.
// ============================================================

final List<Medicine> medicineList = [

  // ==========================================================
  // 01. PIEN TZE HUANG
  // ==========================================================
  Medicine(
    id: 'MED001',
    name: 'Pien Tze Huang',
    type: 'Kapsul obat tradisional Tiongkok',
    image: 'assets/images/medicines/PienTzeHuang.jpg',
    packageQuantity: '6 kapsul',

    minPrice: 1674000,
    maxPrice: 1865000,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu memelihara kesehatan fungsi hati, '
        'membantu sirkulasi darah, dan membantu meredakan demam.',
    ingredients:
        'Cow Bezoar, Musk, Panax Notoginseng Radix, Snake Gall.',
    usage:
        'Daftar awal mencantumkan dewasa 3 kali sehari, 2 kapsul. '
        'Dosis harus diperiksa kembali pada kemasan resmi.',
    warnings:
        'Daftar awal menyebut tidak untuk ibu hamil. '
        'Perlu pemeriksaan informasi resmi, terutama untuk anak, '
        'penderita penyakit hati, dan pengguna obat rutin.',

    bpomNumber: 'TI164350341',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan bukti sertifikat halal',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 02. HUANG LIEN SHANG CHING PIEN
  // ==========================================================
  Medicine(
    id: 'MED002',
    name: 'Huang Lien Shang Ching Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/HuangLienShangChingPien.jpg',
    packageQuantity: '20 tablet; tersedia listing dus 12 botol',

    minPrice: 14400,
    maxPrice: 20900,
    priceNote: 'Harga referensi per botol',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meredakan keluhan panas dalam '
        'yang disertai tenggorokan kering.',
    ingredients:
        'Schizonepeta tenuifolia, Ligusticum chuanxiong, '
        'Chrysanthemum morifolium, Scutellaria baicalensis.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak digunakan oleh ibu hamil. '
        'Ibu menyusui, anak-anak, dan penderita penyakit kronis '
        'perlu berkonsultasi dengan tenaga kesehatan.',

    bpomNumber: 'TI164551331',
    bpomStatus: 'Nomor dari daftar awal, kemasan perlu dicocokkan',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 03. HUO HSIANG CHENG CHI PIEN
  // ==========================================================
  Medicine(
    id: 'MED003',
    name: 'Huo Hsiang Cheng Chi Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/HuoHsiangChengChiPien.jpg',
    packageQuantity: '12 botol per dus',

    minPrice: 14400,
    maxPrice: 20900,
    priceNote: 'Harga referensi per botol',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meringankan keluhan pencernaan '
        'seperti mual, muntah, dan sakit perut.',
    ingredients:
        'Pogostemon cablin, Poria cocos, Magnolia officinalis, '
        'Areca catechu.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Ibu hamil dan menyusui perlu berkonsultasi terlebih dahulu. '
        'Perhatikan kemungkinan alergi bahan dan kondisi pencernaan.',

    bpomNumber: 'TI164551271',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 04. SHA YAO WAN
  // ==========================================================
  Medicine(
    id: 'MED004',
    name: 'Sha Yao Wan',
    type: 'Pil herbal',
    image: 'assets/images/medicines/ShaYaoWan.jpg',
    packageQuantity: '12 dus kecil per kotak',

    minPrice: 246100,
    maxPrice: 246100,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meredakan keluhan masuk angin '
        'seperti perut kembung, mual, dan meriang.',
    ingredients:
        'Eugenia caryophyllata, Atractylodes macrocephala, '
        'Mentha arvensis, Pogostemon cablin.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 7 pil. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Perlu konsultasi terlebih dahulu jika hamil, menyusui, '
        'memiliki penyakit tertentu, atau mengonsumsi obat rutin. '
        'Jangan diberikan kepada anak tanpa arahan tenaga kesehatan.',

    bpomNumber: 'TI164451321',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus:
        'Diklaim bersertifikat BPJPH dalam daftar awal, '
        'nomor sertifikat belum diverifikasi',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 05. WU CHI PAI FENG WAN
  // ==========================================================
  Medicine(
    id: 'MED005',
    name: 'Wu Chi Pai Feng Wan',
    type: 'Pil herbal tradisional',
    image: 'assets/images/medicines/WuChiPaiFengWan.jpg',
    packageQuantity: 'Jumlah isi belum dipastikan',

    minPrice: 257800,
    maxPrice: 257800,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: secara tradisional digunakan untuk '
        'membantu sirkulasi darah dan memelihara kesehatan tubuh wanita.',
    ingredients:
        'Ayam hitam, Panax ginseng, Astragalus membranaceus, '
        'Paeonia lactiflora, Rehmannia.',
    usage:
        'Daftar awal menyebut 1 kali sehari, 1–2 pil sesuai bentuk sediaan. '
        'Pastikan dosis dan ukuran pil pada kemasan.',
    warnings:
        'Perlu konsultasi sebelum digunakan saat hamil atau menyusui. '
        'Periksa komposisi hewani dan kemungkinan alergi.',

    bpomNumber: 'TI044409951',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus:
        'Diklaim bersertifikat BPJPH dalam daftar awal, '
        'nomor sertifikat belum diverifikasi',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 06. CHING FEI YI HUO PIEN
  // ==========================================================
  Medicine(
    id: 'MED006',
    name: 'Ching Fei Yi Huo Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/ChingFeiYiHuoPien.jpg',
    packageQuantity: 'Jumlah tablet belum diketahui',

    minPrice: 14400,
    maxPrice: 53400,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meredakan keluhan batuk '
        'dan tenggorokan kering.',
    ingredients:
        'Scutellaria baicalensis, Gardenia jasminoides, '
        'Rheum officinale, Peucedanum praeruptorum, Sophora flavescens.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak digunakan oleh ibu hamil, '
        'ibu menyusui, dan anak di bawah 12 tahun.',

    bpomNumber: 'TI164551261',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 07. HSIANG SHA YANG WEI PIEN
  // ==========================================================
  Medicine(
    id: 'MED007',
    name: 'Hsiang Sha Yang Wei Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/HsiangShaYangWeiPien.jpg',
    packageQuantity: 'Jumlah tablet belum diketahui',

    minPrice: 68000,
    maxPrice: 81100,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meringankan keluhan saluran cerna '
        'seperti sakit perut, mual, dan muntah.',
    ingredients:
        'Atractylodis alba, Saussurea lappa, Amomum villosum, '
        'Codonopsis pilosula.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Ibu hamil atau menyusui perlu berkonsultasi sebelum penggunaan. '
        'Keluhan pencernaan berat perlu diperiksa tenaga kesehatan.',

    bpomNumber: 'TI164551281',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 08. LIEN CHIAO PAI TU PIEN
  // ==========================================================
  Medicine(
    id: 'MED008',
    name: 'Lien Chiao Pai Tu Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/LienChiaoPaiTuPien.jpg',
    packageQuantity: 'Jumlah tablet belum diketahui',

    minPrice: 13800,
    maxPrice: 13800,
    priceNote: 'Harga referensi per botol',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meredakan demam.',
    ingredients:
        'Lonicera japonica, Gardenia jasminoides, Scutellaria baicalensis, '
        'Dictamnus radicis, Forsythia suspensa, Paeonia rubra, Rheum.',
    usage:
        'Daftar awal mencantumkan 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak untuk ibu hamil. '
        'Demam yang menetap atau memburuk perlu diperiksa dokter.',

    bpomNumber: 'TI044509811',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 09. MING MU SHANG CHING PIEN
  // ==========================================================
  Medicine(
    id: 'MED009',
    name: 'Ming Mu Shang Ching Pien',
    type: 'Tablet atau pil herbal',
    image: 'assets/images/medicines/MingMuShangChingPien.jpg',
    packageQuantity: 'Jumlah isi belum diketahui',

    minPrice: 20900,
    maxPrice: 20900,
    priceNote: 'Harga referensi per botol',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Keterangan manfaat dalam daftar awal menyebut keluhan masuk angin, '
        'meriang, dan pusing. Kesesuaian klaim dengan produk perlu diperiksa.',
    ingredients:
        'Chrysanthemum indicum, Rheum officinale, Scutellaria baicalensis, '
        'Forsythia suspensa, Tribulus terrestris, Ophiopogon japonicus.',
    usage:
        'Daftar awal mencantumkan 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Hindari penggunaan tanpa konsultasi saat hamil atau menyusui. '
        'Pusing berat atau berulang perlu diperiksa tenaga kesehatan.',

    bpomNumber: 'TI184557911',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 10. NIU HUANG CHIEH TU PIEN
  // ==========================================================
  Medicine(
    id: 'MED010',
    name: 'Niu Huang Chieh Tu Pien',
    type: 'Tablet herbal',
    image: 'assets/images/medicines/NiuHuangChiehTuPien.jpg',
    packageQuantity: 'Jumlah tablet belum diketahui',

    minPrice: 13500,
    maxPrice: 16244,
    priceNote: 'Harga referensi per botol',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu meredakan keluhan tenggorokan.',
    ingredients:
        'Platycodon grandiflorum, Scutellaria baicalensis, '
        'Glycyrrhiza uralensis, Rheum officinale, Gypsum fibrosum.',
    usage:
        'Daftar awal mencantumkan dewasa 2 kali sehari, 4 tablet. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak digunakan untuk ibu hamil, '
        'ibu menyusui, dan anak di bawah 12 tahun.',

    bpomNumber: 'TI164551141',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 11. CHIEN CHIN CHIH TAI WAN
  // ==========================================================
  Medicine(
    id: 'MED011',
    name: 'Chien Chin Chih Tai Wan',
    type: 'Pil herbal',
    image: 'assets/images/medicines/ChienChinChihTaiWan.jpg',
    packageQuantity: '100 pil berdasarkan listing',

    minPrice: 80800,
    maxPrice: 95500,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu memelihara kesehatan wanita '
        'dan membantu melancarkan peredaran darah.',
    ingredients:
        'Angelica dahurica, Atractylodes macrocephala, Foeniculum vulgare, '
        'Codonopsis pilosula, Corydalis yanhusuo, madu, Indigo naturalis.',
    usage:
        'Daftar awal mencantumkan dewasa 1 kali sehari, 10 pil. '
        'Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak digunakan oleh ibu hamil. '
        'Ibu menyusui atau pengguna dengan keluhan tidak biasa '
        'perlu berkonsultasi dengan tenaga kesehatan.',

    bpomNumber: 'TI174457101',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 12. FUFANG EJIAO JIANG
  // ==========================================================
  Medicine(
    id: 'MED012',
    name: 'Fufang Ejiao Jiang',
    type: 'Cairan herbal dalam botol',
    image: 'assets/images/medicines/FufangEjiaoJiang.jpg',
    packageQuantity: '12 botol per dus; 20 mL per botol menurut daftar awal',

    minPrice: 286500,
    maxPrice: 286500,
    priceNote: 'Harga referensi per dus',
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: membantu memelihara stamina '
        'dan membantu meredakan sakit kepala.',
    ingredients:
        'Ejiao (gelatin kulit keledai), Panax ginseng, '
        'Codonopsis pilosula, Rehmannia glutinosa, '
        'Crataegus pinnatifida.',
    usage:
        'Daftar awal mencantumkan dewasa 3 kali sehari, 1 botol (20 mL), '
        'dikocok terlebih dahulu. Periksa kembali petunjuk kemasan.',
    warnings:
        'Daftar awal mencantumkan peringatan terkait kehamilan, '
        'menyusui, anak-anak, obat pengencer darah, hipertensi, '
        'dan diabetes. Interaksi obat harus diperiksa tenaga kesehatan.',

    bpomNumber: null,
    bpomStatus: 'Nomor BPOM perlu diperiksa pada kemasan',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 13. GUANXIN SHUTONG CAPSULE
  // ==========================================================
  Medicine(
    id: 'MED013',
    name: 'Guanxin Shutong Capsule',
    type: 'Kapsul herbal',
    image: 'assets/images/medicines/GuanxinShutongCapsule.jpg',
    packageQuantity: 'Jumlah kapsul belum diketahui',

    minPrice: 158000,
    maxPrice: 158000,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: secara tradisional digunakan untuk '
        'membantu melancarkan sirkulasi darah.',
    ingredients:
        'Choerospondias, Salvia miltiorrhiza, Caryophylli flos, '
        'borneol, dan Tabasheer.',
    usage:
        'Daftar awal mencantumkan dosis pemeliharaan 2 kali sehari, '
        'masing-masing 2 kapsul. Dosis harus dikonfirmasi kepada tenaga kesehatan.',
    warnings:
        'Perlu konsultasi dokter, terutama bagi penderita penyakit jantung, '
        'pengguna obat pengencer darah, ibu hamil, dan ibu menyusui.',

    bpomNumber: 'TI144348851',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Toko Obat Manjur',
    ]),
  ),

  // ==========================================================
  // 14. TIEN MA MI HUAN SU
  // ==========================================================
  Medicine(
    id: 'MED014',
    name: 'Tien Ma Mi Huan Su',
    type: 'Kapsul herbal',
    image: 'assets/images/medicines/TienMaMiHuanSu.jpg',
    packageQuantity: 'Jumlah kapsul belum diketahui',

    minPrice: 90500,
    maxPrice: 110000,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Menurut daftar awal: produk tradisional yang digunakan '
        'untuk membantu mengatasi keluhan sakit kepala.',
    ingredients:
        'Gastrodia rhizoma, Acanthopanax, Eucommia, Uncaria, '
        'Viscum, Scrophularia, Chuanxiong, Rehmannia, Chrysanthemum.',
    usage:
        'Daftar awal mencantumkan dewasa 2–3 kali sehari, '
        'masing-masing 3 kapsul. Periksa kembali petunjuk pada kemasan.',
    warnings:
        'Daftar awal menyebut tidak untuk ibu hamil. '
        'Penderita hipertensi dan penyakit jantung yang mengalami '
        'sakit kepala perlu berkonsultasi dengan dokter.',

    bpomNumber: 'TI064321381',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),

  // ==========================================================
  // 15. BABAODAN
  // ==========================================================
  Medicine(
    id: 'MED015',
    name: 'Babaodan (Ba Bao Dan)',
    type: 'Biji atau pil herbal tradisional',
    image: 'assets/images/medicines/Babaodan.jpg',
    packageQuantity: 'Kotak kecil, jumlah isi perlu dipastikan',

    minPrice: 1814000,
    maxPrice: 1899999,
    priceSource: 'Daftar referensi harga pengguna',
    priceStatus: 'Harga referensi, belum diverifikasi',

    benefits:
        'Daftar awal menyebut penggunaan tradisional untuk demam, '
        'sirkulasi darah, dan perawatan luka. Klaim dan bentuk penggunaan '
        'harus diperiksa terhadap informasi resmi produk.',
    ingredients:
        'Radix Pseudoginseng 82%, Snake Gallbladder 8%, '
        'Calculus Bovis 5%, Moschus 3%, Margarita 2%.',
    usage:
        'Petunjuk penggunaan berbeda berdasarkan usia dan bentuk penggunaan. '
        'Jangan menumbuk, menelan, atau mengoleskan tanpa instruksi resmi kemasan.',
    warnings:
        'Daftar awal menyebut tidak untuk ibu hamil. '
        'Demam menetap dan penggunaan pada luka terbuka memerlukan '
        'pemeriksaan tenaga kesehatan.',

    bpomNumber: 'TI044509391',
    bpomStatus: 'Nomor dari daftar awal, belum diverifikasi',
    halalStatus: 'Belum ditemukan konfirmasi sertifikat',

    stores: _storeLeads([
      'Toko Obat Manjur',
      'Sentosa Drug Stores',
      'Cinta Sehat',
    ]),
  ),
];
