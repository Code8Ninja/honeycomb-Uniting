// ============================================================
// BIJAK — Langkah Pertama: PUPIL BOOK — pages 1–21 (part A)
// ============================================================
#import "lib_kiki.typ": *

#set page(width: 21cm, height: 29.7cm, margin: (top: 84pt, bottom: 52pt, left: 34pt, right: 34pt), fill: C-paper)

// ---------------- P1 COVER ----------------
// Dedicated page: mango background, white rounded panel filling the content box.
#page(margin: (x: 18pt, y: 18pt), fill: C-mango)[
  #place(top + left, rect(width: 20.01cm, height: 28.21cm, radius: 26pt, fill: white))
  #align(center, {
    v(20pt)
    text(font: F-disp, size: 12pt, fill: C-teal, "BIJAK")
    v(2pt)
    text(font: F-disp, size: 34pt, fill: C-mango, "MATEMATIK")
    v(4pt)
    text(font: F-head, size: 14.5pt, fill: C-ink, weight: "bold", "Edisi Khas Transisi ke Tahun 1")
    v(2pt)
    text(font: F-body, size: 11pt, fill: C-soft, "Langkah Pertama Menuju Alam Persekolahan")
    v(16pt)
    box(width: 100% - 48pt, radius: 16pt, clip: true, image("assets_local/cover_art.png", width: 100%))
    v(16pt)
    text(font: F-head, size: 12.5pt, fill: C-ink, weight: "bold", "Bersama Kiki si Kancil dan kawan-kawan")
    v(8pt)
    box(fill: C-teal, radius: 10pt, inset: (x: 14pt, y: 6pt),
      text(font: F-head, size: 11pt, fill: white, weight: "bold", "Jom bersedia untuk Tahun 1!"))
    v(12pt)
    box(radius: 14pt, fill: rgb("FFF6E9"), inset: 8pt, image("assets_local/kiki_wave.png", height: 4.6cm))
    v(10pt)
    text(font: F-body, size: 9.5pt, fill: C-soft, "Buku aktiviti numerasi untuk kanak-kanak 6–7 tahun")
  })
]
#pagebreak()

// ---------------- P2 HAI, SAYA KIKI ----------------
#pf(C-mango, "SELAMAT DATANG")[
  #itA("WELCOME")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 21pt, fill: C-mango, "Hai! Saya Kiki.")
      v(4pt)
      txt("Saya kancil kecil yang suka mengira benda.", size: 13pt)
      v(2pt)
      txt("Buku ini akan bawa kita berjalan-jalan", size: 13pt)
      txt("ke alam sekolah — tempat yang penuh", size: 13pt)
      txt("dengan nombor, bentuk dan warna!", size: 13pt)
      v(8pt)
      txt("Kita akan:", size: 12pt, font: F-head, fill: C-ink, weight: "bold")
      txt("•  mengira benda di sekeliling kita,", size: 12pt)
      txt("•  mengenal nombor 0 hingga 10,", size: 12pt)
      txt("•  menambah dan menolak dengan gambar,", size: 12pt)
      txt("•  bermain corak, bentuk dan labirin.", size: 12pt)
      v(10pt)
      task("JOM", "Setiap kali habis satu unit, warnakan bintang di Tangga Bintang. Kiki akan sertai kamu!", accent: C-mango)
    }, box(radius: 16pt, fill: rgb("FFF6E9"), inset: 10pt, image("assets_local/kiki_wave.png", height: 5.0cm)))
  #v(10pt)
  #grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 8pt, align: (left, center, left, center),
    txt("Buku ini milik:", size: 12.5pt, font: F-head, weight: "bold", fill: C-ink), aline(100%),
    txt("Umur:", size: 12.5pt, font: F-head, weight: "bold", fill: C-ink), aline(100%))
]
#pagebreak()

// ---------------- P3 KANDUNGAN ----------------
#pf(C-teal, "ISI KANDUNGAN")[
  #let pages = json("pages.json")
  #let row(label, key, accent) = grid(columns: (auto, 1fr, auto), align: (left, center, right), column-gutter: 6pt,
    box(circle(radius: 6.5pt, fill: accent)),
    txt(label, size: 12.5pt, font: F-head, fill: C-ink, weight: "bold"),
    box(width: 2.8cm, stroke: (bottom: (paint: C-guide, thickness: 1.1pt, dash: "dotted")), align(right, txt(if pages.at(key, default: 0) == 0 { "…" } else { "m/s " + str(pages.at(key)) }, size: 12pt, fill: C-soft))))
  #row("1 · Sama dan Berbeza", "U1", C-teal)
  #row("2 · Corak", "U2", C-lilac)
  #row("3 · Bentuk dan Kedudukan", "U3", C-sky)
  #row("4 · Nombor 1 hingga 5", "U4", C-mango)
  #row("5 · Nombor 6–10 dan Sifar", "U5", C-coral)
  #row("6 · Lebih, Kurang, Sama", "U6", C-leaf)
  #row("7 · Rumah Nombor dan Tambah", "U7", C-sunny)
  #row("8 · Tolak", "U8", C-berry)
  #row("9 · Matematik Setiap Hari", "U9", C-indigo)
  #row("Ulang Kaji", "ULK", C-mango)
  #row("Saya Dah Bersedia! (Penilaian)", "ASS", C-teal)
  #row("Cabaran Bintang", "CH", C-sunny)
  #row("Aktiviti Kreatif dan Kad Potong", "CUT", C-lilac)
  #row("Tangga Bintang dan Sijil", "STAR", C-coral)
  #v(14pt)
  #contoh(C-teal, txt("Buku ini ada empat tanda istimewa: CONTOH (Kiki tunjukkan cara), Bantuan dewasa (untuk ibu, ayah atau cikgu), CABARAN (untuk anak bijak yang nak cuba lebih) dan aktiviti Potong & Guna. Nombor bulat di penjuru ialah nombor halaman.", size: 11pt))
]
#pagebreak()

// ---------------- P4 CARA GUNA ----------------
#pf(C-teal, "CARA GUNA BUKU INI")[
  #activity(C-teal, "Pilu pilu? Ini maksud tanda di buku ini:")[
    #grid(columns: 1, row-gutter: 7pt,
      task("KIRA", "kira benda satu per satu — jangan terlebih!", accent: C-mango),
      task("TULIS", "tulis nombor pada kotak atau garisan.", accent: C-teal),
      task("WARNA", "gunakan pensel warna pilihan kamu.", accent: C-coral),
      task("PADAN", "tarik garis dari gambar ke pasangannya.", accent: C-sky),
      task("POTONG", "guna gunting — minta bantuan dewasa!", accent: C-lilac),
      task("JEJAK", "ikut garis nombor kelabu, mula dari titik merah.", accent: C-leaf))
  ]
  #v(10pt)
  #activity(C-mango, "Cara belajar bersama Kiki:")[
    #txt("1.  Tengok CONTOH dahulu. Kiki tunjukkan caranya.", size: 12pt)
    #txt("2.  Cuba satu soalan bersama dewasa. Minta dewasa membacakan soalan.", size: 12pt)
    #txt("3.  Buat yang lain secara sendiri. Ambil masa, tak perlu tergesa-gesa.", size: 12pt)
    #txt("4.  Jika sudah faham, warnakan bintang kecil di penjuru aktiviti.", size: 12pt)
  ]
  #v(10pt)
  #grid(columns: (auto, 1fr), column-gutter: 12pt, align: (center + horizon, left),
    kikiCheer(3.1cm),
    txt("Ingat: tidak apa-apa jika tersilap. Padam dan cuba lagi. Yang penting kita CUBA!", size: 12.5pt, fill: C-ink))
]
#pagebreak()

// ================= UNIT 1 — SAMA DAN BERBEZA (pp5–6) =================
#pf(C-teal, "UNIT 1 • SAMA DAN BERBEZA")[
  #itA("U1")
  #pgA("U1")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-teal, "Sama atau Berbeza?")
      v(4pt)
      txt("Sebelum belajar nombor, kita belajar melihat.", size: 12.5pt)
      txt("Benda yang sama boleh jadi pasangan.", size: 12.5pt)
      txt("Benda yang berbeza mudah kita jumpa.", size: 12.5pt)
    }, kikiThink(3.6cm))
  #v(10pt)
  #activity(C-teal, "A · Padankan yang sama")[
    #task("PADAN", "Tarik garis dari setiap gambar di kiri kepada gambar yang sama di kanan.")
    #itA("U1-A1-1")
    #v(8pt)
    #grid(columns: (1fr, 3.6cm, 1fr), column-gutter: 8pt, align: (right + horizon, center + horizon, left + horizon),
      objgrid((("apple", C-coral), ("balloon", C-sky), ("star", C-sunny), ("fish", C-sky), ("block", C-leaf)), 5, sz: 0.78cm),
      [],
      grid(columns: 5, column-gutter: 12pt, obj("fish", 0.78cm, col: C-sky), obj("apple", 0.78cm, col: C-coral), obj("star", 0.78cm, col: C-sunny), obj("balloon", 0.78cm, col: C-sky), obj("block", 0.78cm, col: C-leaf)))
  ]
  #v(10pt)
  #activity(C-teal, "B · Bulatkan yang berbeza")[
    #task("WARNA", "Dalam setiap baris, satu benda tidak sama dengan yang lain. Bulatkannya.")
    #v(6pt)
    #let b1 = (("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("balloon", C-sky))
    #let b2 = (("star", C-sunny), ("star", C-sunny), ("fish", C-sky), ("star", C-sunny))
    #let b3 = (("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-mango))
    #let b4 = (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-coral))
    #let rowsB = (b1, b2, b3, b4)
    #for i in range(4) {
      if i == 0 { itA("U1-A2-1") } else if i == 1 { itA("U1-A2-2") } else if i == 2 { itA("U1-A2-3") } else { itA("U1-A2-4") }
      objrow(rowsB.at(i), sz: 0.72cm)
      v(7pt)
    }
  ]
  #v(8pt)
  #bantuan("Minta anak menyebut nama setiap objek dengan kuat sebelum membulatkan. Ini melatih bahasa matematik awal.")
]
#pagebreak()

#pf(C-teal, "UNIT 1 • SAMA DAN BERBEZA")[
  #activity(C-teal, "C · Kumpulan warna")[
    #task("WARNA", "Warnakan objek mengikut kumpulan: semua epal merah, semua belon biru, semua bintang kuning.")
    #itA("U1-A3-1")
    #v(8pt)
    #objgrid((("apple", white), ("apple", white), ("balloon", white), ("balloon", white), ("star", white), ("star", white), ("apple", white), ("balloon", white)), 4, sz: 1.15cm, stroke: 1.6pt + C-guide)
    #v(8pt)
    #grid(columns: (auto, auto, auto), column-gutter: 16pt, align: (center, center, center),
      obj("apple", 0.5cm, col: C-coral) + txt("  merah", size: 11pt),
      obj("balloon", 0.5cm, col: C-sky) + txt("  biru", size: 11pt),
      obj("star", 0.5cm, col: C-sunny) + txt("  kuning", size: 11pt))
  ]
  #v(10pt)
  #activity(C-teal, "D · Cari pasangan yang serupa")[
    #task("PADAN", "Setiap benda di kiri ada pasangan serupa di kanan. Bulatkan pasangannya.")
    #v(6pt)
    #itA("U1-A4-1")
    #grid(columns: (auto, 1fr), align: (left, right), obj("balloon", 0.7cm, col: C-sky), objrow((("sun",), ("balloon", C-coral), ("fish", C-sky), ("balloon", C-sky)), sz: 0.7cm))
    #v(7pt)
    #itA("U1-A4-2")
    #grid(columns: (auto, 1fr), align: (left, right), obj("flower", 0.7cm), objrow((("fish", C-sky), ("flower", C-berry), ("star", C-sunny), ("sun",)), sz: 0.7cm))
    #v(7pt)
    #itA("U1-A4-3")
    #grid(columns: (auto, 1fr), align: (left, right), obj("fish", 0.7cm, col: C-coral), objrow((("fish", C-sky), ("apple", C-coral), ("fish", C-coral), ("star", C-sunny)), sz: 0.7cm))
  ]
  #v(8pt)
  #cabaran(txt("Cari dua benda di rumah yang bentuknya SAMA, contoh dua cawan. Berapa pasangan kamu jumpa?", size: 10.5pt))
]
#pagebreak()

// ================= UNIT 2 — CORAK (pp7–8) =================
#pf(C-lilac, "UNIT 2 • CORAK")[
  #itA("U2")
  #pgA("U2")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-lilac, "Corak: Ulang, Ulang Lagi")
      v(4pt)
      txt("Corak ialah urutan yang berulang.", size: 12.5pt)
      txt("Corak ada pada baju, ubin, lagu dan tepukan.", size: 12.5pt)
    }, kikiCheer(3.6cm))
  #v(10pt)
  #activity(C-lilac, "A · Apakah seterusnya?")[
    #task("PADAN", "Tengok corak setiap baris. Bulatkan benda di bawah yang betul untuk ruang bertanda soal.")
    #v(6pt)
    #let strips = ((("apple", C-coral), ("star", C-sunny), ("apple", C-coral), ("star", C-sunny)),
                   (("leaf",), ("leaf",), ("sun",), ("leaf",), ("leaf",), ("sun",)),
                   (("fish", C-sky), ("fish", C-sky), ("balloon", C-coral), ("fish", C-sky), ("fish", C-sky)))
    #for i in range(3) {
      if i == 0 { itA("U2-A1-1") } else if i == 1 { itA("U2-A1-2") } else { itA("U2-A1-3") }
      grid(columns: (auto, 1fr), align: (left, right),
        objrow(strips.at(i), sz: 0.62cm),
        box(width: 1.0cm, height: 1.0cm, radius: 8pt, stroke: (paint: C-lilac, thickness: 1.4pt, dash: "dashed"), fill: C-paper, align(center + horizon, txt("?", size: 14pt, font: F-head, fill: C-lilac))))
      v(7pt)
    }
    #task("PILIH", "Bulatkan jawapan untuk setiap baris di sini:", accent: C-lilac)
    #grid(columns: 4, column-gutter: 18pt, align: center,
      obj("apple", 0.62cm, col: C-coral), obj("star", 0.62cm, col: C-sunny), obj("leaf", 0.62cm), obj("balloon", 0.62cm, col: C-coral))
    #txt("Pilihan: epal, bintang, daun, belon.", size: 10pt, fill: C-soft)
  ]
]
#pagebreak()

#pf(C-lilac, "UNIT 2 • CORAK")[
  #activity(C-lilac, "B · Warnakan corak manik")[
    #task("WARNA", "Teruskan corak warna manik hingga habis. Baris 1: merah, biru, merah, biru…  Baris 2: kuning, kuning, hijau…")
    #itA("U2-A2-1")
    #v(8pt)
    #for r in range(2) {
      grid(columns: (auto, 1fr), align: (left, left),
        txt(if r == 0 { "1." } else { "2." }, size: 12pt, font: F-head, fill: C-ink, weight: "bold"),
        { for j in range(9) { h(7pt); obj("balloon", 0.58cm, col: if r == 0 { if calc.rem(j, 2) == 0 { C-coral } else { C-sky } } else { if calc.rem(j, 3) == 2 { C-leaf } else { C-sunny } }) } })
      v(9pt)
    }
  ]
  #v(10pt)
  #activity(C-lilac, "C · Corak dengan badan")[
    #task("JOM", "Buat bersama dewasa: tepuk — pukul paha — tepuk — pukul paha. Sambung coraknya!")
    #itA("U2-A3")
    #v(6pt)
    #grid(columns: (auto, auto, auto, auto), column-gutter: 10pt, align: center + horizon,
      box(fill: C-lilac.lighten(80%), radius: 8pt, inset: 6pt, txt("TEPUK", size: 11pt, font: F-head, fill: C-lilac, weight: "bold")),
      box(fill: C-sunny.lighten(80%), radius: 8pt, inset: 6pt, txt("PUKUL", size: 11pt, font: F-head, fill: C-sunny.darken(15%), weight: "bold")),
      box(fill: C-lilac.lighten(80%), radius: 8pt, inset: 6pt, txt("TEPUK", size: 11pt, font: F-head, fill: C-lilac, weight: "bold")),
      blankbox(w: 2.4cm))
  ]
  #v(10pt)
  #bantuan("Corak membangunkan pemikiran berulang (algebra awal). Jika anak keliru, sebut corak dengan kuat bersama: 'merah–biru–merah–biru…' dan tanya 'seterusnya?'")
]
#pagebreak()

// ================= UNIT 3 — BENTUK DAN KEDUDUKAN (pp9–11) =================
#pf(C-sky, "UNIT 3 • BENTUK DAN KEDUDUKAN")[
  #itA("U3")
  #pgA("U3")
  #text(font: F-disp, size: 19pt, fill: C-sky, "Bentuk di Sekeliling Kita")
  #v(4pt)
  #txt("Bulatan, segi empat sama, segi tiga dan segi empat panjang — semuanya ada di rumah dan sekolah!", size: 12.5pt)
  #v(8pt)
  #activity(C-sky, "A · Padankan bentuk")[
    #task("PADAN", "Tarik garis dari setiap bentuk kepada benda yang bentuknya sama.")
    #itA("U3-A1-1")
    #v(10pt)
    #grid(columns: (1fr, 3.6cm, 1fr), column-gutter: 8pt, align: (right + horizon, center + horizon, left + horizon),
      grid(columns: 4, column-gutter: 16pt,
        circle(radius: 0.62cm, fill: C-coral.lighten(70%), stroke: 2.2pt + C-coral),
        rect(width: 1.24cm, height: 1.24cm, radius: 4pt, fill: C-sky.lighten(70%), stroke: 2.2pt + C-sky),
        polygon(fill: C-leaf.lighten(70%), stroke: 2.2pt + C-leaf, ..((0.68cm, 0pt), (1.36cm, 1.24cm), (0pt, 1.24cm))),
        rect(width: 1.5cm, height: 0.9cm, radius: 4pt, fill: C-sunny.lighten(70%), stroke: 2.2pt + C-sunny)),
      [],
      grid(columns: 4, column-gutter: 14pt, align: center,
        obj("balloon", 0.78cm, col: C-coral),
        obj("block", 0.78cm),
        polygon(fill: C-leaf.lighten(70%), stroke: 2pt + C-leaf, ..((0.42cm, 0pt), (0.84cm, 0.78cm), (0pt, 0.78cm))),
        rect(width: 0.92cm, height: 0.56cm, radius: 3pt, fill: C-sunny.lighten(70%), stroke: 2.2pt + C-sunny)))
    #v(4pt)
    #grid(columns: 4, column-gutter: 14pt, align: center,
      txt("bola", size: 10.5pt), txt("kotak", size: 10.5pt), txt("topi", size: 10.5pt), txt("pintu", size: 10.5pt))
    #v(2pt)
    #txt("bola dan matahari = bulatan · kotak = segi empat sama · topi = segi tiga · pintu = segi empat panjang", size: 9.5pt, fill: C-soft)
  ]
]
#pagebreak()

#pf(C-sky, "UNIT 3 • BENTUK DAN KEDUDUKAN")[
  #activity(C-sky, "B · Warna rumah bentuk")[
    #task("WARNA", "Warnakan: bulatan merah, segi empat sama biru, segi tiga hijau, segi empat panjang kuning.")
    #itA("U3-A2-1")
    #v(8pt)
    #vspacebox(15.2cm, 6.4cm, {
      place(dx: 1.2cm, dy: 0pt, polygon(fill: C-leaf.lighten(82%), stroke: 2pt + C-leaf, ..((1.8cm, 0pt), (4.4cm, 0pt), (3.1cm, 1.7cm))))
      place(dx: 8.6cm, dy: 0.4cm, polygon(fill: C-leaf.lighten(82%), stroke: 2pt + C-leaf, ..((1.5cm, 0pt), (3.6cm, 0pt), (2.55cm, 1.5cm))))
      place(dx: 1.7cm, dy: 2.1cm, rect(width: 1.1cm, height: 1.1cm, radius: 3pt, fill: C-sky.lighten(82%), stroke: 2pt + C-sky))
      place(dx: 3.5cm, dy: 2.1cm, rect(width: 1.1cm, height: 1.1cm, radius: 3pt, fill: C-sky.lighten(82%), stroke: 2pt + C-sky))
      place(dx: 9.6cm, dy: 2.2cm, rect(width: 1.1cm, height: 1.1cm, radius: 3pt, fill: C-sky.lighten(82%), stroke: 2pt + C-sky))
      place(dx: 2.4cm, dy: 3.4cm, rect(width: 1.3cm, height: 2.2cm, radius: 4pt, fill: C-sunny.lighten(82%), stroke: 2pt + C-sunny))
      place(dx: 9.9cm, dy: 3.5cm, rect(width: 1.3cm, height: 2.0cm, radius: 4pt, fill: C-sunny.lighten(82%), stroke: 2pt + C-sunny))
      place(dx: 0.7cm, dy: 3.4cm, rect(width: 4.6cm, height: 2.2cm, radius: 3pt, fill: none, stroke: 2pt + C-sunny))
      place(dx: 8.6cm, dy: 3.5cm, rect(width: 4.4cm, height: 2.0cm, radius: 3pt, fill: none, stroke: 2pt + C-sunny))
      place(dx: 13cm, dy: 0.3cm, circle(radius: 0.85cm, fill: C-coral.lighten(82%), stroke: 2pt + C-coral))
      place(dx: 12.2cm, dy: 2.6cm, ellipse(width: 1.1cm, height: 1.3cm, fill: C-coral.lighten(82%), stroke: 2pt + C-coral))
      place(dx: 13.6cm, dy: 2.9cm, ellipse(width: 1.1cm, height: 1.3cm, fill: C-coral.lighten(82%), stroke: 2pt + C-coral))
      place(dx: 5.6cm, dy: 4.6cm, circle(radius: 0.75cm, fill: C-coral.lighten(82%), stroke: 2pt + C-coral))
      place(dx: 7.0cm, dy: 4.8cm, circle(radius: 0.75cm, fill: C-coral.lighten(82%), stroke: 2pt + C-coral))
    })
    #v(2pt)
    #grid(columns: 2, column-gutter: 16pt, row-gutter: 4pt, align: (center, center),
      circle(radius: 0.3cm, fill: C-coral) + txt(" bulatan = merah", size: 10.5pt),
      rect(width: 0.6cm, height: 0.6cm, radius: 2pt, fill: C-sky) + txt(" segi empat sama = biru", size: 10.5pt),
      polygon(fill: C-leaf, ..((0.36cm, 0pt), (0.72cm, 0.64cm), (0pt, 0.64cm))) + txt(" segi tiga = hijau", size: 10.5pt),
      rect(width: 0.8cm, height: 0.45cm, radius: 2pt, fill: C-sunny) + txt(" segi empat panjang = kuning", size: 10.5pt))
  ]
]
#pagebreak()

#pf(C-sky, "UNIT 3 • BENTUK DAN KEDUDUKAN")[
  #activity(C-sky, "C · Di mana Kiki?")[
    #task("JAWAB", "Tengok gambar. Bulatkan jawapan yang betul.")
    #itA("U3-A3-1")
    #v(6pt)
    #vspacebox(13cm, 3.4cm, {
      place(dx: 4.4cm, dy: 0.6cm, rect(width: 2.8cm, height: 2.2cm, radius: 10pt, stroke: 2.4pt + rgb("C7A97E"), fill: rgb("F3E4CF")))
      place(dx: 4.55cm, dy: 0.1cm, image("assets_local/kiki_wave.png", height: 1.9cm))
      place(dx: 1.2cm, dy: 2.4cm, circle(radius: 0.5cm, fill: C-leaf.lighten(55%), stroke: 1.8pt + C-leaf))
      place(dx: 9.6cm, dy: 1.0cm, circle(radius: 0.55cm, fill: C-mango.lighten(50%), stroke: 1.8pt + C-mango))
    })
    #v(2pt)
    #txt("(Kiki duduk di atas kotak mainan. Bola hijau di kiri, bola jingga di kanan.)", size: 9.5pt, fill: C-soft)
    #itA("U3-A3-2")
    #v(6pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("1. Bola jingga ada di sebelah", size: 12pt), choicesRow(("kiri", "kanan"), accent: C-sky))
    #v(4pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("2. Kiki ada di", size: 12pt), choicesRow(("atas", "bawah"), accent: C-sky))
    #txt("     (atas kotak / bawah kotak)", size: 9.5pt, fill: C-soft)
    #itA("U3-A3-3")
    #v(4pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("3. Bulatan merah (matahari) ada di", size: 12pt), choicesRow(("atas", "bawah"), accent: C-sky))
    #txt("     (atas kotak / bawah kotak)", size: 9.5pt, fill: C-soft)
  ]
  #v(10pt)
  #activity(C-sky, "D · Kiri dan kanan")[
    #task("TULIS", "Tulis kiri atau kanan pada garisan kosong.")
    #itA("U3-A4-1")
    #v(6pt)
    #grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (center + horizon, center, left + horizon),
      box(radius: 14pt, fill: rgb("FFF6E9"), inset: 6pt, image("assets_local/kiki_write.png", height: 2.7cm)),
      txt("Tangan Kiki memegang pensel di sebelah", size: 12pt), blankbox(w: 2.4cm))
    #itA("U3-A4-2")
    #v(6pt)
    #grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (left, center, left),
      txt("Bangkitkan tangan", size: 12pt), blankbox(w: 2.4cm), txt("apabila cikgu berkata 'tangan kanan'!", size: 11pt, fill: C-soft))
  ]
  #v(8pt)
  #bantuan("Untuk anak yang keliru kiri-kanan, ikat reben merah pada pergelangan tangan kanannya selama seminggu sebagai penanda.")
]
#pagebreak()

// ================= UNIT 4 — NOMBOR 1–5 (pp12–15) =================
#pf(C-mango, "UNIT 4 • NOMBOR 1 HINGGA 5")[
  #itA("U4")
  #pgA("U4")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-mango, "1, 2, 3, 4, 5 — Jom Kira!")
      v(4pt)
      txt("Kira satu per satu. Sentuh setiap benda", size: 12.5pt)
      txt("sambil sebut satu nombor — itulah kira betul.", size: 12.5pt)
    }, kikiCheer(3.6cm))
  #v(10pt)
  #activity(C-mango, "A · Kira dan padan")[
    #task("PADAN", "Kira benda dalam setiap kotak. Tarik garis kepada nombor yang betul.")
    #v(6pt)
    #let counts = (1, 2, 3, 4, 5)
    #let kinds = ((("apple", C-coral),), (("star", C-sunny), ("star", C-sunny)), (("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), (("leaf",), ("leaf",), ("leaf",), ("leaf",)), (("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky)))
    #let nums = (5, 2, 4, 1, 3)
    #for i in range(5) {
      itA("U4-A1-" + str(i + 1))
      grid(columns: (auto, 4cm, auto), column-gutter: 8pt, align: (right + horizon, center + horizon, left + horizon),
        box(fill: C-panel, radius: 10pt, inset: 8pt, objrow(kinds.at(i), sz: 0.6cm)),
        [],
        box(circle(radius: 0.55cm, fill: white, stroke: 1.8pt + C-mango, align(center + horizon, text(font: F-head, size: 14pt, fill: C-ink, weight: "bold", str(nums.at(i)))))))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-mango, "UNIT 4 • NOMBOR 1 HINGGA 5")[
  #activity(C-mango, "B · Jejak nombor 1 hingga 5")[
    #task("JEJAK", "Jejak nombor kelabu dengan pensel. Mula dari titik merah. Tulis sendiri dalam kotak.")
    #itA("U4-A2-1")
    #v(8pt)
    #for d in ("1", "2", "3", "4", "5") { traceRow(d, boxes: 3) ; v(7pt) }
  ]
  #v(6pt)
  #bantuan("Sebut setiap nombor semasa menulis: 'satu… dua… tiga…'. Ini mengukuhkan hubungan bentuk nombor–bunyi–bilangan.")
]
#pagebreak()

#pf(C-mango, "UNIT 4 • NOMBOR 1 HINGGA 5")[
  #activity(C-mango, "C · Kira dan tulis")[
    #task("KIRA", "Kira benda dalam setiap kotak. Tulis jumlahnya dalam kotak kecil.")
    #v(6pt)
    #let setsC = ((("balloon", C-coral), ("balloon", C-sky), ("balloon", C-leaf), ("balloon", C-mango)),
                 (("apple", C-coral), ("apple", C-coral), ("apple", C-coral)),
                 (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)),
                 (("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)),
                 (("block", C-teal), ("block", C-berry), ("block", C-teal), ("block", C-teal), ("block", C-berry)))
    #for i in range(5) {
      itA("U4-A3-" + str(i + 1))
      grid(columns: (auto, 1fr, auto), column-gutter: 8pt, align: (left + horizon, center + horizon, right + horizon),
        box(fill: C-panel, radius: 10pt, inset: 8pt, objrow(setsC.at(i), sz: 0.56cm)),
        [],
        wbox(sz: 1.0cm, accent: C-mango))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-mango, "UNIT 4 • NOMBOR 1 HINGGA 5")[
  #activity(C-mango, "D · Laluan nombor Kiki")[
    #task("PADAN", "Kiki nak ke bintang! Ikut nombor mengikut urutan 1 → 2 → 3 → 4 → 5. Tarik garis laluan dengan pensel.")
    #itA("U4-A4-1")
    #v(8pt)
    #align(center, vspacebox(6 * 1.42cm, 4 * 1.42cm, maze(4, 4, 1.42cm,
      ((0,0,4,0), (4,0,4,4), (4,4,0,4), (0,4,0,0), (0,6,3,6), (4.5,6,6,6),
       (1.5,1.5,1.5,6), (3.0,0,3.0,1.5), (3.0,3.0,3.0,6), (4.5,1.5,4.5,6),
       (0,1.5,1.5,1.5), (3,1.5,6,1.5), (0,3.0,1.5,3.0), (4.5,3.0,6,3.0), (0,4.5,3,4.5), (4.5,4.5,6,4.5)),
      cells: ((0,0,1,C-mango), (1,0,2,C-mango), (1,1,3,C-mango), (2,1,4,C-mango), (2,2,5,C-mango),
              (3,0,"apple",C-coral), (0,1,"sun",C-sunny), (1,2,"balloon",C-sky)),
      grass: ((0,2),(3,1),(3,2),(3,3),(0,3),(1,3)),
      accent: C-mango)))
    #v(4pt)
    #txt("Mula di nombor 1 (penjuru atas kiri). Bintang Kiki menunggu di petak terbawah!", size: 10.5pt, fill: C-soft)
  ]
]
#pagebreak()

#pf(C-mango, "UNIT 4 • NOMBOR 1 HINGGA 5")[
  #activity(C-mango, "E · Kira dan bulatkan")[
    #task("KIRA", "Kira benda. Bulatkan nombor yang betul.")
    #v(6pt)
    #let setsE = ((("flower", C-berry), ("flower", C-berry), ("flower", C-berry), ("flower", C-berry), ("flower", C-berry)),
                  (("star", C-sunny), ("star", C-sunny)),
                  (("block", C-leaf), ("block", C-leaf), ("block", C-leaf)),
                  (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)))
    #let optsE = ((4, 5, 6), (1, 2, 3), (2, 3, 4), (3, 4, 5))
    #for i in range(4) {
      itA("U4-A5-" + str(i + 1))
      grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: (left + horizon, center + horizon, right + horizon),
        box(fill: C-panel, radius: 10pt, inset: 8pt, objrow(setsE.at(i), sz: 0.56cm)),
        [],
        choicesRow(optsE.at(i), accent: C-mango))
      v(6pt)
    }
  ]
  #v(8pt)
  #cabaran(txt("Kira tingkap bilik kamu, cawan di dapur atau kasut di rak. Nombor berapa kamu dapat?", size: 10.5pt))
]
#pagebreak()

// ================= UNIT 5 — NOMBOR 6–10 & SIFAR (pp16–21) =================
#pf(C-coral, "UNIT 5 • NOMBOR 6–10 DAN SIFAR")[
  #itA("U5")
  #pgA("U5")
  #text(font: F-disp, size: 19pt, fill: C-coral, "6, 7, 8, 9, 10… dan Sifar!")
  #v(4pt)
  #txt("Kenalan baru kita: Bingkai Sepuluh — kotak dengan 10 petak yang membantu kita mengira dengan teratur.", size: 12.5pt)
  #v(8pt)
  #contoh(C-coral, {
    txt("Bilangan titik dalam bingkai = nombor. Ini bingkai dengan 6 titik:", size: 11.5pt)
    v(5pt)
    tenframe(6, accent: C-coral)
    v(5pt)
    txt("Kira baris atas: 1, 2, 3, 4, 5… kemudian baris bawah: 6. Jadi jumlahnya 6!", size: 11pt)
  })
  #v(10pt)
  #activity(C-coral, "A · Kira bingkai sepuluh")[
    #task("KIRA", "Kira titik dalam setiap bingkai. Tulis nombornya di kotak.")
    #v(6pt)
    #let frames = (7, 10, 8, 9, 6)
    #for i in range(5) {
      itA("U5-A1-" + str(i + 1))
      grid(columns: (auto, auto, auto), column-gutter: 12pt, align: (left + horizon, center, right + horizon),
        tenframe(frames.at(i), accent: C-coral), [], wbox(sz: 1.0cm, accent: C-coral))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-coral, "UNIT 5 • NOMBOR 6–10 DAN SIFAR")[
  #activity(C-coral, "B · Jejak nombor 6 hingga 10")[
    #task("JEJAK", "Jejak nombor kelabu, mula dari titik merah. Tulis sendiri dalam kotak.")
    #itA("U5-A2-1")
    #v(8pt)
    #for d in ("6", "7", "8", "9", "10") { traceRow(d, boxes: 3) ; v(7pt) }
  ]
  #v(4pt)
  #txt("'10' ditulis dengan dua angka: 1 dulu, kemudian 0.", size: 10.5pt, fill: C-soft)
]
#pagebreak()

#pf(C-coral, "UNIT 5 • NOMBOR 6–10 DAN SIFAR")[
  #activity(C-coral, "C · Kira dan padan 6 hingga 10")[
    #task("PADAN", "Kira benda dalam setiap kotak. Tarik garis kepada nombor yang betul.")
    #v(6pt)
    #let sets5 = ((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)),
                  (("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)),
                  (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)),
                  (("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal)),
                  (("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky)))
    #let nums5 = (10, 7, 9, 6, 8)
    #for i in range(5) {
      itA("U5-A3-" + str(i + 1))
      grid(columns: (auto, 4cm, auto), column-gutter: 8pt, align: (right + horizon, center + horizon, left + horizon),
        box(fill: C-panel, radius: 10pt, inset: 8pt, objrow(sets5.at(i), sz: 0.44cm)),
        [],
        box(circle(radius: 0.55cm, fill: white, stroke: 1.8pt + C-coral, align(center + horizon, text(font: F-head, size: 14pt, fill: C-ink, weight: "bold", str(nums5.at(i)))))))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-coral, "UNIT 5 • NOMBOR 6–10 DAN SIFAR")[
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-coral, "Sifar — Nombor Paling Keren!")
      v(4pt)
      txt("Sifar bermaksud TIADA langsung.", size: 12.5pt)
      txt("Pinggan kosong? Isinya sifar!", size: 12.5pt)
    }, kikiThink(3.4cm))
  #v(8pt)
  #contoh(C-coral, {
    grid(columns: (auto, auto, auto), column-gutter: 14pt, align: center + horizon,
      box(fill: C-panel, radius: 10pt, inset: 8pt, { objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.6cm); v(2pt); align(center, txt("3", size: 16pt, font: F-head, fill: C-ink, weight: "bold")) }),
      box(fill: C-panel, radius: 10pt, inset: 8pt, { objrow((("apple", C-coral),), sz: 0.6cm); v(2pt); align(center, txt("1", size: 16pt, font: F-head, fill: C-ink, weight: "bold")) }),
      box(fill: white, radius: 10pt, inset: 8pt, stroke: 1.6pt + C-guide, { objrow((), sz: 0.6cm); v(2pt); align(center, txt("0", size: 16pt, font: F-head, fill: C-coral, weight: "bold")) }))
    v(4pt)
    txt("Pinggan pertama ada 3 epal. Pinggan kedua ada 1 epal. Pinggan terakhir kosong — jumlahnya sifar, 0!", size: 11pt)
  })
  #v(10pt)
  #activity(C-coral, "D · Bilakah jumlahnya sifar?")[
    #task("JAWAB", "Bulatkan kotak yang jumlah bendanya sifar.")
    #itA("U5-A4-1")
    #v(6pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (left + horizon, right + horizon),
      grid(columns: 3, column-gutter: 12pt,
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("leaf",), ("leaf",)), sz: 0.58cm)),
        box(fill: white, radius: 10pt, inset: 7pt, stroke: 2.2pt + C-coral, objrow((), sz: 0.58cm)),
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("star", C-sunny),), sz: 0.58cm))),
      [])
    #itA("U5-A4-2")
    #v(6pt)
    #txt("Tuliskan satu keadaan di rumah kamu yang jumlahnya sifar:", size: 12pt)
    #aline(100%)
    #aline(100%)
  ]
]
#pagebreak()

#pf(C-coral, "UNIT 5 • NOMBOR 6–10 DAN SIFAR")[
  #activity(C-coral, "E · Kira dan bulatkan 6–10")[
    #task("KIRA", "Kira benda. Bulatkan nombor yang betul.")
    #v(6pt)
    #let setsE5 = ((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)),
                   (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)),
                   (("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)),
                   (("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-leaf), ("block", C-leaf)))
    #let optsE5 = ((6, 7, 8), (8, 9, 10), (5, 6, 7), (7, 8, 9))
    #for i in range(4) {
      itA("U5-A5-" + str(i + 1))
      grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: (left + horizon, center + horizon, right + horizon),
        box(fill: C-panel, radius: 10pt, inset: 8pt, objrow(setsE5.at(i), sz: 0.48cm)),
        [],
        choicesRow(optsE5.at(i), accent: C-coral))
      v(6pt)
    }
  ]
  #v(8pt)
  #bantuan("Jika anak masih mengira dengan sentuhan, biarkan. Kepentingan utama: setiap benda hanya dikira sekali (padanan satu-ke-satu).")
]
#pagebreak()

