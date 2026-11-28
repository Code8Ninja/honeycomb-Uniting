// ============================================================
// BIJAK — Langkah Pertama: PUPIL BOOK — pages 22–57 (part B)
// ============================================================
#import "lib_kiki.typ": *

// ================= UNIT 6 — LEBIH, KURANG, SAMA (pp22–25) =================
#pf(C-leaf, "UNIT 6 • LEBIH, KURANG, SAMA")[
  #itA("U6")
  #pgA("U6")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-leaf, "Lebih? Kurang? Sama?")
      v(4pt)
      txt("Kumpulan yang lebih banyak ada bilangan", size: 12.5pt)
      txt("lebih besar. Kumpulan yang sama banyak", size: 12.5pt)
      txt("ada bilangan yang sama.", size: 12.5pt)
    }, kikiThink(3.6cm))
  #v(10pt)
  #activity(C-leaf, "A · Lebih banyak atau kurang?")[
    #task("JAWAB", "Kira kedua-dua kumpulan. Bulatkan kumpulan yang diminta.")
    #v(6pt)
    #let cmpsets = (
      ((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), (("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), "Bulatkan yang LEBIH banyak"),
      ((("fish", C-sky), ("fish", C-sky)), (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), "Bulatkan yang LEBIH banyak"),
      ((("balloon", C-coral), ("balloon", C-coral), ("balloon", C-coral), ("balloon", C-coral)), (("balloon", C-coral), ("balloon", C-coral)), "Bulatkan yang KURANG"),
      ((("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",)), (("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",)), "Bulatkan yang KURANG"),
    )
    #for i in range(4) {
      itA("U6-A1-" + str(i + 1))
      grid(columns: (1fr, auto, 1fr), column-gutter: 10pt, align: (right + horizon, center + horizon, left + horizon),
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow(cmpsets.at(i).at(0), sz: 0.44cm)),
        txt("atau", size: 10.5pt, fill: C-soft),
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow(cmpsets.at(i).at(1), sz: 0.44cm)))
      align(center, txt(cmpsets.at(i).at(2), size: 10.5pt, font: F-head, fill: C-leaf, weight: "bold"))
      v(7pt)
    }
  ]
]
#pagebreak()

#pf(C-leaf, "UNIT 6 • LEBIH, KURANG, SAMA")[
  #activity(C-leaf, "B · Jadikan sama banyak")[
    #task("WARNA", "Lukis benda tambahan dalam kotak B supaya kedua-dua kotak ada benda yang SAMA banyak.")
    #itA("U6-A2-1")
    #v(6pt)
    #grid(columns: (1fr, 1fr), column-gutter: 12pt,
      box(fill: C-panel, radius: 10pt, inset: 8pt, { objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.6cm); v(2pt); align(center, txt("kotak A", size: 10pt, fill: C-soft)) }),
      box(fill: white, radius: 10pt, inset: 8pt, stroke: 1.6pt + C-guide, { objrow((("apple", C-coral), ("apple", C-coral)), sz: 0.6cm); v(2pt); align(center, txt("kotak B — lukis di sini", size: 10pt, fill: C-soft)) }))
    #itA("U6-A2-2")
    #v(8pt)
    #grid(columns: (1fr, 1fr), column-gutter: 12pt,
      box(fill: C-panel, radius: 10pt, inset: 8pt, { objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.55cm); v(2pt); align(center, txt("kotak A", size: 10pt, fill: C-soft)) }),
      box(fill: white, radius: 10pt, inset: 8pt, stroke: 1.6pt + C-guide, { objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.55cm); v(2pt); align(center, txt("kotak B — lukis di sini", size: 10pt, fill: C-soft)) }))
  ]
  #v(10pt)
  #activity(C-leaf, "C · Garis nombor")[
    #task("JAWAB", "Garis nombor ialah jalan nombor. Nombor mana yang dibulatkan? Tulis jawapannya.")
    #itA("U6-A3-1")
    #v(8pt)
    #numline(0, 10, marks: (3,), accent: C-leaf)
    #v(4pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 8pt, txt("Nombor yang dibulatkan =", size: 12pt), blankbox(w: 1.6cm))
    #txt("   (soalan 1)", size: 9.5pt, fill: C-soft)
    #itA("U6-A3-2")
    #v(8pt)
    #numline(0, 10, marks: (8,), accent: C-leaf)
    #v(4pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 8pt, txt("Nombor yang dibulatkan =", size: 12pt), blankbox(w: 1.6cm))
    #txt("   (soalan 2)", size: 9.5pt, fill: C-soft)
    #itA("U6-A3-3")
    #v(8pt)
    #numline(0, 10, marks: (5,), accent: C-leaf)
    #v(4pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 8pt, txt("Nombor yang dibulatkan =", size: 12pt), blankbox(w: 1.6cm))
    #txt("   (soalan 3)", size: 9.5pt, fill: C-soft)
  ]
]
#pagebreak()

#pf(C-leaf, "UNIT 6 • LEBIH, KURANG, SAMA")[
  #activity(C-leaf, "D · Nombor yang hilang")[
    #task("TULIS", "Tulis nombor yang hilang pada kotak kosong.")
    #v(6pt)
    #itA("U6-A4-1")
    #seqRow((1, 2, none, 4, 5), accent: C-leaf)
    #v(7pt)
    #itA("U6-A4-2")
    #seqRow((6, none, 8, 9, 10), accent: C-leaf)
    #v(7pt)
    #itA("U6-A4-3")
    #seqRow((7, 8, none, 10), accent: C-leaf)
  ]
  #v(10pt)
  #activity(C-leaf, "E · Susun dari kecil ke besar")[
    #task("TULIS", "Tulis semula nombor ini dari yang paling KECIL kepada yang paling BESAR.")
    #itA("U6-A5-1")
    #v(6pt)
    #grid(columns: (auto, auto), column-gutter: 12pt, align: (center + horizon, center),
      box(fill: C-panel, radius: 10pt, inset: 6pt, txt("4,  2,  5", size: 15pt, font: F-head, weight: "bold")),
      grid(columns: 3, column-gutter: 8pt, eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm)))
    #itA("U6-A5-2")
    #v(8pt)
    #grid(columns: (auto, auto), column-gutter: 12pt, align: (center + horizon, center),
      box(fill: C-panel, radius: 10pt, inset: 6pt, txt("9,  1,  7", size: 15pt, font: F-head, weight: "bold")),
      grid(columns: 3, column-gutter: 8pt, eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm)))
  ]
  #v(10pt)
  #activity(C-leaf, "F · Kira maju, kira mundur")[
    #task("TULIS", "Kira maju dan mundur. Tulis nombor yang hilang.")
    #itA("U6-A6-1")
    #v(6pt)
    #seqRow((3, 4, none, 6, 7), accent: C-leaf)
    #txt("(kira maju)", size: 9.5pt, fill: C-soft)
    #itA("U6-A6-2")
    #v(6pt)
    #seqRow((10, 9, none, 7, 6), accent: C-leaf)
    #txt("(kira mundur)", size: 9.5pt, fill: C-soft)
  ]
]
#pagebreak()

// ================= UNIT 7 — RUMAH NOMBOR & TAMBAH (pp26–33) =================
#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #itA("U7")
  #pgA("U7")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-sunny.darken(10%), "Rumah Nombor Kita")
      v(4pt)
      txt("Nombor besar boleh dipecahkan kepada", size: 12.5pt)
      txt("dua bahagian kecil. Contoh: 3 ialah 2 dan 1.", size: 12.5pt)
      txt("Ini disebut rumah nombor!", size: 12.5pt)
    }, kikiCheer(3.6cm))
  #v(10pt)
  #contoh(C-sunny, {
    grid(columns: (auto, 1fr), column-gutter: 12pt, align: (center + horizon, left + horizon),
      bondhouse(tv: 3, lv: 2, rv: 1, accent: C-sunny),
      [
        #txt("Atap rumah ialah JUMLAH: 3.", size: 11.5pt)
        #txt("Bilik bawah ialah BAHAGIAN: 2 dan 1.", size: 11.5pt)
        #txt("Kira semula: 2 dan 1 bersama menjadi 3. Betul!", size: 11.5pt)
      ])
  })
  #v(10pt)
  #activity(C-sunny, "A · Lengkapkan rumah nombor")[
    #task("TULIS", "Tulis nombor yang hilang dalam bulatan kosong.")
    #v(6pt)
    #itA("U7-A2-1")
    #bondhouse(tv: 5, lv: 2, rv: none, accent: C-sunny)
    #v(4pt)
    #itA("U7-A2-2")
    #bondhouse(tv: 4, lv: none, rv: 1, accent: C-sunny)
    #v(4pt)
    #itA("U7-A2-3")
    #bondhouse(tv: 6, lv: 4, rv: none, accent: C-sunny)
    #v(4pt)
    #itA("U7-A2-4")
    #bondhouse(tv: 3, lv: none, rv: 2, accent: C-sunny)
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #contoh(C-sunny, {
    txt("Menambah = menggabungkan dua kumpulan menjadi satu.", size: 11.5pt)
    v(5pt)
    grid(columns: (auto, auto, auto), column-gutter: 10pt, align: center + horizon,
      box(fill: C-panel, radius: 10pt, inset: 8pt, objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.6cm)),
      txt("+", size: 18pt, font: F-head, fill: C-ink, weight: "bold"),
      box(fill: C-panel, radius: 10pt, inset: 8pt, objrow((("apple", C-coral), ("apple", C-coral)), sz: 0.6cm)))
    v(5pt)
    txt("Langkah 1: Kira kumpulan pertama: 1, 2, 3.", size: 11pt)
    txt("Langkah 2: Kira kumpulan kedua: 1, 2.", size: 11pt)
    txt("Langkah 3: Kira SEMUA bersama: 1, 2, 3, 4, 5. Jumlahnya 5!", size: 11pt)
    v(4pt)
    text(font: F-head, size: 16pt, fill: C-sunny.darken(15%), weight: "bold", "3 + 2 = 5")
    v(2pt)
    txt("Tanda + bermaksud tambah (gabung). Tanda = bermaksud sama dengan (jumlahnya).", size: 10.5pt, fill: C-soft)
  })
  #v(10pt)
  #activity(C-sunny, "B · Tambah bergambar")[
    #task("KIRA", "Kira kedua-dua kumpulan, kemudian kira semua bersama. Tulis jumlahnya.")
    #v(6pt)
    #let addL = ((("balloon", C-sky), ("balloon", C-sky)), (("balloon", C-sky),), (("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), (("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)))
    #let addR = ((("apple", C-coral),), (("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), (("leaf",),), (("block", C-teal), ("block", C-teal)))
    #let addEq = ((2, "+", 1), (1, "+", 3), (3, "+", 1), (4, "+", 2))
    #for i in range(4) {
      itA("U7-A4-" + str(i + 1))
      grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (right + horizon, center + horizon, left + horizon),
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow(addL.at(i), sz: 0.55cm)),
        txt("+", size: 17pt, font: F-head, fill: C-ink, weight: "bold"),
        box(fill: C-panel, radius: 10pt, inset: 7pt, objrow(addR.at(i), sz: 0.55cm)))
      v(4pt)
      align(center, eq(addEq.at(i).at(0), "+", addEq.at(i).at(1), none))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #contoh(C-sunny, {
    txt("Tambah dengan garis nombor: melompat ke depan!", size: 11.5pt)
    v(5pt)
    numline(0, 10, jump: (2, 5), accent: C-sunny)
    v(4pt)
    txt("Mula di 2. Lompat 3 langkah ke depan: 3, 4, 5. Berhenti di 5.", size: 11pt)
    v(3pt)
    text(font: F-head, size: 16pt, fill: C-sunny.darken(15%), weight: "bold", "2 + 3 = 5")
  })
  #v(10pt)
  #activity(C-sunny, "C · Lompat pada garis nombor")[
    #task("KIRA", "Tengok lompatan pada garis nombor. Tulis ayat tambah yang betul dan jumlahnya.")
    #itA("U7-A5-1")
    #v(8pt)
    #numline(0, 10, jump: (1, 4), accent: C-sunny)
    #v(4pt)
    #align(center, eq(1, "+", 3, none))
    #itA("U7-A5-2")
    #v(8pt)
    #numline(0, 10, jump: (4, 8), accent: C-sunny)
    #v(4pt)
    #align(center, eq(4, "+", 4, none))
    #itA("U7-A5-3")
    #v(8pt)
    #numline(0, 10, jump: (3, 7), accent: C-sunny)
    #v(4pt)
    #align(center, eq(3, "+", 4, none))
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #activity(C-sunny, "D · Cerita tambah")[
    #task("JAWAB", "Dengar cerita, tengok gambar, tulis ayat tambah dan jawapannya.")
    #itA("U7-A6-1")
    #v(4pt)
    #txt("Kiki ada 2 epal. Ibu beri lagi 3 epal. Berapa epal Kiki sekarang?", size: 12.5pt, font: F-head, fill: C-ink, weight: "bold")
    #v(5pt)
    #grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (right + horizon, center + horizon, left + horizon),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("apple", C-coral), ("apple", C-coral)), sz: 0.55cm)),
      txt("+", size: 16pt, font: F-head, weight: "bold"),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.55cm)))
    #v(4pt)
    #align(center, eq(2, "+", 3, none))
    #itA("U7-A6-2")
    #v(8pt)
    #txt("Ada 4 bintang di langit. Kawan Kiki lukis 2 bintang lagi. Berapa bintang semuanya?", size: 12.5pt, font: F-head, fill: C-ink, weight: "bold")
    #v(5pt)
    #grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (right + horizon, center + horizon, left + horizon),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.5cm)),
      txt("+", size: 16pt, font: F-head, weight: "bold"),
      box(fill: white, radius: 10pt, inset: 7pt, stroke: 1.6pt + C-guide, txt("lukis 2 bintang di sini", size: 10pt, fill: C-soft)))
    #v(4pt)
    #align(center, eq(4, "+", 2, none))
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #activity(C-sunny, "E · Rumah nombor 10")[
    #task("TULIS", "Semua rumah ini jumlahnya 10. Lengkapkan bahagian yang kosong.")
    #v(6pt)
    #let tens = ((1, none), (2, none), (3, none), (4, none), (5, none), (none, 4))
    #for i in range(0, 6, step: 2) {
      itA("U7-A7-" + str(i + 1))
      itA("U7-A7-" + str(i + 2))
      grid(columns: (1fr, 1fr), column-gutter: 10pt,
        bondhouse(tv: 10, lv: tens.at(i).at(0), rv: tens.at(i).at(1), accent: C-sunny, sz: 0.78cm),
        bondhouse(tv: 10, lv: tens.at(i + 1).at(0), rv: tens.at(i + 1).at(1), accent: C-sunny, sz: 0.78cm))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • RUMAH NOMBOR DAN TAMBAH")[
  #activity(C-sunny, "F · Latihan tambah")[
    #task("TULIS", "Tulis jawapan pada kotak. Boleh kira dengan jari atau gambar di fikiran kamu!")
    #v(8pt)
    #let facts = ((2, 2), (5, 1), (3, 3), (2, 5), (4, 4), (6, 3), (1, 8), (7, 2))
    #grid(columns: 2, row-gutter: 14pt, column-gutter: 16pt, align: (left, left),
      ..range(8).map(i => {
        itA("U7-A8-" + str(i + 1))
        eq(facts.at(i).at(0), "+", facts.at(i).at(1), none)
      }))
  ]
  #v(10pt)
  #activity(C-sunny, "G · Pancaran nombor")[
    #task("JOM", "Jejak laluan dari 1 hingga 10 tanpa mengangkat pensel. Sebut setiap nombor dengan kuat!")
    #itA("U7-A10-1")
    #v(8pt)
    #let path = ((0,0,1),(1,0,2),(2,0,3),(2,1,4),(1,1,5),(0,1,6),(0,2,7),(1,2,8),(2,2,9),(1,3,10))
    #align(center, vspacebox(3 * 1.3cm, 4 * 1.3cm, {
      for p in path {
        let (c, r, n) = p
        place(dx: c * 1.3cm, dy: r * 1.3cm, box(width: 1.3cm, height: 1.3cm, align(center + horizon,
          box(circle(radius: 0.52cm, fill: C-sunny.lighten(80%), stroke: 1.6pt + C-sunny, align(center + horizon, text(font: F-head, size: 13pt, fill: C-ink, weight: "bold", str(n))))))))
      }
    }))
  ]
]
#pagebreak()

#pf(C-sunny, "UNIT 7 • TAMBAH: WARNA IKUT JUMLAH")[
  #activity(C-sunny, "H · Warna ikut jumlah")[
    #task("WARNA", "Kira setiap ayat tambah. Warnakan bentuk itu mengikut kunci warna jumlahnya.")
    #v(6pt)
    #txt("Kunci: jumlah 3 = merah · jumlah 4 = biru · jumlah 5 = kuning · jumlah 6 = hijau", size: 11pt, font: F-head, fill: C-sunny.darken(15%), weight: "bold")
    #v(8pt)
    #let colorSums = ((2, 1), (3, 2), (2, 2), (5, 1), (4, 2), (3, 3))
    #grid(columns: 3, row-gutter: 16pt, column-gutter: 16pt, align: center + horizon,
      ..range(6).map(i => {
        itA("U7-A9-" + str(i + 1))
        box(fill: C-panel, radius: 12pt, inset: 8pt, align(center, {
          if i == 0 { circle(radius: 0.62cm, fill: white, stroke: 2pt + C-guide) }
          else if i == 1 { rect(width: 1.15cm, height: 1.15cm, radius: 5pt, fill: white, stroke: 2pt + C-guide) }
          else if i == 2 { polygon.regular(vertices: 5, size: 1.15cm, fill: white, stroke: 2pt + C-guide) }
          else if i == 3 { polygon(fill: white, stroke: 2pt + C-guide, ..((0.66cm, 0pt), (1.32cm, 1.15cm), (0pt, 1.15cm))) }
          else if i == 4 { ellipse(width: 1.35cm, height: 1.0cm, fill: white, stroke: 2pt + C-guide) }
          else { rect(width: 1.4cm, height: 0.85cm, radius: 5pt, fill: white, stroke: 2pt + C-guide) }
          v(4pt)
          eq(colorSums.at(i).at(0), "+", colorSums.at(i).at(1))
        }))
      }))
  ]
]
#pagebreak()

// ================= UNIT 8 — TOLAK (pp34–39) =================
#pf(C-berry, "UNIT 8 • TOLAK")[
  #itA("U8")
  #pgA("U8")
  #grid(columns: (1fr, auto), column-gutter: 10pt, align: (left, right + horizon), {
      text(font: F-disp, size: 19pt, fill: C-berry, "Tolak — Ambil Pergi!")
      v(4pt)
      txt("Menolak bermaksud mengambil beberapa benda", size: 12.5pt)
      txt("pergi. Yang tinggal itulah jawapannya.", size: 12.5pt)
    }, kikiThink(3.6cm))
  #v(10pt)
  #contoh(C-berry, {
    txt("Kiki ada 5 epal. Dia makan 2 epal (tanda silang). Berapa yang tinggal?", size: 11.5pt)
    v(5pt)
    { for j in range(5) { if j == 1 or j == 3 { h(12pt); crossed("apple", 0.6cm, col: C-coral) } else { h(12pt); obj("apple", 0.6cm, col: C-coral) } } }
    v(2pt)
    txt("(2 epal disilang kerana dimakan)", size: 10pt, fill: C-soft)
    v(4pt)
    txt("Langkah 1: Kira semua: 1, 2, 3, 4, 5.", size: 11pt)
    txt("Langkah 2: Silang yang diambil pergi: 2.", size: 11pt)
    txt("Langkah 3: Kira yang tinggal: 1, 2, 3. Tinggal 3!", size: 11pt)
    v(4pt)
    text(font: F-head, size: 16pt, fill: C-berry, weight: "bold", "5 – 2 = 3")
    txt("Tanda – bermaksud tolak (ambil pergi).", size: 10.5pt, fill: C-soft)
  })
  #v(10pt)
  #activity(C-berry, "A · Tolak bergambar")[
    #task("KIRA", "Kira semua, tengok yang disilang, kemudian tulis jawapannya.")
    #v(6pt)
    #let subA = (
      ((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), (2,), 4, 1),
      ((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), (1, 3), 5, 2),
      ((("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), (0,), 3, 1),
      ((("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky)), (2, 4), 6, 2),
    )
    #for i in range(4) {
      itA("U8-A2-" + str(i + 1))
      let all = subA.at(i).at(0)
      let crossIdx = subA.at(i).at(1)
      let a = subA.at(i).at(2)
      let b = subA.at(i).at(3)
      { for j in range(all.len()) { if j > 0 { h(10pt) }; if crossIdx.contains(j) { crossed(all.at(j).at(0), 0.55cm, col: all.at(j).at(1)) } else { obj(all.at(j).at(0), 0.55cm, col: all.at(j).at(1)) } } }
      v(4pt)
      align(center, eq(a, "–", b, none))
      v(6pt)
    }
  ]
]
#pagebreak()

#pf(C-berry, "UNIT 8 • TOLAK")[
  #contoh(C-berry, {
    txt("Tolak juga boleh membanding: 'berapa lebih'?  Kiki ada 5 epal, Abu ada 3 belon.", size: 11.5pt)
    v(5pt)
    grid(columns: (auto, auto), column-gutter: 16pt, align: center + horizon,
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.5cm)),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky)), sz: 0.5cm)))
    v(4pt)
    txt("Padankan satu-satu. Epal yang tiada pasangan ialah beza. Kira: 5 – 3 = 2.", size: 11pt)
    v(2pt)
    text(font: F-head, size: 15pt, fill: C-berry, weight: "bold", "Kiki ada 2 lebih epal.")
  })
  #v(10pt)
  #activity(C-berry, "B · Berapa lebih?")[
    #task("KIRA", "Padankan satu-satu dalam fikiran. Tulis beza pada kotak.")
    #itA("U8-A3-1")
    #v(5pt)
    #txt("Bintang: 4 · Daun: 2", size: 12pt, font: F-head, fill: C-ink, weight: "bold")
    #grid(columns: (auto, auto), column-gutter: 14pt,
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.5cm)),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("leaf",), ("leaf",)), sz: 0.5cm)))
    #v(4pt)
    #align(center, eq(4, "–", 2, none))
    #txt("(bintang lebih banyak daripada daun)", size: 10.5pt, fill: C-soft)
    #itA("U8-A3-2")
    #v(8pt)
    #txt("Ikan: 6 · Blok: 4", size: 12pt, font: F-head, fill: C-ink, weight: "bold")
    #grid(columns: (auto, auto), column-gutter: 14pt,
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), sz: 0.45cm)),
      box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal)), sz: 0.45cm)))
    #v(4pt)
    #align(center, eq(6, "–", 4, none))
  ]
]
#pagebreak()

#pf(C-berry, "UNIT 8 • TOLAK")[
  #contoh(C-berry, {
    txt("Tolak pada garis nombor: melompat ke BELAKANG.", size: 11.5pt)
    v(5pt)
    numline(0, 10, jump: (5, 3), accent: C-berry)
    v(4pt)
    txt("Mula di 5. Lompat 2 langkah ke belakang: 4, 3. Berhenti di 3.", size: 11pt)
    v(3pt)
    text(font: F-head, size: 16pt, fill: C-berry, weight: "bold", "5 – 2 = 3")
  })
  #v(10pt)
  #activity(C-berry, "C · Lompat ke belakang")[
    #task("KIRA", "Tengok lompatan mundur. Tulis ayat tolak dan jawapannya.")
    #itA("U8-A4-1")
    #v(8pt)
    #numline(0, 10, jump: (7, 4), accent: C-berry)
    #v(4pt)
    #align(center, eq(7, "–", 3, none))
    #itA("U8-A4-2")
    #v(8pt)
    #numline(0, 10, jump: (9, 6), accent: C-berry)
    #v(4pt)
    #align(center, eq(9, "–", 3, none))
    #itA("U8-A4-3")
    #v(8pt)
    #numline(0, 10, jump: (8, 5), accent: C-berry)
    #v(4pt)
    #align(center, eq(8, "–", 3, none))
  ]
]
#pagebreak()

#pf(C-berry, "UNIT 8 • TOLAK")[
  #activity(C-berry, "D · Cerita tolak")[
    #task("JAWAB", "Dengar cerita, tengok gambar, tulis ayat tolak dan jawapannya.")
    #itA("U8-A5-1")
    #v(4pt)
    #txt("Kiki ada 6 kek bunga. Dia makan 2 kek. Berapa kek yang tinggal?", size: 12.5pt, font: F-head, fill: C-ink, weight: "bold")
    #v(5pt)
    #objrow((("flower", C-berry), ("flower", C-berry), ("flower", C-berry), ("flower", C-berry), ("flower", C-berry), ("flower", C-berry)), sz: 0.5cm)
    #txt("(bayangkan 2 kek dimakan — silang dalam fikiran!)", size: 10pt, fill: C-soft)
    #v(4pt)
    #align(center, eq(6, "–", 2, none))
    #itA("U8-A5-2")
    #v(8pt)
    #txt("Ada 10 bebola di bakul. 3 bebola dibawa pergi bermain. Berapa yang tinggal di bakul?", size: 12.5pt, font: F-head, fill: C-ink, weight: "bold")
    #v(5pt)
    #align(center, eq(10, "–", 3, none))
    #v(4pt)
    #txt("Kira dengan jari: mula pada 10, lipat 3 jari, kira yang tinggal.", size: 10.5pt, fill: C-soft)
  ]
  #v(10pt)
  #bantuan("Jika anak keliru, gunakan objek sebenar: 6 biskut, ambil 2 pergi, kira yang tinggal bersama. Konkrit dahulu, gambar kemudian, nombor akhirnya.")
]
#pagebreak()

#pf(C-berry, "UNIT 8 • TOLAK")[
  #activity(C-berry, "E · Latihan tolak")[
    #task("TULIS", "Tulis jawapan pada kotak. Ingat: tolak = ambil pergi!")
    #v(8pt)
    #let subs = ((3, 1), (4, 2), (5, 4), (6, 3), (7, 2), (8, 5), (9, 6), (10, 4))
    #grid(columns: 2, row-gutter: 14pt, column-gutter: 16pt, align: (left, left),
      ..range(8).map(i => {
        itA("U8-A6-" + str(i + 1))
        eq(subs.at(i).at(0), "–", subs.at(i).at(1), none)
      }))
  ]
  #v(10pt)
  #activity(C-berry, "F · Warna ikut jawapan tolak")[
    #task("WARNA", "Kira setiap ayat tolak. Warnakan bentuk mengikut kunci: jawapan 2 = merah · 3 = kuning · 4 = hijau · 5 = biru")
    #v(8pt)
    #let subColors = ((3, 1), (5, 2), (6, 2), (7, 2), (4, 1), (8, 3))
    #grid(columns: 3, row-gutter: 14pt, column-gutter: 16pt, align: center + horizon,
      ..range(6).map(i => {
        itA("U8-A7-" + str(i + 1))
        box(fill: C-panel, radius: 12pt, inset: 8pt, align(center, {
          if i == 0 { circle(radius: 0.6cm, fill: white, stroke: 2pt + C-guide) }
          else if i == 1 { rect(width: 1.1cm, height: 1.1cm, radius: 5pt, fill: white, stroke: 2pt + C-guide) }
          else if i == 2 { polygon.regular(vertices: 5, size: 1.1cm, fill: white, stroke: 2pt + C-guide) }
          else if i == 3 { polygon(fill: white, stroke: 2pt + C-guide, ..((0.63cm, 0pt), (1.26cm, 1.1cm), (0pt, 1.1cm))) }
          else if i == 4 { ellipse(width: 1.3cm, height: 0.95cm, fill: white, stroke: 2pt + C-guide) }
          else { rect(width: 1.35cm, height: 0.8cm, radius: 5pt, fill: white, stroke: 2pt + C-guide) }
          v(4pt)
          eq(subColors.at(i).at(0), "–", subColors.at(i).at(1))
        }))
      }))
  ]
]
#pagebreak()

// ================= UNIT 9 — MATEMATIK SETIAP HARI (pp40–43) =================
#pf(C-indigo, "UNIT 9 • MATEMATIK SETIAP HARI")[
  #itA("U9")
  #pgA("U9")
  #text(font: F-disp, size: 19pt, fill: C-indigo, "Matematik Ada di Mana-mana!")
  #v(4pt)
  #txt("Panjang, tinggi, berat, waktu, kumpulan — setiap hari kita menggunakan matematik tanpa sedar!", size: 12.5pt)
  #v(10pt)
  #activity(C-indigo, "A · Panjang dan tinggi")[
    #task("JAWAB", "Bulatkan pensel yang PALING PANJANG. Buat tanda pada pensel yang PALING PENDEK.")
    #itA("U9-A1-1")
    #itA("U9-A1-2")
    #v(8pt)
    #vspacebox(13cm, 3.4cm, {
      place(dx: 0.8cm, dy: 0.1cm, rotate(90deg, rect(width: 0.55cm, height: 3.0cm, radius: 8pt, fill: C-mango.lighten(60%), stroke: 1.6pt + C-mango)))
      place(dx: 3.4cm, dy: 0.55cm, rotate(90deg, rect(width: 0.55cm, height: 2.0cm, radius: 8pt, fill: C-teal.lighten(60%), stroke: 1.6pt + C-teal)))
      place(dx: 6.0cm, dy: 0.95cm, rotate(90deg, rect(width: 0.55cm, height: 1.2cm, radius: 8pt, fill: C-sky.lighten(60%), stroke: 1.6pt + C-sky)))
      place(dx: 1.5cm, dy: 0.1cm, txt("A", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      place(dx: 4.1cm, dy: 0.5cm, txt("B", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      place(dx: 6.7cm, dy: 0.9cm, txt("C", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
    })
    #v(4pt)
    #txt("Petunjuk: ukur setiap pensel dengan jari atau alat pembaris kecil kamu.", size: 10pt, fill: C-soft)
    #v(8pt)
    #task("JAWAB", "Bulatkan pokok yang PALING TINGGI.")
    #itA("U9-A2-1")
    #v(6pt)
    #vspacebox(12cm, 3.0cm, {
      place(dx: 1.0cm, dy: 0.75cm, rect(width: 0.5cm, height: 1.6cm, radius: 4pt, fill: rgb("8B5A2B")))
      place(dx: 0.45cm, dy: 0.05cm, circle(radius: 0.62cm, fill: C-leaf.lighten(50%), stroke: 1.6pt + C-leaf))
      place(dx: 4.6cm, dy: 0.55cm, rect(width: 0.5cm, height: 2.2cm, radius: 4pt, fill: rgb("8B5A2B")))
      place(dx: 4.05cm, dy: 0.1cm, circle(radius: 0.62cm, fill: C-leaf.lighten(50%), stroke: 1.6pt + C-leaf))
      place(dx: 8.2cm, dy: 1.35cm, rect(width: 0.5cm, height: 1.2cm, radius: 4pt, fill: rgb("8B5A2B")))
      place(dx: 7.65cm, dy: 0.9cm, circle(radius: 0.62cm, fill: C-leaf.lighten(50%), stroke: 1.6pt + C-leaf))
      place(dx: 1.2cm, dy: 2.55cm, txt("A", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
      place(dx: 4.8cm, dy: 2.55cm, txt("B", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
      place(dx: 8.4cm, dy: 2.55cm, txt("C", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
    })
  ]
]
#pagebreak()

#pf(C-indigo, "UNIT 9 • MATEMATIK SETIAP HARI")[
  #activity(C-indigo, "B · Berat: berat atau ringan?")[
    #task("JAWAB", "Tengok timbangan. Bulatkan benda yang PALING BERAT.")
    #itA("U9-A3-1")
    #v(8pt)
    #vspacebox(13.5cm, 3.4cm, {
      place(dx: 1.0cm, dy: 1.2cm, line(start: (0pt, 0.5cm), end: (9cm, -0.4cm), stroke: 3pt + rgb("8B5A2B")))
      place(dx: 5.0cm, dy: 1.8cm, polygon(fill: rgb("8B5A2B"), ..((0cm, 0.6cm), (0.6cm, 0cm), (-0.6cm, 0cm))))
      place(dx: 0.7cm, dy: 0.35cm, ellipse(width: 1.3cm, height: 1.0cm, fill: C-leaf.lighten(40%), stroke: 1.8pt + C-leaf))
      place(dx: 9.1cm, dy: 0.2cm, ellipse(width: 1.0cm, height: 0.7cm, fill: C-sky.lighten(55%), stroke: 1.8pt + C-sky))
      place(dx: 0.4cm, dy: 1.45cm, txt("tembikai", size: 10pt, fill: C-ink))
      place(dx: 9.0cm, dy: 1.05cm, txt("belon", size: 10pt, fill: C-ink))
    })
    #itA("U9-A3-2")
    #v(6pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("Mana yang lebih ringan? Bulatkan:", size: 12pt), choicesRow(("tembikai", "belon"), accent: C-indigo))
  ]
  #v(10pt)
  #activity(C-indigo, "C · Waktu harian")[
    #task("JAWAB", "Tengok langit pada setiap gambar. Bulatkan waktu yang betul.")
    #itA("U9-A4-1")
    #v(5pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, right),
      objSun(1.0cm), choicesRow(("pagi", "tengah hari", "malam"), accent: C-indigo))
    #txt("(matahari muncul di sebelah ufuk)", size: 9.5pt, fill: C-soft)
    #itA("U9-A4-2")
    #v(5pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, right),
      objSun(1.0cm), choicesRow(("pagi", "tengah hari", "malam"), accent: C-indigo))
    #txt("(matahari betul-betul di tengah langit)", size: 9.5pt, fill: C-soft)
    #itA("U9-A4-3")
    #v(5pt)
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (center + horizon, right),
      box(width: 1.0cm, height: 1.0cm, place(top + left, { place(dx: 0.12cm, dy: 0.12cm, circle(radius: 0.36cm, fill: C-indigo.lighten(45%))); place(dx: 0.62cm, dy: 0.2cm, obj("star", 0.3cm)) })),
      choicesRow(("pagi", "tengah hari", "malam"), accent: C-indigo))
    #txt("(bulan dan bintang di langit gelap)", size: 9.5pt, fill: C-soft)
  ]
]
#pagebreak()

#pf(C-indigo, "UNIT 9 • MATEMATIK SETIAP HARI")[
  #activity(C-indigo, "D · Kumpul dan susun")[
    #task("PADAN", "Tarik garis: benda bersegi empat sama masuk Kotak, benda berbentuk bulat masuk Bakul.")
    #itA("U9-A5-1")
    #v(6pt)
    #grid(columns: (1fr, 3cm, 1fr), column-gutter: 8pt, align: (right + horizon, center + horizon, left + horizon),
      grid(columns: 3, row-gutter: 8pt, column-gutter: 10pt,
        obj("block", 0.62cm), obj("balloon", 0.62cm, col: C-coral), obj("block", 0.62cm, col: C-sky),
        obj("balloon", 0.62cm, col: C-leaf), obj("block", 0.62cm, col: C-berry), obj("balloon", 0.62cm, col: C-sunny)),
      [],
      grid(columns: 1, row-gutter: 10pt, align: center,
        box(fill: C-sky.lighten(88%), radius: 10pt, inset: 6pt, txt("KOTAK", size: 11pt, font: F-head, fill: C-sky, weight: "bold")),
        box(fill: C-coral.lighten(88%), radius: 10pt, inset: 6pt, txt("BAKUL", size: 11pt, font: F-head, fill: C-coral, weight: "bold"))))
    #txt("(blok = bersegi empat sama, belon = bulat)", size: 9.5pt, fill: C-soft)
  ]
  #v(10pt)
  #activity(C-indigo, "E · Mainan kegemaran 1A")[
    #task("KIRA", "Ini data mainan murid 1A. Kira dan jawab.")
    #itA("U9-A6-1")
    #v(6pt)
    #picto((("Belon", "balloon", C-mango, 6), ("Ikan mainan", "fish", C-sky, 3), ("Blok", "block", C-teal, 4)), 6)
    #v(8pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("1. Mainan paling banyak ialah", size: 12pt), blankbox(w: 2.6cm))
    #itA("U9-A6-2")
    #v(5pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("2. Ada berapa ikan mainan?", size: 12pt), blankbox(w: 1.6cm))
    #itA("U9-A6-3")
    #v(5pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, center),
      txt("3. Belon ada 6, ikan ada 3. Belon lebih", size: 12pt), blankbox(w: 1.6cm), h(6pt), txt("(6 – 3 = __)", size: 10.5pt, fill: C-soft))
  ]
  #v(8pt)
  #bantuan("Untuk soalan 3, padankan gambar belon dan ikan satu-satu pada graf. Beza = benda yang tiada pasangan.")
]
#pagebreak()

// ================= ULANG KAJI (pp44–45) =================
#pf(C-mango, "ULANG KAJI • BAGUS, KAMU SUDAH SAMPAI SINI!")[
  #itA("ULK")
  #pgA("ULK")
  #text(font: F-disp, size: 18pt, fill: C-mango, "Ulang Kaji — Tunjukkan Kemahiran")
  #v(8pt)
  #activity(C-mango, "A · Nombor")[
    #itA("ULK-1")
    #grid(columns: (auto, 1fr, auto), align: (left, center, right + horizon),
      txt("1. Kira dan tulis:", size: 12pt), box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.45cm)), wbox(sz: 0.95cm, accent: C-mango))
    #v(6pt)
    #itA("ULK-2")
    #grid(columns: (auto, 1fr, auto), align: (left, center, right + horizon),
      txt("2. Kira dan tulis:", size: 12pt), box(fill: C-panel, radius: 10pt, inset: 7pt, objrow((("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky), ("fish", C-sky)), sz: 0.42cm)), wbox(sz: 0.95cm, accent: C-mango))
    #v(6pt)
    #itA("ULK-3")
    #grid(columns: (auto, 1fr), align: (left, right), column-gutter: 8pt,
      grid(columns: (auto, auto, auto), column-gutter: 8pt, align: (center + horizon, center + horizon, center + horizon),
        txt("3. Bulatkan yang lebih banyak:", size: 12pt),
        box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",)), sz: 0.4cm)),
        box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",), ("leaf",)), sz: 0.4cm))),
      [])
    #v(6pt)
    #itA("ULK-4")
    #grid(columns: (auto, 1fr), align: (left, right), txt("4. Tulis nombor hilang:", size: 12pt), seqRow((4, 5, none, 7), accent: C-mango))
  ]
  #v(10pt)
  #activity(C-sunny, "B · Rumah nombor dan tambah")[
    #itA("ULK-5")
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right),
      grid(columns: (auto, auto, auto), align: (center + horizon, center, center + horizon), txt("5.  7 = 3 +", size: 14pt, font: F-head, weight: "bold"), eqbox(w: 1.0cm, h: 0.8cm), txt("(tulis)", size: 10pt, fill: C-soft)),
      bondhouse(tv: 7, lv: 3, rv: none, accent: C-sunny, sz: 0.7cm))
    #itA("ULK-6")
    #v(6pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right),
      grid(columns: (auto, auto, auto), align: (center + horizon, center, center + horizon), txt("6.  10 = 6 +", size: 14pt, font: F-head, weight: "bold"), eqbox(w: 1.0cm, h: 0.8cm), txt("(tulis)", size: 10pt, fill: C-soft)),
      bondhouse(tv: 10, lv: 6, rv: none, accent: C-sunny, sz: 0.7cm))
    #itA("ULK-7")
    #v(8pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("7. Kira:", size: 12pt), eq(3, "+", 4, none))
    #itA("ULK-8")
    #v(8pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("8. Kira:", size: 12pt), eq(1, "+", 8, none))
  ]
]
#pagebreak()

#pf(C-berry, "ULANG KAJI • SEDAKIT LAGI!")[
  #activity(C-berry, "C · Tolak")[
    #itA("ULK-9")
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("9. Kira:", size: 12pt), eq(6, "–", 2, none))
    #itA("ULK-10")
    #v(8pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("10. Kira:", size: 12pt), eq(9, "–", 4, none))
  ]
  #v(10pt)
  #activity(C-lilac, "D · Corak dan bentuk")[
    #itA("ULK-11")
    #txt("11. Bulatkan benda seterusnya bagi corak ini:")
    #v(5pt)
    #grid(columns: (auto, 1fr), align: (left, right),
      objrow((("apple", C-coral), ("leaf",), ("apple", C-coral), ("leaf",), ("apple", C-coral)), sz: 0.55cm),
      box(width: 1.0cm, height: 1.0cm, radius: 8pt, stroke: (paint: C-lilac, thickness: 1.4pt, dash: "dashed"), fill: C-paper, align(center + horizon, txt("?", size: 13pt, font: F-head, fill: C-lilac))))
    #v(4pt)
    #grid(columns: 2, column-gutter: 18pt, align: center, obj("apple", 0.6cm, col: C-coral), obj("leaf", 0.6cm))
    #itA("ULK-12")
    #v(8pt)
    #txt("12. Ada berapa BULATAN di dalam kotak ini?", size: 12pt)
    #v(5pt)
    #grid(columns: (auto, auto), column-gutter: 14pt, align: (center + horizon, right),
      box(fill: C-panel, radius: 10pt, inset: 8pt, grid(columns: 5, column-gutter: 8pt,
        circle(radius: 0.35cm, fill: C-coral.lighten(60%), stroke: 1.6pt + C-coral),
        rect(width: 0.7cm, height: 0.7cm, radius: 3pt, fill: C-sky.lighten(60%), stroke: 1.6pt + C-sky),
        circle(radius: 0.35cm, fill: C-coral.lighten(60%), stroke: 1.6pt + C-coral),
        polygon(fill: C-leaf.lighten(60%), stroke: 1.6pt + C-leaf, ..((0.4cm, 0pt), (0.8cm, 0.7cm), (0pt, 0.7cm))),
        circle(radius: 0.35cm, fill: C-coral.lighten(60%), stroke: 1.6pt + C-coral))),
      wbox(sz: 0.95cm, accent: C-lilac))
  ]
  #v(10pt)
  #contoh(C-mango, txt("Hebat! Selepas ulang kaji ini, kita akan buat Penilaian Kesediaan di halaman berikutnya. Kumpul bintang kamu!", size: 11pt))
]
#pagebreak()

// ================= PENILAIAN KESEDIAAN (pp46–49) =================
#pf(C-teal, "SAYA DAH BERSEDIA! • A: NOMBOR")[
  #itA("ASS")
  #pgA("ASS")
  #text(font: F-disp, size: 18pt, fill: C-teal, "Saya Dah Bersedia! — Bahagian A: Nombor")
  #v(2pt)
  #txt("Dewasa membacakan arahan. Anak buat sendiri. Beri satu bintang untuk setiap jawapan betul.", size: 11pt, fill: C-soft)
  #v(8pt)
  #activity(C-teal, "A · Nombor (8 soalan)")[
    #itA("ASS-1")
    #grid(columns: (auto, 1fr, auto), align: (left, center, right + horizon),
      txt("1. Kira dan tulis:", size: 12pt), box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky), ("balloon", C-sky)), sz: 0.42cm)), wbox(sz: 0.9cm, accent: C-teal))
    #v(6pt)
    #itA("ASS-2")
    #grid(columns: (auto, 1fr, auto), align: (left, center, right + horizon),
      txt("2. Kira dan tulis:", size: 12pt), box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal), ("block", C-teal)), sz: 0.4cm)), wbox(sz: 0.9cm, accent: C-teal))
    #v(6pt)
    #itA("ASS-3")
    #grid(columns: (auto, 1fr, auto), align: (left, center, right),
      txt("3. Kira dan bulatkan:", size: 12pt), box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.45cm)), choicesRow((5, 6, 7), accent: C-teal))
    #v(6pt)
    #itA("ASS-4")
    #grid(columns: (auto, 1fr), align: (left, right), txt("4. Tulis nombor hilang:", size: 12pt), seqRow((3, 4, none, 6), accent: C-teal))
    #v(6pt)
    #itA("ASS-5")
    #grid(columns: (auto, 1fr), align: (left, right), txt("5. Tulis nombor hilang:", size: 12pt), seqRow((none, 8, 9, 10), accent: C-teal))
    #v(6pt)
    #itA("ASS-6")
    #txt("6. Tulis dari yang kecil ke yang besar:   7,  2,  9")
    #v(4pt)
    #grid(columns: 3, column-gutter: 10pt, align: center, eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm), eqbox(w: 1.0cm, h: 0.8cm))
    #itA("ASS-7")
    #v(6pt)
    #grid(columns: (auto, auto, auto), align: (left, center, right + horizon),
      txt("7. Kira bingkai:", size: 12pt), tenframe(9, accent: C-teal, sz: 0.8cm), wbox(sz: 0.9cm, accent: C-teal))
    #itA("ASS-8")
    #v(6pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 10pt,
      txt("8. Pinggan kosong ada benda sebanyak", size: 12pt), choicesRow((0, 1, 10), accent: C-teal))
  ]
]
#pagebreak()

#pf(C-sunny, "SAYA DAH BERSEDIA! • B: TAMBAH")[
  #activity(C-sunny, "B · Tambah (4 soalan)")[
    #itA("ASS-9")
    #txt("9. Kira dengan gambar:")
    #v(4pt)
    #grid(columns: (auto, auto, auto), column-gutter: 10pt, align: (right + horizon, center + horizon, left + horizon),
      box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.5cm)),
      txt("+", size: 15pt, font: F-head, weight: "bold"),
      box(fill: C-panel, radius: 8pt, inset: 6pt, objrow((("star", C-sunny), ("star", C-sunny)), sz: 0.5cm)))
    #v(3pt)
    #align(center, eq(3, "+", 2, none))
    #itA("ASS-10")
    #v(7pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("10. Kira:", size: 12pt), eq(4, "+", 3, none))
    #itA("ASS-11")
    #v(7pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("11. Kira:", size: 12pt), eq(2, "+", 6, none))
    #itA("ASS-12")
    #v(7pt)
    #txt("12. Tengok lompatan, tulis jumlah:")
    #v(4pt)
    #numline(0, 10, jump: (0, 7), accent: C-sunny)
    #v(4pt)
    #align(center, eq(0, "+", 7, none))
  ]
  #v(8pt)
  #txt("Dewasa: beri bintang untuk setiap jawapan betul. Jumlah bintang ditulis di Bahagian D.", size: 10pt, fill: C-soft)
]
#pagebreak()

#pf(C-berry, "SAYA DAH BERSEDIA! • C: TOLAK")[
  #activity(C-berry, "C · Tolak (4 soalan)")[
    #itA("ASS-13")
    #txt("13. Kira dengan gambar (yang disilang diambil pergi):")
    #v(4pt)
    #align(center, { h(10pt); obj("apple", 0.5cm, col: C-coral); h(10pt); crossed("apple", 0.5cm, col: C-coral); h(10pt); obj("apple", 0.5cm, col: C-coral); h(10pt); crossed("apple", 0.5cm, col: C-coral); h(10pt); obj("apple", 0.5cm, col: C-coral) })
    #v(3pt)
    #align(center, eq(5, "–", 2, none))
    #itA("ASS-14")
    #v(7pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("14. Kira:", size: 12pt), eq(7, "–", 3, none))
    #itA("ASS-15")
    #v(7pt)
    #grid(columns: (auto, auto), column-gutter: 10pt, align: (left, right), txt("15. Kira:", size: 12pt), eq(9, "–", 4, none))
    #itA("ASS-16")
    #v(7pt)
    #txt("16. Tengok lompatan mundur, tulis jawapan:")
    #v(4pt)
    #numline(0, 10, jump: (8, 5), accent: C-berry)
    #v(4pt)
    #align(center, eq(8, "–", 3, none))
  ]
]
#pagebreak()

#pf(C-sky, "SAYA DAH BERSEDIA! • D: BENTUK, CORAK, KEDUDUKAN")[
  #activity(C-sky, "D · Bentuk, corak dan kedudukan (4 soalan)")[
    #itA("ASS-17")
    #txt("17. Bulatkan benda seterusnya bagi corak ini:")
    #v(4pt)
    #grid(columns: (auto, 1fr), align: (left, right),
      objrow((("block", C-teal), ("block", C-teal), ("star", C-sunny), ("block", C-teal), ("block", C-teal)), sz: 0.5cm),
      box(width: 1.0cm, height: 1.0cm, radius: 8pt, stroke: (paint: C-sky, thickness: 1.4pt, dash: "dashed"), fill: C-paper, align(center + horizon, txt("?", size: 13pt, font: F-head, fill: C-sky))))
    #v(4pt)
    #grid(columns: 2, column-gutter: 18pt, align: center, obj("block", 0.6cm), obj("star", 0.6cm))
    #itA("ASS-18")
    #v(7pt)
    #grid(columns: (auto, 1fr), align: (left, right),
      txt("18. Bulatkan yang berbentuk BULATAN:", size: 12pt),
      grid(columns: 3, column-gutter: 14pt, obj("block", 0.6cm), obj("balloon", 0.6cm, col: C-coral), obj("star", 0.6cm)))
    #itA("ASS-19")
    #v(7pt)
    #grid(columns: (auto, 1fr), align: (left, right),
      grid(columns: (auto, auto), column-gutter: 8pt, align: (center + horizon, center + horizon),
        txt("19. Bulatan merah ada di sebelah", size: 12pt),
        grid(columns: 2, column-gutter: 8pt, align: center + horizon, circle(radius: 0.42cm, fill: C-coral.lighten(50%), stroke: 1.8pt + C-coral), rect(width: 0.84cm, height: 0.84cm, radius: 3pt, fill: C-sky.lighten(55%), stroke: 1.8pt + C-sky))),
      choicesRow(("kiri", "kanan"), accent: C-sky))
    #itA("ASS-20")
    #v(7pt)
    #grid(columns: (auto, 1fr), align: (left, right),
      txt("20. Bulatkan pensel paling PANJANG:", size: 12pt),
      grid(columns: 3, column-gutter: 12pt, align: center,
        rotate(90deg, rect(width: 0.5cm, height: 1.6cm, radius: 8pt, fill: C-mango.lighten(60%), stroke: 1.5pt + C-mango)),
        rotate(90deg, rect(width: 0.5cm, height: 2.4cm, radius: 8pt, fill: C-teal.lighten(60%), stroke: 1.5pt + C-teal)),
        rotate(90deg, rect(width: 0.5cm, height: 1.1cm, radius: 8pt, fill: C-sky.lighten(60%), stroke: 1.5pt + C-sky))))
    #v(10pt)
    #box(fill: C-teal.lighten(90%), radius: 10pt, inset: 10pt, width: 100%, {
      grid(columns: (auto, auto, auto, auto), column-gutter: 14pt, align: (left, center, left, center),
        txt("Jumlah bintang saya:", size: 12.5pt, font: F-head, fill: C-teal, weight: "bold"), starbow(n: 3, sz: 0.5cm),
        txt("=", size: 12.5pt, fill: C-teal, weight: "bold"), aline(2.4cm))
      txt("/20", size: 11pt, fill: C-soft)
    })
  ]
]
#pagebreak()

// ================= CABARAN BINTANG (p50) =================
#pf(C-sunny, "CABARAN BINTANG • BONUS")[
  #itA("CH")
  #pgA("CH")
  #text(font: F-disp, size: 18pt, fill: C-sunny.darken(10%), "Cabaran Bintang — Untuk Anak Bijak!")
  #v(4pt)
  #txt("Halaman ini tidak wajib. Cuba jika kamu nak rasa bangga lebih!", size: 11.5pt, fill: C-soft)
  #v(8pt)
  #activity(C-sunny, "Cabaran 1 · Kira bintang besar")[
    #itA("CH-1")
    #objgrid(range(20).map(j => ("star", C-sunny)), 10, sz: 0.5cm, gap: 8pt)
    #v(6pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 8pt, txt("Jumlah bintang =", size: 12pt), blankbox(w: 1.6cm))
  ]
  #v(8pt)
  #activity(C-sunny, "Cabaran 2 · Rumah nombor 10")[
    #itA("CH-2")
    #bondhouse(tv: 10, lv: 6, rv: none, accent: C-sunny, sz: 0.75cm)
    #itA("CH-3")
    #v(4pt)
    #bondhouse(tv: 10, lv: none, rv: 1, accent: C-sunny, sz: 0.75cm)
  ]
  #v(8pt)
  #cabaran(txt("Cabaran 3: kira benda di rumah sehingga 20 — contoh kacang, butang atau buku! Minta dewasa semak.", size: 10.5pt))
]
#pagebreak()

// ================= KREATIF: WARNA IKUT NOMBOR (p51) =================
#pf(C-lilac, "AKTIVITI KREATIF • WARNA IKUT NOMBOR")[
  #itA("CUT")
  #pgA("CUT")
  #activity(C-lilac, "Warna ikut nombor")[
    #task("WARNA", "Kunci warna: 1 = hijau · 2 = merah · 3 = kuning · 4 = biru. Cari nombor pada setiap bahagian gambar, kemudian warnakan!")
    #itA("WNUM-1")
    #v(8pt)
    #vspacebox(14.5cm, 8.6cm, {
      // sun with number 3
      place(dx: 11.6cm, dy: 0.5cm, circle(radius: 0.9cm, fill: none, stroke: 2pt + C-guide))
      place(dx: 11.85cm, dy: 1.05cm, txt("3", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      // cloud with 4
      place(dx: 1.0cm, dy: 0.6cm, ellipse(width: 2.2cm, height: 1.1cm, fill: none, stroke: 2pt + C-guide))
      place(dx: 1.9cm, dy: 0.9cm, txt("4", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      // house roof 1
      place(dx: 4.4cm, dy: 1.6cm, polygon(fill: none, stroke: 2pt + C-guide, ..((1.9cm, 0pt), (4.7cm, 0pt), (3.3cm, 1.6cm))))
      place(dx: 6.0cm, dy: 2.1cm, txt("1", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      // house wall 2
      place(dx: 4.8cm, dy: 3.2cm, rect(width: 3.4cm, height: 2.4cm, radius: 4pt, fill: none, stroke: 2pt + C-guide))
      place(dx: 6.3cm, dy: 4.0cm, txt("2", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      // door 3
      place(dx: 6.1cm, dy: 4.0cm, rect(width: 0.9cm, height: 1.6cm, radius: 4pt, fill: none, stroke: 2pt + C-guide))
      place(dx: 6.4cm, dy: 4.5cm, txt("3", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
      // tree trunk 2 + crown 1
      place(dx: 10.0cm, dy: 3.6cm, rect(width: 0.6cm, height: 1.8cm, radius: 4pt, fill: none, stroke: 2pt + C-guide))
      place(dx: 10.1cm, dy: 4.2cm, txt("2", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
      place(dx: 9.4cm, dy: 2.2cm, circle(radius: 1.0cm, fill: none, stroke: 2pt + C-guide))
      place(dx: 10.2cm, dy: 2.7cm, txt("1", size: 13pt, font: F-head, fill: C-ink, weight: "bold"))
      // fish 2
      place(dx: 1.4cm, dy: 4.6cm, objFish(1.0cm, fill: white, stroke: 2pt + C-guide))
      place(dx: 2.5cm, dy: 4.7cm, txt("2", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
      // grass strip 1
      place(dx: 0.4cm, dy: 6.8cm, rect(width: 13.6cm, height: 1.2cm, radius: 8pt, fill: none, stroke: 2pt + C-guide))
      place(dx: 6.9cm, dy: 7.1cm, txt("1", size: 12pt, font: F-head, fill: C-ink, weight: "bold"))
    })
    #v(4pt)
    #txt("Nota dewasa: bentuk bernombor 1 diwarnakan hijau, nombor 2 merah, nombor 3 kuning, nombor 4 biru.", size: 9pt, fill: C-soft)
  ]
]
#pagebreak()

// ================= KREATIF: TITIK-KE-TITIK (p52) =================
#pf(C-lilac, "AKTIVITI KREATIF • TITIK KE TITIK")[
  #activity(C-lilac, "Titik ke titik 1–10")[
    #task("PADAN", "Sambung titik mengikut urutan 1, 2, 3 hingga 10, kemudian kembali ke 1. Warna bentuk kamu!")
    #itA("DOT-1")
    #v(8pt)
    #align(center, vspacebox(9.6cm, 9.6cm, {
      let pts = range(10).map(k => {
        let ang = -90deg + 36deg * k
        let r = if calc.rem(k, 2) == 0 { 3.9cm } else { 1.7cm }
        (4.8cm + r * calc.cos(ang), 4.8cm + r * calc.sin(ang))
      })
      for k in range(10) {
        let (x, y) = pts.at(k)
        place(dx: x - 0.28cm, dy: y - 0.28cm, circle(radius: 0.28cm, fill: C-lilac.lighten(70%), stroke: 1.6pt + C-lilac))
        place(dx: x - 0.28cm, dy: y + 0.34cm, box(width: 0.56cm, align(center, txt(str(k + 1), size: 10.5pt, font: F-head, fill: C-ink, weight: "bold"))))
      }
      place(dx: 3.3cm, dy: 4.35cm, txt("Bentuk apakah ini? Sambung dahulu!", size: 10.5pt, fill: C-soft))
    }))
  ]
]
#pagebreak()

// ================= KREATIF: CARI BEZA (p53) =================
#pf(C-lilac, "AKTIVITI KREATIF • CARI PERBEZAAN")[
  #activity(C-lilac, "Cari perbezaan — kira!")[
    #task("KIRA", "Dua rak mainan hampir sama. Ada 3 perbezaan. Bulatkan perbezaan dan tulis bilangannya.")
    #itA("SD-1")
    #v(8pt)
    #grid(columns: (1fr, 1fr), column-gutter: 12pt,
      box(fill: C-panel, radius: 12pt, inset: 10pt, { align(center, txt("RAK A", size: 12pt, font: F-head, fill: C-lilac, weight: "bold")); v(6pt); objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.55cm); v(6pt); objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.55cm); v(6pt); objrow((("balloon", C-sky),), sz: 0.55cm) }),
      box(fill: C-panel, radius: 12pt, inset: 10pt, { align(center, txt("RAK B", size: 12pt, font: F-head, fill: C-lilac, weight: "bold")); v(6pt); objrow((("apple", C-coral), ("apple", C-coral), ("apple", C-coral)), sz: 0.55cm); v(6pt); objrow((("star", C-sunny), ("star", C-sunny), ("star", C-sunny)), sz: 0.55cm); v(6pt); objrow((("balloon", C-leaf), ("fish", C-sky)), sz: 0.55cm) }))
    #v(8pt)
    #grid(columns: (auto, auto), align: (left, center), column-gutter: 8pt, txt("Bilangan perbezaan =", size: 12pt), blankbox(w: 1.6cm))
  ]
]
#pagebreak()

// ================= KAD POTONG (p54) =================
#pf(C-lilac, "POTONG & GUNA • KAD NOMBOR")[
  #activity(C-lilac, "Kad nombor dan kad titik")[
    #task("POTONG", "Potong kad-kad ini (dengan bantuan dewasa). Main: padan kad nombor dengan kad titik, susun 0–10, buat corak!")
    #itA("CARDS-1")
    #v(6pt)
    #grid(columns: 4, row-gutter: 8pt, column-gutter: 8pt, align: center,
      ..range(11).map(n => cutcard(text(font: F-disp, size: 24pt, fill: C-ink, str(n)), w: 3.7cm, h: 2.1cm, accent: C-lilac)))
    #v(6pt)
    #grid(columns: 5, row-gutter: 8pt, column-gutter: 8pt, align: center,
      ..range(1, 6).map(n => cutcard({ v(4pt); grid(columns: n, column-gutter: 3pt, align: center, ..range(n).map(i => circle(radius: 0.22cm, fill: C-lilac))) }, w: 3.2cm, h: 1.7cm, accent: C-lilac)))
    #v(4pt)
    #txt("Nota dewasa: kad titik di bawah mengandungi 1, 2, 3, 4 dan 5 titik mengikut susunan.", size: 9pt, fill: C-soft)
  ]
]
#pagebreak()

// ================= TANGGA BINTANG (p55) =================
#pf(C-coral, "TANGGA BINTANG • KEMAJUAN SAYA")[
  #itA("STAR")
  #pgA("STAR")
  #text(font: F-disp, size: 18pt, fill: C-coral, "Tangga Bintang Saya")
  #v(4pt)
  #txt("Warnakan satu bintang setiap kali habis satu unit. Panjat tangga sampai ke atas!", size: 12pt)
  #v(10pt)
  #let steps = ((1, "Sama dan Berbeza"), (2, "Corak"), (3, "Bentuk dan Kedudukan"), (4, "Nombor 1–5"), (5, "Nombor 6–10 dan Sifar"), (6, "Lebih, Kurang, Sama"), (7, "Rumah Nombor dan Tambah"), (8, "Tolak"), (9, "Matematik Setiap Hari"))
  #for i in range(9) {
    grid(columns: (auto, 1fr, auto), column-gutter: 10pt, align: (center + horizon, left + horizon, right + horizon),
      box(circle(radius: 0.75cm, fill: C-coral.lighten(80%), stroke: 1.8pt + C-coral, align(center + horizon, text(font: F-head, size: 12.5pt, fill: C-ink, weight: "bold", str(steps.at(i).at(0)))))),
      txt(steps.at(i).at(1), size: 12.5pt, font: F-head, fill: C-ink),
      objStar(0.85cm, fill: white, stroke: 1.8pt + C-sunny))
    v(6pt)
  }
  #v(8pt)
  #grid(columns: (auto, 1fr), column-gutter: 8pt, align: (left, center),
    txt("Unit paling kegemaran saya:", size: 12pt), aline(100%))
  #v(6pt)
  #grid(columns: (auto, 1fr), column-gutter: 8pt, align: (left, center),
    txt("Sebab:", size: 12pt), aline(100%))
]
#pagebreak()

// ================= SIJIL (p56) =================
#pf(C-coral, "SIJIL ANAK BIJAK")[
  #itA("CERT")
  #pgA("CERT")
  #place(top + left, dx: 0.35cm, dy: 0.35cm,
    rect(width: 15.0cm, height: 23.9cm, radius: 20pt, stroke: (paint: C-sunny, thickness: 5pt, dash: "dashed"), fill: white))
  #v(28pt)
  #align(center, {
    text(font: F-disp, size: 26pt, fill: C-coral, "Sijil Anak Bijak")
    v(8pt)
    txt("Dengan bangga, sijil ini diberikan kepada:", size: 12pt)
    v(10pt)
    aline(11cm)
    v(6pt)
    txt("kerana telah menamatkan BIJAK MATEMATIK — Edisi Khas Transisi ke Tahun 1", size: 12pt)
    txt("dengan rajin, berani dan ceria!", size: 12pt)
    v(14pt)
    kikiCheer(5.0cm)
    v(10pt)
    grid(columns: (auto, 1fr, auto, 1fr), column-gutter: 8pt, align: (left, center, left, center),
      txt("Tarikh:", size: 12pt), aline(100%),
      txt("Tandatangan dewasa:", size: 12pt), aline(100%))
    v(10pt)
    box(fill: C-coral, radius: 10pt, inset: (x: 16pt, y: 8pt), text(font: F-head, size: 13pt, fill: white, weight: "bold", "Kamu sudah bersedia untuk Tahun 1!"))
  })
]
#pagebreak()

// ================= TAMAT (p57) =================
#pf(C-mango, "TAMAT • JUMPA LAGI!")[
  #align(center, {
    v(20pt)
    kiki(6.0cm)
    v(10pt)
    text(font: F-disp, size: 24pt, fill: C-mango, "Tahniah, Anak Bijak!")
    v(6pt)
    txt("Kiki bangga dengan kamu.", size: 13pt)
    v(4pt)
    txt("Bawa kemahiran ini ke Tahun 1 —", size: 13pt)
    txt("kira, tambah, tolak, dan terus bertanya 'Kenapa?'", size: 13pt)
    v(10pt)
    box(fill: C-teal, radius: 12pt, inset: (x: 18pt, y: 9pt),
      text(font: F-head, size: 13pt, fill: white, weight: "bold", "Semoga permulaan sekolahmu ceria!"))
    v(16pt)
    txt("BIJAK • Edisi Khas Transisi ke Tahun 1", size: 10pt, fill: C-soft)
  })
]
