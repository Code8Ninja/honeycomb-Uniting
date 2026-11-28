// ============================================================
// BIJAK — PANDUAN IBU AYAH & CIKGU (03)
// ============================================================
#import "lib_kiki.typ": *

#set page(width: 21cm, height: 29.7cm, margin: (top: 84pt, bottom: 52pt, left: 34pt, right: 34pt), fill: C-paper, background: pageframe)
#let PAGES = json("pages.json")

// ---------- cover ----------
#page(margin: (x: 18pt, y: 18pt), fill: C-indigo, background: none)[
  #place(top + left, rect(width: 20.01cm, height: 28.21cm, radius: 26pt, fill: white))
  #align(center, {
    v(34pt)
    text(font: F-disp, size: 12pt, fill: C-indigo, "BIJAK MATEMATIK")
    v(4pt)
    text(font: F-disp, size: 27pt, fill: C-indigo, "Panduan Ibu Ayah dan Cikgu")
    v(6pt)
    text(font: F-head, size: 13pt, fill: C-ink, weight: "bold", "Edisi Khas Transisi ke Tahun 1")
    v(16pt)
    box(radius: 16pt, fill: rgb("FFF6E9"), inset: 10pt, image("assets_local/kiki_write.png", height: 5.2cm))
    v(16pt)
    box(fill: C-indigo, radius: 10pt, inset: (x: 16pt, y: 8pt),
      text(font: F-head, size: 12pt, fill: white, weight: "bold", "Turutan • Sokongan • Penilaian • Bantuan"))
    v(10pt)
    txt("Buku ketiga dalam set BIJAK — gunakan bersama Buku Aktiviti dan Buku Jawapan Lengkap.", size: 11pt, fill: C-soft)
  })
]
#pagebreak()

// ---------- 1. tentang set ini ----------
#pfdoc(C-indigo, "PANDUAN • TENTANG SET INI")[
  #text(font: F-disp, size: 19pt, fill: C-indigo, "Tentang Set BIJAK")
  #v(6pt)
  #txt("Set BIJAK disediakan untuk kanak-kanak 6–7 tahun yang bersiap untuk Tahun 1. Ia BUKAN buku teks Tahun 1. Ia ialah modul kesediaan: membina keyakinan dan asas nombor sebelum hari pertama sekolah.", size: 12pt)
  #v(8pt)
  #grid(columns: (1fr, 1fr), column-gutter: 10pt,
    activity(C-indigo, "Buku Aktiviti (murid)")[#txt("60 halaman aktiviti dengan Kiki si Kancil: 9 unit, ulang kaji, penilaian kesediaan 20 soalan, cabaran, aktiviti kreatif, kad potong dan sijil.", size: 10.5pt)],
    activity(C-teal, "Buku Jawapan (dewasa)")[#txt("Jawapan penuh dengan rujukan halaman, kaedah berfikir dan variasi jawapan yang diterima.", size: 10.5pt)])
  #v(6pt)
  #activity(C-sky, "Panduan ini (dewasa)")[#txt("Turutan pengajaran, cara menyokong, kesilapan lazim, cara menafsir Penilaian Kesediaan, manipulatif mudah dari barang rumah, dan penyesuaian mengikut anak.", size: 10.5pt)]
  #v(10pt)
  #contoh(C-indigo, [
    #txt("Prinsip utama set ini:", size: 11.5pt, font: F-head, weight: "bold")
    #txt("1. Konkrit dahulu, gambar kemudian, nombor akhirnya (CPA). Benda sebenar selalu mula-mula.", size: 11pt)
    #txt("2. Faham KENAPA, bukan hafal. Setiap contoh menunjukkan langkah berfikir, bukan hanya jawapan.", size: 11pt)
    #txt("3. Salah ialah maklumat. Jawapan salah menunjukkan apa yang perlu diulang, bukan kegagalan.", size: 11pt)
    #txt("4. Pendek dan kerap. 10–15 minit sehari lebih baik daripada satu jam sekali seminggu.", size: 11pt)
    #txt("5. Matematik ialah bahasa. Sebut dengan kuat: 'lebih', 'kurang', 'sama banyak', 'jumlah'.", size: 11pt)
  ])
  #v(10pt)
  #activity(C-indigo, "Ritma harian yang disyorkan")[
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, left + horizon),
      box(fill: C-indigo.lighten(85%), radius: 8pt, inset: 7pt, txt("2 minit", size: 11pt, font: F-head, fill: C-indigo, weight: "bold")),
      txt("Perbualan nombor: kira benda di sekeliling, soalan 'berapa banyak?'", size: 10.5pt),
      box(fill: C-indigo.lighten(85%), radius: 8pt, inset: 7pt, txt("8 minit", size: 11pt, font: F-head, fill: C-indigo, weight: "bold")),
      txt("Satu aktiviti buku (satu Bahagian A/B/C sahaja — jangan teruskan ke halaman baru)", size: 10.5pt),
      box(fill: C-indigo.lighten(85%), radius: 8pt, inset: 7pt, txt("3 minit", size: 11pt, font: F-head, fill: C-indigo, weight: "bold")),
      txt("Permainan berasaskan benda: padan, susun, tolak-tambah dengan kacang atau butang", size: 10.5pt),
      box(fill: C-indigo.lighten(85%), radius: 8pt, inset: 7pt, txt("1 bintang", size: 11pt, font: F-head, fill: C-coral, weight: "bold")),
      txt("Tamat dengan pujian spesifik: 'Hari ini kamu kira sampai 10 tanpa tersalah — hebat!'", size: 10.5pt))
  ]
]
#pagebreak()

// ---------- 2. peta perjalanan ----------
#pfdoc(C-indigo, "PANDUAN • PETA PERJALANAN")[
  #text(font: F-disp, size: 19pt, fill: C-indigo, "Peta Perjalanan: 9 Unit")
  #v(4pt)
  #txt("Turutan unit mengikut perkembangan: melihat dahulu, kira kemudian, operasi akhirnya. Ikut turutan halaman — unit kemudian mengandaikan unit awal sudah mantap.", size: 11.5pt)
  #v(8pt)
  #let urows = (
    ("U1", "Sama dan Berbeza", "Memadankan, mengelas, menjujai yang berbeza", "Pengamatan"),
    ("U2", "Corak", "Corak berulang AB, AAB, ABB", "Algebra awal"),
    ("U3", "Bentuk dan Kedudukan", "Bulatan, segi empat sama, segi tiga, segi empat panjang; atas-bawah, kiri-kanan", "Ruang"),
    ("U4", "Nombor 1–5", "Kira satu-ke-satu, tulis, jejak nombor 1–5", "Nombor"),
    ("U5", "Nombor 6–10 dan Sifar", "Bingkai sepuluh, kira 6–10, konsep sifar", "Nombor"),
    ("U6", "Lebih, Kurang, Sama", "Bandingkan bilangan; garis nombor 0–10", "Perbandingan"),
    ("U7", "Rumah Nombor dan Tambah", "Pecahan nombor; tambah sebagai gabungan", "Operasi"),
    ("U8", "Tolak", "Tolak sebagai ambil pergi DAN perbandingan beza", "Operasi"),
    ("U9", "Matematik Setiap Hari", "Panjang, berat, waktu, graf gambar mudah", "Guna dalam hidup"),
  )
  #for ur in urows {
    let pg = PAGES.at(ur.at(0), default: 0)
    block(width: 100%, radius: 12pt, fill: white, stroke: 1.4pt + C-guide, inset: (x: 12pt, y: 8pt), breakable: false, {
      grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: (center + horizon, left + horizon, right + horizon),
        box(circle(radius: 13pt, fill: C-indigo.lighten(88%), stroke: 1.6pt + C-indigo, align(center + horizon, txt(ur.at(0), size: 11.5pt, font: F-head, fill: C-indigo, weight: "bold")))),
        { txt(ur.at(1), size: 12pt, font: F-head, weight: "bold") ; txt(ur.at(2), size: 9.8pt, fill: C-soft) },
        box(fill: C-indigo.lighten(85%), radius: 7pt, inset: (x: 8pt, y: 2.5pt), txt("m/s " + str(pg), size: 10pt, font: F-head, fill: C-indigo, weight: "bold")))
      v(3pt)
      txt("Fokus: " + ur.at(3), size: 9.5pt, fill: C-indigo)
    })
    v(5pt)
  }
  #v(8pt)
  #contoh(C-indigo, txt("Selepas Unit 9: Ulang Kaji (hal. " + str(PAGES.at("ULK", default: 0)) + "), Penilaian Kesediaan 20 soalan (hal. " + str(PAGES.at("ASS", default: 0)) + "), Cabaran Bintang (hal. " + str(PAGES.at("CH", default: 0)) + "), aktiviti kreatif, kad potong, Tangga Bintang dan Sijil.", size: 10.5pt))
]
#pagebreak()

// ---------- 3. panduan unit (bahagian 1) ----------
#pfdoc(C-teal, "PANDUAN • UNIT 1–3: DUNIA DISEKELILING")[
  #text(font: F-disp, size: 18pt, fill: C-teal, "Unit 1–3: Melihat dan Berfikir Dahulu")
  #v(8pt)
  #activity(C-teal, "Unit 1 · Sama dan Berbeza (m/s " + str(PAGES.at("U1", default: 0)) + ")")[
    #txt("Objektif: anak boleh padankan benda sama, mengelas mengikut satu sifat, dan menjumpai yang berbeza.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: main 'cari kembar' — pilih dua benda sama di rumah. Minta anak menyebut sebab: 'kedua-duanya cawan'. Sebab lisan ialah bukti pemikiran.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: anak memadankan mengikut WARNA, bukan jenis. Contoh: epal merah dipadankan dengan blok merah. Perbetulkan dengan soalan: 'adakah mereka benda yang sama, atau hanya warna yang sama?'", size: 10.5pt)
    #v(3pt)
    #txt("Pemulihan: mula dengan hanya 2 jenis benda (3 sudu, 3 garpu). Tambah jenis hanya bila 2 jenis sudah mantap.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: kumpulkan stokin berpasangan semasa meliput baju; susun buah ikut jenis dalam bakul.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-lilac, "Unit 2 · Corak (m/s " + str(PAGES.at("U2", default: 0)) + ")")[
    #txt("Objektif: anak meneruskan corak berulang dan mencipta corak sendiri.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: baca corak dengan kuat berirama — 'merah-biru-merah-biruuu…' — suara membantu anak dengar pengulangan.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: anak meletakkan benda yang ADA di dalam corak, tetapi di posisi yang salah (meletakkan epal selepas epal dalam corak epal-bintang). Tanya: 'selepas ini, mana satu datang?' dan baca semula dari awal.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: corak dengan makanan ringan di piring (biskut, kismis, biskut…), corak manik, tepuk-pukul paha.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-sky, "Unit 3 · Bentuk dan Kedudukan (m/s " + str(PAGES.at("U3", default: 0)) + ")")[
    #txt("Objektif: nama 4 bentuk asas; kata kedudukan atas/bawah dan kiri/kanan dengan betul pada benda lain.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: 'bola hijau di sebelah mana tangan kananmu?' — sentuh benda semasa sebut kedudukan. Kiri-kanan anak sendiri dikuasai lebih awal daripada kiri-kanan gambar; gunakan tangan anak sebagai rujukan.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: kiri-kanan gambar (pandangan orang lain). Ini NORMAL untuk umur 6. Balikkan gambar menghadap anak, atau tunjukkan pada benda sebenar di atas meja.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: 'cari 3 benda bulat di dapur'; main arah — 'letak bekas di ATAS meja'.", size: 10.5pt)
  ]
]
#pagebreak()

// ---------- 4. panduan unit (bahagian 2) ----------
#pfdoc(C-mango, "PANDUAN • UNIT 4–6: DUNIA NOMBOR")[
  #text(font: F-disp, size: 18pt, fill: C-mango, "Unit 4–6: Nombor dan Perbandingan")
  #v(8pt)
  #activity(C-mango, "Unit 4 · Nombor 1–5 (m/s " + str(PAGES.at("U4", default: 0)) + ")")[
    #txt("Objektif: kira dengan padanan satu-ke-satu (satu nombor satu sentuhan), tulis angka 1–5 dengan arah betul.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: sentuh dan gerakkan benda semasa mengira — mengira dengan mata sahaja masih rapuh pada umur ini. Jika anak mengira sama benda dua kali, susun dalam baris dahulu.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: arah tulisan terbalik (3, 4, 5 cermin). Ini biasa. Jejak dengan titik mula merah: SEMUA angka bermula dari atas dan turun.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: kira anak tangga, kira pinggan semasa susun, kira butang baju.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-coral, "Unit 5 · Nombor 6–10 dan Sifar (m/s " + str(PAGES.at("U5", default: 0)) + ")")[
    #txt("Objektif: kira 6–10; kenal Bingkai Sepuluh sebagai alat; faham sifar = TIADA.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: dengan Bingkai Sepuluh, sentiasa isi baris atas dahulu (5), kemudian baris bawah. '5 dan 2 lagi' — ini membina pemahaman 5+ yang akan dipakai dalam tambah nanti.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: sifar difahami sebagai 'satu yang kecil'. Perbetulkan: sifar bermaksud tiada langsung. Guna pinggan kosong dan tin kosong.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: bekas telur 10 lubang sebagai bingkai sepuluh + kacang hijau; kira langkah di tangga dari 6 ke atas.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-leaf, "Unit 6 · Lebih, Kurang, Sama (m/s " + str(PAGES.at("U6", default: 0)) + ")")[
    #txt("Objektif: banding dua kumpulan (lebih/kurang/sama), padankan satu-ke-satu, guna garis nombor 0–10.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: susun dua kumpulan dalam dua baris selari — padanan satu-ke-satu membuat 'lebih' kelihatan dengan mata, bukan tekaan.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: anak meneka daripada SAIZ benda (bola besar 'lebih banyak'). Guna benda yang sama saiz dahulu: butang, kacang, klip kertas.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: dua bekas dengan bilangan kuih berbeza — 'mana banyak? berapa lebih?'.", size: 10.5pt)
  ]
]
#pagebreak()

// ---------- 5. panduan unit (bahagian 3) ----------
#pfdoc(C-berry, "PANDUAN • UNIT 7–9: OPERASI DAN GUNA")[
  #text(font: F-disp, size: 18pt, fill: C-berry, "Unit 7–9: Tambah, Tolak, Guna dalam Hidup")
  #v(8pt)
  #activity(C-sunny, "Unit 7 · Rumah Nombor dan Tambah (m/s " + str(PAGES.at("U7", default: 0)) + ")")[
    #txt("Objektif: pecahkan nombor (6 = 4 dan 2); tambah sebagai menggabungkan; tanda + dan =; tambah dengan bingkai, gambar dan garis nombor.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: rumah nombor 10 ialah teras tambahan pantas nanti — kuasai pasangan 10 dengan permainan 'saya ada 6, kamu perlukan berapa?'. Semasa mengira jumlah, galakkan kira dari nombor BESAR (mula di 5, tambah 2: 6, 7) — ini langkah ke mahir.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: anak mengira SEMUA dari 1 setiap kali (2+3: kira 1,2,3,4,5). Ini betul dan boleh diterima — bila mantap, perkenalkan kira dari kumpulan besar. Jangan paksa terlalu awal.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: dua mangkuk kacang — gabung dan kira; kad rumah nombor buatan sendiri.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-berry, "Unit 8 · Tolak (m/s " + str(PAGES.at("U8", default: 0)) + ")")[
    #txt("Objektif: tolak sebagai AMBIL PERGI (5−2) dan sebagai BEZA (4 lawan 2, berapa lebih?); tolak dengan gambar bersilang dan garis nombor mundur.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: lakukan dengan benda sebenar — 5 biskut, makan 2 (betul-betul ambil pergi!), kira yang tinggal. Silang pada gambar = benda dimakan/pergi. Untuk soalan beza, padankan satu-satu dahulu.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: anak menjawab dengan nombor yang DISILANG, bukan yang tinggal (5−2 menjawab 2). Perbetulkan dengan soalan: 'yang tinggal ada berapa? kira yang tidak disilang.'", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: main kedai — beli 2 daripada 6; kaki di tangga mundur sambil mengira mundur.", size: 10.5pt)
  ]
  #v(8pt)
  #activity(C-indigo, "Unit 9 · Matematik Setiap Hari (m/s " + str(PAGES.at("U9", default: 0)) + ")")[
    #txt("Objektif: banding panjang dan ketinggian; berat melalui timbangan; waktu harian (pagi/tengah hari/malam); graf gambar mudah.", size: 10.8pt)
    #v(4pt)
    #txt("Cara bantu: letak benda bersebelahan hujung-sejajar untuk banding panjang. Untuk berat, pegang dua benda dan rasa — kemudian sahkan dengan timbangan dapur jika ada. Graf gambar: kira baris bersama sebelum jawab.", size: 10.5pt)
    #v(3pt)
    #txt("Kesilapan lazim: 'panjang' diukur dari kedudukan mula yang tidak sejajar. Sentiasa sejajarkan hujung bawah dahulu.", size: 10.5pt)
    #v(3pt)
    #txt("Aktiviti rumah: banding ketinggian ahli keluarga; graf gambar kenderaan lalu di tingkap 5 minit; kenali waktu dengan aktiviti harian (pagi: mandi; malam: tidur).", size: 10.5pt)
  ]
]
#pagebreak()

// ---------- 6. penilaian kesediaan ----------
#pfdoc(C-teal, "PANDUAN • PENILAIAN KESEDIAAN")[
  #text(font: F-disp, size: 18pt, fill: C-teal, "Penilaian Kesediaan (m/s " + str(PAGES.at("ASS", default: 0)) + ")")
  #v(6pt)
  #txt("20 soalan (Bahagian A–D) menutup semua kemahiran set ini. Baca arahan KUAT SEKALI sahaja; biarkan anak menjawab sendiri. Beri satu bintang untuk setiap jawapan betul dan tulis jumlah di Tangga Bintang halaman akhir.", size: 11.5pt)
  #v(6pt)
  #txt("PENTING: ini alat melihat kemajuan, bukan ujian lulus-gagal. Jangan jalankan semasa anak letih atau lapar. Boleh diulang bila-bila masa selepas beberapa minggu.", size: 11pt, font: F-head, weight: "bold")
  #v(10pt)
  #activity(C-teal, "Tafsiran skor")[
    #block(width: 100%, radius: 10pt, fill: C-coral.lighten(94%), inset: 9pt, [
      #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, left + horizon),
        box(fill: C-coral.lighten(80%), radius: 8pt, inset: 7pt, txt("0–13", size: 12pt, font: F-head, fill: C-coral.darken(10%), weight: "bold")),
        txt("Perlukan sokongan tambahan. Ulang unit yang soalannya tersalah, 3–4 aktiviti seminggu, guna benda sebenar lebih kerap daripada gambar. Ulang penilaian selepas 3–4 minggu. Fokus kiraan satu-ke-satu (Unit 4–5) dahulu — ia akar semua kemahiran lain.", size: 10.3pt))
    ])
    #v(6pt)
    #block(width: 100%, radius: 10pt, fill: C-sunny.lighten(94%), inset: 9pt, [
      #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, left + horizon),
        box(fill: C-sunny.lighten(80%), radius: 8pt, inset: 7pt, txt("14–17", size: 12pt, font: F-head, fill: C-sunny.darken(15%), weight: "bold")),
        txt("Tepat di jalan. Perbetulkan 3–5 soalan tersalah dalam minggu pertama selepas penilaian, kemudian teruskan ke Cabaran Bintang dan kad potong. Anak sedang bersedia dengan baik.", size: 10.3pt))
    ])
    #v(6pt)
    #block(width: 100%, radius: 10pt, fill: C-leaf.lighten(94%), inset: 9pt, [
      #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, left + horizon),
        box(fill: C-leaf.lighten(80%), radius: 8pt, inset: 7pt, txt("18–20", size: 12pt, font: F-head, fill: C-leaf.darken(10%), weight: "bold")),
        txt("Sedia dengan yakin. Beri pengayaan: Cabaran Bintang (kira 20), kira mundur dari 10, rumah nombor 10 tanpa gambar, dan minta anak 'jadikan cikgu' — ajar adik atau dewasa dengan buku ini. Mengajar ialah tahap pemahaman tertinggi.", size: 10.3pt))
    ])
  ]
  #v(10pt)
  #contoh(C-teal, [
    #txt("Pola tersalah yang perlu dicari dalam 20 soalan:", size: 11pt, font: F-head, weight: "bold")
    #txt("• Tersalah SEMUA kiraan besar (7 ke atas) → perkuat bingkai sepuluh dan kiraan benda sebenar.", size: 10.3pt)
    #txt("• Tolak: menjawab nombor yang diambil pergi → ulang bahagian Unit 8 dengan benda sebenar.", size: 10.3pt)
    #txt("• Urutan hilang: tahu kira tetapi tidak tahu SEBELUM/SELEPAS → main 'nombor jiran' (sebut jiran kiri-kanan setiap nombor).", size: 10.3pt)
    #txt("• Kiri/kanan tersalah → gunakan tangan anak sendiri setiap hari (sapu, lukis) seminggu dua-tiga kali sehari.", size: 10.3pt)
  ])
]
#pagebreak()

// ---------- 7. manipulatif ----------
#pfdoc(C-lilac, "PANDUAN • MANIPULATIF DARI RUMAH")[
  #text(font: F-disp, size: 18pt, fill: C-lilac, "Manipulatif Mudah dari Barang Rumah")
  #v(4pt)
  #txt("Buku ini berfungsi paling baik bersama BENDA SEBENAR. Semua ini boleh dibuat dalam beberapa minit, kos hampir sifar.", size: 11.5pt)
  #v(8pt)
  #let mans = (
    ("Pembilang", "Kacang hijau, butang besar (lebih 3 cm — selamat dari telan), pasta berbentuk, kiub mainan. Simpan dalam balang 30–40 biji.", "Kira, tambah (gabung dua pinggan), tolak (ambil pergi), banding lebih-kurang."),
    ("Bingkai Sepuluh", "Bekas telur 10 lubang + 30 kacang; ATAU lukis kotak 2×5 pada kertas A5 dan laminasi/plastikkan.", "Isi baris atas dahulu (sentiasa!), kira 6–10, buat pasangan 10, tunjuk 5 dan 10."),
    ("Garis Nombor Lantai", "Lakar 0–10 dengan kapur di lantai/camen ATAU jalur kertas 11 petak dengan nombor.", "Melompat maju (tambah) dan mundur (tolak) — guna SELURUH BADAN untuk anak yang aktif."),
    ("Kad Rumah Nombor", "Kad sampul 6×9 cm: nombor besar di atas, dua bulatan di bawah. Buat set untuk 3–10.", "Tutup satu bulatan — teka bahagian yang hilang. Ini latihan tolak yang paling mesra kanak-kanak."),
    ("Kad 0–10 dan Kad Titik", "POTONG dari buku aktiviti (halaman kad potong) atau buat sendiri.", "Padan nombor dengan titik; susun 0–10; susun mundur; main 'kedai' guna kad sebagai wang."),
    ("Bola dan Bekas", "Bola, bakul, bekas.", "Tambah = masuk bola; tolak = keluarkan bola; kira sisa. Waktu harian: banding panjang lompatan."),
  )
  #for m in mans {
    block(width: 100%, radius: 12pt, fill: C-lilac.lighten(94%), stroke: (left: 3pt + C-lilac), inset: (x: 12pt, y: 7pt), breakable: false, {
      txt(m.at(0), size: 11.5pt, font: F-head, fill: C-lilac.darken(10%), weight: "bold")
      txt("Bahan: " + m.at(1), size: 10.3pt)
      txt("Guna untuk: " + m.at(2), size: 10.3pt, fill: C-soft)
    })
    v(5pt)
  }
  #v(8pt)
  #bantuan("Keselamatan: benda kecil boleh menyebabkan tercekik. Anak bawah 3 tahun TIDAK dibenarkan bermain dengan pembilang kecil. Awasi sentiasa.")
]
#pagebreak()

// ---------- 8. penyesuaian ----------
#pfdoc(C-sky, "PANDUAN • PENYESUAIAN MENGIKUT ANAK")[
  #text(font: F-disp, size: 18pt, fill: C-sky, "Penyesuaian Mengikut Anak")
  #v(8pt)
  #activity(C-sky, "Anak yang belum suka menulis")[
    #txt("Biarkan menjawab dengan benda atau suara: susun kacang sebagai jawapan, sebut jawapan kuat-kuat, letak kad pada kotak jawapan. Tulisan tangan boleh dibina perlahan-lahan — guna halaman jejak sahaja dahulu. Matematik dan tulisan ialah dua kemahiran berasingan; jangan biarkan tulisan lemah menutup kebolehan nombor.", size: 10.5pt)
  ]
  #v(7pt)
  #activity(C-sky, "Anak yang pantas bosan")[
    #txt("Naikkan tahap: minta kira mundur dari 10, pasangan 10 tanpa benda, 'berapa lagi ke 10?' laju, kira benda sehingga 20 (Cabaran Bintang). Biarkan anak mencipta soalan sendiri untuk dewasa — menukar peranan mengekalkan minat dan mengukuhkan pemahaman.", size: 10.5pt)
  ]
  #v(7pt)
  #activity(C-sky, "Anak yang pemalu / takut salah")[
    #txt("Jangan betulkan dengan terus menyebut jawapan. Tanya: 'boleh kira sekali lagi perlahan-lahan?' Puji STRATEGI, bukan hanya jawapan: 'kamu kira dari yang paling besar — idea bagus!'. Salah kira di hadapan dewasa menjadi kurang menakut jika dewasa turut membuat kesilalan sengaja sesekali: 'aduh, ibu salah kira — tolong semak!'.", size: 10.5pt)
  ]
  #v(7pt)
  #activity(C-sky, "Anak yang aktif (perlu gerak)")[
    #txt("Garis nombor lantai dengan lompatan; kira tangga; main 'kedai' dengan jarak; tepuk corak. Duduk dan tulis selepas bergerak, bukan sebelum. Lima minit gerak menghemat lima belas minit pujukan.", size: 10.5pt)
  ]
  #v(10pt)
  #contoh(C-sky, [
    #txt("Apabila MENULIS nombor cermin (contoh: 2 dan 5 terbalik) pada umur 6: ini lazim dan biasanya hilang dengan latihan jejak. Yang perlu diberi perhatian ialah jika pada umur 7 anak masih kerap terbalik SEMUA angka DAN huruf — maklum balas kepada guru Tahun 1 pada awal sesi.", size: 10.5pt)
  ])
  #v(10pt)
  #activity(C-coral, "Tanda untuk mencari bantuan tambahan")[
    #txt("Perhatikan jika selepas ulangan jujur selama 3–4 minggu anak masih: tidak dapat mengira 5 benda dengan satu nombor satu sentuhan; tidak mengenali nombor 1–5 walaupun kerap diperkenalkan; menunjukkan kesukaran besar membezakan 'lebih' dan 'kurang' dengan benda sebenar. Jika ya, bawa contoh kerja (buku ini) semasa bertemu guru prasekolah/Tahun 1 — contoh sebenar membantu guru melihat CARA anak berfikir. Ramai anak hanya perlu masa; beberapa anak memerluta sokongan awal yang berstruktur, dan sokongan awal itu paling berkesan sebelum Tahun 1.", size: 10.5pt)
  ]
]
#pagebreak()

// ---------- 9. ulang kaji & tamat ----------
#pfdoc(C-indigo, "PANDUAN • ULANG KAJI & PENUTUP")[
  #text(font: F-disp, size: 18pt, fill: C-indigo, "Menggunakan Ulang Kaji, Cabaran dan Halaman Kreatif")
  #v(6pt)
  #grid(columns: (1fr, 1fr), column-gutter: 10pt,
    activity(C-mango, "Ulang Kaji (m/s " + str(PAGES.at("ULK", default: 0)) + ")")[#txt("12 soalan campuran menutup Unit 1–9. Guna SEBELUM Penilaian Kesediaan untuk mengesan unit yang perlu diulang. Jawapan ada dalam Buku Jawapan.", size: 10.3pt)],
    activity(C-sunny, "Cabaran Bintang (m/s " + str(PAGES.at("CH", default: 0)) + ")")[#txt("Pilihan (tidak wajib): kira 20, rumah nombor 10, aktiviti rumah. Untuk anak yang nak rasa bangga lebih — jangan paksa anak yang sudah letih.", size: 10.3pt)])
  #v(6pt)
  #grid(columns: (1fr, 1fr), column-gutter: 10pt,
    activity(C-lilac, "Aktiviti Kreatif (m/s " + str(PAGES.at("CUT", default: 0)) + ")")[#txt("Warna ikut nombor, titik-ke-titik 1–10, cari perbezaan, kad potong. Kiraan masih berlaku — tetapi dalam balutan main. Kad potong ialah alat permainan paling lama umur: simpan dalam sampul.", size: 10.3pt)],
    activity(C-coral, "Tangga Bintang & Sijil (m/s " + str(PAGES.at("STAR", default: 0)) + ")")[#txt("Warna satu bintang setiap unit tamat. Sijil diisi dan diberikan secara RASMI — baca kuat, tepuk tangan, gambarkan. Upacara kecil memberi kesan besar pada usia ini.", size: 10.3pt)])
  #v(10pt)
  #contoh(C-indigo, [
    #txt("Hari pertama Tahun 1 — apa yang anak ini sudah ada dengan set BIJAK:", size: 11pt, font: F-head, weight: "bold")
    #txt("• Mengira dan menulis 0–10 dengan keyakinan", size: 10.5pt)
    #txt("• Tambah dan tolak asas dengan bahan bantuan, dan cerita harian satu langkah", size: 10.5pt)
    #txt("• Bahasa matematik: lebih, kurang, sama banyak, jumlah, tinggal, beza", size: 10.5pt)
    #txt("• Tabiat berfikir: kira benda sebenar dahulu, lukis bila buntu, semak jawapan sendiri", size: 10.5pt)
    #txt("• Yang paling penting: nombor ialah sesuau yang MENYERONOKKAN, bukan menakutkan.", size: 10.5pt)
  ])
]
#pagebreak()

#pfdoc(C-indigo, "PANDUAN • PENUTUP")[
  #align(center, {
    v(30pt)
    kikiCheer(4.6cm)
    v(12pt)
    box(fill: C-indigo, radius: 12pt, inset: (x: 18pt, y: 9pt),
      text(font: F-head, size: 12.5pt, fill: white, weight: "bold", "Selamat mengiringi anak anda melangkah ke alam persekolahan — dengan ceria!"))
    v(10pt)
    txt("BIJAK MATEMATIK — Edisi Khas Transisi ke Tahun 1 · Set tiga buku: Buku Aktiviti, Buku Jawapan Lengkap, Panduan Ibu Ayah dan Cikgu", size: 9.5pt, fill: C-soft)
  })
]
