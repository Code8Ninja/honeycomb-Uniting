// ============================================================
// BIJAK — BUKU JAWAPAN LENGKAP (02)
// Dibina daripada item_registry.json — jawapan aritmetik telah
// dikira oleh build_registry.py melalui safe_eval diwarisi.
// ============================================================
#import "lib_kiki.typ": *

#set page(width: 21cm, height: 29.7cm, margin: (top: 84pt, bottom: 52pt, left: 34pt, right: 34pt), fill: C-paper, background: pageframe)

#let R = json("item_registry_local.json")

// ---------- cover ----------
#page(margin: (x: 18pt, y: 18pt), fill: C-teal, background: none)[
  #place(top + left, rect(width: 20.01cm, height: 28.21cm, radius: 26pt, fill: white))
  #align(center, {
    v(34pt)
    text(font: F-disp, size: 12pt, fill: C-teal, "BIJAK MATEMATIK")
    v(4pt)
    text(font: F-disp, size: 30pt, fill: C-teal, "Buku Jawapan Lengkap")
    v(6pt)
    text(font: F-head, size: 13pt, fill: C-ink, weight: "bold", "Edisi Khas Transisi ke Tahun 1")
    v(16pt)
    box(radius: 16pt, fill: rgb("FFF6E9"), inset: 10pt, image("assets_local/kiki_cheer.png", height: 5.2cm))
    v(16pt)
    box(fill: C-teal, radius: 10pt, inset: (x: 16pt, y: 8pt),
      text(font: F-head, size: 12pt, fill: white, weight: "bold", "Untuk IBU, AYAH dan CIKGU"))
    v(10pt)
    txt("Setiap jawapan dalam buku ini merujuk kepada halaman buku aktivitinya.", size: 11pt, fill: C-soft)
    txt("Semak dengan lembut — puji usaha, bukan hanya jawapan betul.", size: 11pt, fill: C-soft)
  })
]
#pagebreak()

// ---------- cara guna ----------
#pf(C-teal, "BUKU JAWAPAN • CARA GUNA")[
  #text(font: F-disp, size: 19pt, fill: C-teal, "Cara Menggunakan Buku Jawapan Ini")
  #v(8pt)
  #contoh(C-teal, [
    #txt("Buku ini memuatkan jawapan untuk SETIAP item objektif dalam buku aktivitinya —", size: 11.5pt)
    #txt("keseluruhan #str(R.total_items) item, dirujuk mengikut halaman. Jawapan aritmetik (#str(R.counts.A) item)", size: 11.5pt)
    #txt("dikira dan disemak dua kali oleh program pengesahan berasingan sebelum buku ini dicetak.", size: 11.5pt)
  ])
  #v(10pt)
  #activity(C-teal, "Kunci jawapan pantas")[
    #grid(columns: (auto, 1fr), column-gutter: 10pt, align: (left + horizon, left + horizon),
      box(fill: C-teal, radius: 7pt, inset: (x: 8pt, y: 3pt), text(font: F-head, size: 10pt, fill: white, weight: "bold", "JAWAPAN")),
      txt("Jawapan yang perlu anak tulis atau tunjuk.", size: 10.5pt),
      box(fill: C-soft, radius: 7pt, inset: (x: 8pt, y: 3pt), text(font: F-head, size: 10pt, fill: white, weight: "bold", "Kaedah")),
      txt("Cara berfikir di sebaliknya — untuk membantu anak faham KENAPA.", size: 10.5pt),
      box(fill: C-sunny, radius: 7pt, inset: (x: 8pt, y: 3pt), text(font: F-head, size: 10pt, fill: white, weight: "bold", "Variasi")),
      txt("Jawapan lain yang masih diterima, atau catatan khas.", size: 10.5pt),
      box(fill: C-sky, radius: 7pt, inset: (x: 8pt, y: 3pt), text(font: F-head, size: 10pt, fill: white, weight: "bold", "Panduan")),
      txt("Untuk aktiviti tanpa jawapan tetap (warna, jejak, permainan) — cara menyemak.", size: 10.5pt))
  ]
  #v(10pt)
  #bantuan("Anak menulis jawapan dengan pensel? Bagus. Elakkan membulatkan SEMUA jawapan yang betul di mata anak — beri peluang anak menyemak sendiri dahulu dengan kira semula.")
  #v(10pt)
  #contoh(C-mango, [
    #txt("Sistem bintang: buku aktiviti menggalakkan satu bintang untuk setiap jawapan betul semasa", size: 11pt)
    #txt("Penilaian Kesediaan (20 soalan). Tafsiran skor dan langkah susulan ada dalam", size: 11pt)
    #txt("Panduan Ibu Ayah dan Cikgu — buku ketiga dalam set ini.", size: 11pt)
  ])
]
#pagebreak()

// ---------- jawapan mengikut bahagian ----------
#let secTitle(accent, chip, title) = pfdoc(accent, chip)[
  #text(font: F-disp, size: 17pt, fill: accent, title)
  #v(6pt)
]

#let ansRow(e) = {
  if e.type == "O" {
    block(width: 100%, radius: 10pt, fill: C-sky.lighten(93%), inset: (x: 10pt, y: 7pt), breakable: false, {
      grid(columns: (auto, 1fr), column-gutter: 8pt, align: (center + horizon, left + horizon),
        box(fill: C-sky, radius: 6pt, inset: (x: 7pt, y: 2.5pt), text(font: F-head, size: 9.5pt, fill: white, weight: "bold", "Hal. " + str(e.page))),
        txt(e.question, size: 10.5pt, font: F-head, weight: "bold"))
      v(3pt)
      txt("Panduan: " + e.guidance, size: 10pt, fill: C-ink)
    })
    v(6pt)
  } else {
    block(width: 100%, radius: 10pt, fill: white, stroke: 1.2pt + C-guide, inset: (x: 10pt, y: 7pt), breakable: false, {
      grid(columns: (auto, 1fr), column-gutter: 8pt, align: (center + horizon, left + horizon),
        box(fill: C-teal, radius: 6pt, inset: (x: 7pt, y: 2.5pt), text(font: F-head, size: 9.5pt, fill: white, weight: "bold", "Hal. " + str(e.page))),
        txt(e.question, size: 10.5pt, font: F-head, weight: "bold"))
      v(4pt)
      if e.type == "A" {
        grid(columns: (auto, auto, 1fr), column-gutter: 8pt, align: (center + horizon, center + horizon, left + horizon),
          box(fill: C-mango, radius: 7pt, inset: (x: 9pt, y: 3pt), text(font: F-head, size: 11.5pt, fill: white, weight: "bold", "JAWAPAN " + str(e.answer))),
          box(stroke: 1.2pt + C-guide, radius: 7pt, inset: (x: 8pt, y: 3pt), text(font: F-head, size: 10.5pt, fill: C-soft, weight: "bold", e.expr + " = " + str(e.answer))),
          txt(e.method, size: 9.5pt, fill: C-soft))
      } else {
        grid(columns: (auto, 1fr), column-gutter: 8pt, align: (center + horizon, left + horizon),
          box(fill: C-mango, radius: 7pt, inset: (x: 9pt, y: 3pt), text(font: F-head, size: 10.5pt, fill: white, weight: "bold", "JAWAPAN")),
          txt(e.answer, size: 10.5pt))
      }
      v(3pt)
      if e.method != "" and e.type == "M" { txt("Kaedah: " + e.method, size: 9.5pt, fill: C-soft) }
      if e.variations != "" { txt("Variasi: " + e.variations, size: 9.5pt, fill: C-sunny.darken(25%)) }
    })
    v(6pt)
  }
}

// group items by unit preserving registry order
#let unitOrder = ("DEPAN", "U1", "U2", "U3", "U4", "U5", "U6", "U7", "U8", "U9", "ULK", "ASS", "CH", "CUT", "DOT", "SD", "CARDS", "STAR", "CERT")
#let accents = ("DEPAN": C-mango, "U1": C-teal, "U2": C-lilac, "U3": C-sky, "U4": C-mango, "U5": C-coral, "U6": C-leaf, "U7": C-sunny, "U8": C-berry, "U9": C-indigo, "ULK": C-mango, "ASS": C-teal, "CH": C-sunny, "CUT": C-lilac, "DOT": C-lilac, "SD": C-lilac, "CARDS": C-lilac, "STAR": C-coral, "CERT": C-coral)
#let titles = ("DEPAN": "Halaman Awal", "U1": "Unit 1 · Sama dan Berbeza", "U2": "Unit 2 · Corak", "U3": "Unit 3 · Bentuk dan Kedudukan", "U4": "Unit 4 · Nombor 1 hingga 5", "U5": "Unit 5 · Nombor 6–10 dan Sifar", "U6": "Unit 6 · Lebih, Kurang, Sama", "U7": "Unit 7 · Rumah Nombor dan Tambah", "U8": "Unit 8 · Tolak", "U9": "Unit 9 · Matematik Setiap Hari", "ULK": "Ulang Kaji", "ASS": "Penilaian Kesediaan (20 soalan)", "CH": "Cabaran Bintang", "CUT": "Warna ikut Nombor", "DOT": "Titik ke Titik", "SD": "Cari Perbezaan", "CARDS": "Kad Potong dan Guna", "STAR": "Tangga Bintang", "CERT": "Sijil Anak Bijak")
#let chips = ("DEPAN", "U1", "U2", "U3", "U4", "U5", "U6", "U7", "U8", "U9", "ULK", "ASS", "CH", "CUT", "DOT", "SD", "CARDS", "STAR", "CERT")

#for uk in chips {
  let group = R.items.filter(it => it.unit == uk)
  if group.len() > 0 {
    let ac = accents.at(uk)
    secTitle(ac, uk, titles.at(uk))
    for e in group { ansRow(e) }
    pagebreak()
  }
}

// ---------- ringkasan pantas ----------
#pfdoc(C-berry, "BUKU JAWAPAN • RINGKASAN PANTAS")[
  #text(font: F-disp, size: 17pt, fill: C-berry, "Ringkasan Pantas: Semua Jawapan Nombor")
  #v(4pt)
  #txt("Senarai pantas jawapan aritmetik dan bilangan. Rujuk bahagian sebelumnya untuk kaedah penuh.", size: 10.5pt, fill: C-soft)
  #v(8pt)
  #let numeric = R.items.filter(it => it.type == "A" or (it.type == "M" and it.answer.len() <= 3))
  #let half = calc.ceil(numeric.len() / 2)
  #grid(columns: (1fr, 1fr), column-gutter: 14pt,
    grid(columns: (auto, 1fr), row-gutter: 4.5pt, column-gutter: 8pt, align: (left + horizon, left + horizon),
      ..numeric.slice(0, calc.ceil(half)).map(e => {
        let a = if type(e.answer) == int { str(e.answer) } else { e.answer }
        (txt(e.id, size: 9.5pt, font: F-head, fill: C-soft, weight: "bold"), txt(a, size: 10.5pt, fill: C-ink, weight: "bold"))
      }).flatten()),
    grid(columns: (auto, 1fr), row-gutter: 4.5pt, column-gutter: 8pt, align: (left + horizon, left + horizon),
      ..numeric.slice(calc.ceil(half)).map(e => {
        let a = if type(e.answer) == int { str(e.answer) } else { e.answer }
        (txt(e.id, size: 9.5pt, font: F-head, fill: C-soft, weight: "bold"), txt(a, size: 10.5pt, fill: C-ink, weight: "bold"))
      }).flatten()))
  #v(12pt)
  #contoh(C-teal, txt("Jawapan aritmetik dalam buku ini telah dikira semula dan disahkan oleh program pengesahan berasingan (validate_registry.py menggunakan penilai diwarisi). Setiap item dalam buku aktiviti mempunyai rujukan jawapan.", size: 10.5pt))
]
