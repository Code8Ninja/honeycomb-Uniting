// ============================================================
// BIJAK — Langkah Pertama ke Tahun 1 : Design System "Kiki"
// COL-12-BIJAK-FIRSTSTEP-001 · original visual identity
// Requires fonts: "Fredoka One", "Baloo 2", "Nunito" (mission/assets/fonts)
// ============================================================

// ---------- palette (flat, print-friendly) ----------
#let C-paper  = rgb("FFF9F0")   // warm cream page
#let C-panel  = rgb("FFF3E2")   // cream panel
#let C-ink    = rgb("3D3229")   // warm dark brown text
#let C-soft   = rgb("8A7A6A")   // muted brown (footer/notes)
#let C-guide  = rgb("C9BFB2")   // tracing guide grey
#let C-wline  = rgb("C9BFB2")   // writing lines
#let C-mango  = rgb("F97316")
#let C-teal   = rgb("0E9488")
#let C-sky    = rgb("4FA3E0")
#let C-coral  = rgb("E1544E")
#let C-leaf   = rgb("5BAE62")
#let C-sunny  = rgb("E9A50B")
#let C-lilac  = rgb("9C7BD4")
#let C-berry  = rgb("D2568F")
#let C-indigo = rgb("5C6BC0")

// ---------- fonts ----------
#let F-disp = ("Fredoka One", "DejaVu Sans")
#let F-head = ("Baloo 2", "DejaVu Sans")
#let F-body = ("Nunito", "DejaVu Sans")

// txt = own paragraph (prevents fusion when several txt() calls are adjacent in code blocks)
#let txt(body, size: 11.5pt, fill: C-ink, font: F-body, weight: "regular") = par(text(font: font, size: size, fill: fill, weight: weight, body))

// ---------- page frame ----------
// Decorations sized to the CONTENT box (21cm - 68pt wide = 15.99cm, 29.7cm - 136pt = 24.89cm);
// place() anchors to the content-area origin, not the page corner.
#let pf(accent, chip, body) = {
  // soft corner blobs (poking into the margins)
  place(bottom + left, dx: -26pt, dy: 26pt, circle(radius: 64pt, fill: accent.lighten(88%)))
  place(top + right, dx: 26pt, dy: -26pt, circle(radius: 54pt, fill: accent.lighten(90%)))
  // rounded border framing the content area
  place(top + left,
    rect(width: 15.97cm, height: 24.87cm, radius: 22pt, stroke: 3.2pt + accent, fill: none))
  // header chip: full content width, just inside the top border
  place(top + left, dy: 10pt,
    box(width: 15.97cm, fill: accent, radius: 12pt, inset: (x: 12pt, y: 5pt),
      text(font: F-head, size: 11.5pt, fill: white, weight: "bold", tracking: 0.6pt, chip)))
  // footer brand
  place(bottom + center, dy: -4pt,
    text(font: F-body, size: 8.5pt, fill: C-soft, "BIJAK • Langkah Pertama ke Tahun 1"))
  // page badge (bottom-right, inside border)
  place(bottom + right, dx: -8pt, dy: -8pt,
    context circle(radius: 15pt, fill: white, stroke: 2.4pt + accent,
      align(center + horizon, text(font: F-head, size: 12.5pt, fill: accent, weight: "bold", str(counter(page).get().first())))))
  v(40pt)
  pad(x: 12pt, body)
}

// Variant frame for adult-facing books (answer book / guide): lighter header
#let pfdoc(accent, chip, body) = pf(accent, chip, body)

// ---------- metadata anchor for page mapping ----------
#let itA(id) = context metadata((item: id, page: counter(page).get().first()))
#let pgA(id) = context metadata((pageof: id, page: counter(page).get().first()))

// ---------- activity panel ----------
#let activity(accent, title, body, icon: none) = block(
  width: 100%, radius: 16pt, stroke: 2.4pt + accent, fill: white,
  inset: (x: 14pt, y: 12pt), breakable: false, {
    box(fill: accent, radius: 9pt, inset: (x: 10pt, y: 3.5pt),
      text(font: F-head, size: 13pt, fill: white, weight: "bold", title))
    v(8pt)
    body
})

// instruction pill rows
#let task(label, body, accent: C-mango) = grid(columns: (auto, 1fr), column-gutter: 8pt,
  align: (center + horizon, left + horizon),
  box(fill: accent, radius: 7pt, inset: (x: 8pt, y: 3pt),
    text(font: F-head, size: 10.5pt, fill: white, weight: "bold", label)),
  txt(body, size: 11.5pt))

// "Kiki tunjukkan" worked-example banner
#let contoh(accent, body) = block(width: 100%, radius: 14pt, fill: accent.lighten(90%),
  stroke: (left: 3pt + accent), inset: (x: 12pt, y: 10pt), breakable: false, {
    text(font: F-head, size: 11.5pt, fill: accent.darken(15%), weight: "bold", "CONTOH — Kiki tunjukkan cara:")
    v(6pt)
    body
})

// adult/teacher help note
#let bantuan(body) = block(width: 100%, radius: 12pt, fill: C-sky.lighten(92%),
  stroke: (left: 3pt + C-sky), inset: (x: 10pt, y: 8pt), breakable: false, {
    text(font: F-head, size: 10.5pt, fill: C-sky.darken(10%), weight: "bold", "Bantuan dewasa:")
    h(4pt)
    txt(body, size: 10pt, fill: C-ink)
})

// challenge strip
#let cabaran(body) = block(width: 100%, radius: 12pt, fill: C-sunny.lighten(90%),
  stroke: (left: 3pt + C-sunny), inset: (x: 10pt, y: 8pt), breakable: false, {
    text(font: F-head, size: 10.5pt, fill: C-sunny.darken(20%), weight: "bold", "CABARAN")
    h(4pt)
    txt(body, size: 10.5pt)
})

// ---------- writing helpers ----------
#let wbox(sz: 1.05cm, accent: C-wline) = box(rect(width: sz, height: sz, radius: 7pt, stroke: 1pt + accent, fill: rgb("FFFFFF")))
#let wboxes(n, sz: 1.05cm, gap: 6pt, accent: C-wline) = {
  for i in range(n) { if i > 0 { h(gap) } ; wbox(sz: sz, accent: accent) }
}
#let aline(w) = box(width: w, height: 1.05em, stroke: (bottom: 1.3pt + C-wline))
#let blankbox(w: 1.6cm, h: 0.95cm) = box(rect(width: w, height: h, radius: 8pt, stroke: (paint: C-wline, thickness: 1.3pt, dash: "dashed"), fill: white))

// fixed-height canvas wrapper: consumes flow space, content placed inside
#let vspacebox(w, h, body) = box(width: w, height: h, place(top + left, body))

// numbered item label (small, friendly)
#let qn(n, accent: C-soft) = box(circle(radius: 9.5pt, fill: accent.lighten(80%), stroke: 1.2pt + accent,
  align(center + horizon, text(font: F-head, size: 10pt, fill: accent.darken(10%), weight: "bold", str(n)))))

// ---------- vector objects (flat, original) ----------
#let objApple(sz, fill: C-coral, stroke: none) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.32, dy: sz * 0.06, rect(width: sz * 0.07, height: sz * 0.2, radius: 3pt, fill: rgb("7B4B2A")))
  place(dx: sz * 0.42, dy: sz * 0.08, rotate(-24deg, ellipse(width: sz * 0.3, height: sz * 0.16, fill: C-leaf, stroke: stroke)))
  place(dx: sz * 0.12, dy: sz * 0.2, circle(radius: sz * 0.38, fill: fill, stroke: stroke))
}))
#let objBalloon(sz, fill: C-sky, stroke: none) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.48, dy: sz * 0.16, line(start: (0pt, 0pt), end: (0pt, sz * 0.36), stroke: 1pt + C-soft))
  place(dx: sz * 0.22, dy: sz * 0.02, ellipse(width: sz * 0.56, height: sz * 0.62, fill: fill, stroke: stroke))
  place(dx: sz * 0.4, dy: sz * 0.56, polygon(fill: fill.darken(12%), stroke: stroke, ..((0pt, 0pt), (sz * 0.2, 0pt), (sz * 0.1, sz * 0.12))))
}))
#let objStar(sz, fill: C-sunny, stroke: none) = box(width: sz, height: sz, place(top + left,
  place(dx: sz * 0.08, dy: sz * 0.1, polygon.regular(vertices: 5, size: sz * 0.82, fill: fill, stroke: stroke))
))
#let objFish(sz, fill: C-sky, stroke: none) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.04, dy: sz * 0.3, polygon(fill: fill.darken(15%), stroke: stroke, ..((0pt, sz*0.2), (sz*0.3, 0pt), (sz*0.3, sz*0.4))))
  place(dx: sz * 0.28, dy: sz * 0.22, ellipse(width: sz * 0.62, height: sz * 0.4, fill: fill, stroke: stroke))
  place(dx: sz * 0.72, dy: sz * 0.34, circle(radius: sz * 0.055, fill: C-ink, stroke: stroke))
}))
#let objLeaf(sz, fill: C-leaf, stroke: none) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.16, dy: sz * 0.2, rotate(-18deg, ellipse(width: sz * 0.68, height: sz * 0.5, fill: fill, stroke: stroke)))
  place(dx: sz * 0.26, dy: sz * 0.42, line(start: (0pt, 0pt), end: (sz * 0.5, -sz * 0.16), stroke: 1pt + fill.darken(25%)))
}))
#let objBlock(sz, fill: C-teal, stroke: none) = box(width: sz, height: sz, place(top + left,
  place(dx: sz * 0.12, dy: sz * 0.12, rect(width: sz * 0.76, height: sz * 0.76, radius: 4pt, fill: fill, stroke: stroke))
))
#let objSun(sz) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.28, dy: sz * 0.28, circle(radius: sz * 0.22, fill: C-sunny))
  place(dx: sz * 0.47, dy: sz * 0.04, line(start: (0pt,0pt), end: (0pt, sz*0.18), stroke: 1.6pt + C-sunny))
  place(dx: sz * 0.47, dy: sz * 0.78, line(start: (0pt,0pt), end: (0pt, sz*0.18), stroke: 1.6pt + C-sunny))
  place(dx: sz * 0.04, dy: sz * 0.47, line(start: (0pt,0pt), end: (sz*0.18, 0pt), stroke: 1.6pt + C-sunny))
  place(dx: sz * 0.78, dy: sz * 0.47, line(start: (0pt,0pt), end: (sz*0.18, 0pt), stroke: 1.6pt + C-sunny))
}))
#let objFlower(sz, fill: C-berry) = box(width: sz, height: sz, place(top + left, {
    place(dx: sz * 0.3, dy: sz * 0.55, line(start: (0pt,0pt), end: (0pt, sz*0.3), stroke: 1.4pt + C-leaf))
  place(dx: sz * 0.05, dy: sz * 0.08, circle(radius: sz * 0.18, fill: fill))
  place(dx: sz * 0.4, dy: sz * 0.02, circle(radius: sz * 0.18, fill: fill))
  place(dx: sz * 0.55, dy: sz * 0.28, circle(radius: sz * 0.18, fill: fill))
  place(dx: sz * 0.05, dy: sz * 0.28, circle(radius: sz * 0.18, fill: fill))
  place(dx: sz * 0.3, dy: sz * 0.18, circle(radius: sz * 0.17, fill: C-sunny))
}))

// object icon dispatcher
#let obj(kind, sz, col: auto, stroke: none) = if kind == "apple" { objApple(sz, fill: if col == auto { C-coral } else { col }, stroke: stroke) } else if kind == "balloon" { objBalloon(sz, fill: if col == auto { C-sky } else { col }, stroke: stroke) } else if kind == "star" { objStar(sz, fill: if col == auto { C-sunny } else { col }, stroke: stroke) } else if kind == "fish" { objFish(sz, fill: if col == auto { C-sky } else { col }, stroke: stroke) } else if kind == "leaf" { objLeaf(sz, stroke: stroke) } else if kind == "block" { objBlock(sz, fill: if col == auto { C-teal } else { col }, stroke: stroke) } else if kind == "sun" { objSun(sz) } else if kind == "flower" { objFlower(sz, fill: if col == auto { C-berry } else { col }) } else { objStar(sz, fill: C-coral) }

// row/grid of countable objects
#let objrow(items, sz: 0.72cm, gap: 10pt) = {
  for i in range(items.len()) { if i > 0 { h(gap) } ; obj(items.at(i).at(0), sz, col: if items.at(i).len() > 1 { items.at(i).at(1) } else { auto }) }
}
// object with a red "taken away" cross (for subtraction pictures)
#let crossed(kind, sz, col: auto) = box(width: sz, height: sz, place(top + left, {
    obj(kind, sz, col: col)
  place(dx: sz * 0.06, dy: sz * 0.06, line(start: (0pt, 0pt), end: (sz * 0.88, sz * 0.88), stroke: 2.4pt + C-coral))
  place(dx: sz * 0.06, dy: sz * 0.06, line(start: (0pt, sz * 0.88), end: (sz * 0.88, 0pt), stroke: 2.4pt + C-coral))
}))
#let objgrid(items, per-row, sz: 0.72cm, gap: 10pt, stroke: none) = grid(columns: (1fr,) * per-row, row-gutter: 8pt, column-gutter: gap,
  ..items.map(it => obj(it.at(0), sz, col: if it.len() > 1 { it.at(1) } else { auto }, stroke: stroke)))

// ---------- ten frame ----------
#let tenframe(filled, accent: C-mango, sz: 1.02cm) = grid(columns: 5, rows: 2, column-gutter: 5pt, row-gutter: 5pt,
  ..range(10).map(i => box(rect(width: sz, height: sz, radius: 7pt, stroke: 1.4pt + accent, fill: white,
    place(center + horizon, if i < filled { circle(radius: sz * 0.19, fill: C-ink) } else { none })))))

// ---------- number line ----------
#let numline(lo, hi, jump: none, accent: C-mango, width: 15.0cm, marks: ()) = {
  let h = 2.5cm
  let n = hi - lo
  let step = (width - 60pt) / n
  box(width: width, height: h, place(top + left, {
    // axis
    place(dx: 30pt, dy: h - 26pt, line(start: (0pt, 0pt), end: (width - 60pt, 0pt), stroke: 2.2pt + C-ink))
    // ticks + labels
    for i in range(n + 1) {
      let x = 30pt + i * step
      place(dx: x, dy: h - 26pt, line(start: (0pt, 0pt), end: (0pt, -7pt), stroke: 1.6pt + C-ink))
      place(dx: x - 14pt, dy: h - 20pt, box(width: 28pt, align(center, text(font: F-head, size: 12pt, fill: C-ink, weight: "bold", str(lo + i)))))
    }
    // highlighted marks (circled numbers)
    for m in marks {
      let x = 30pt + (m - lo) * step
      place(dx: x - 11pt, dy: h - 40pt, circle(radius: 11pt, fill: accent.lighten(85%), stroke: 1.6pt + accent))
    }
    // jump arc
    if jump != none {
      let (a, b) = jump
      let x1 = 30pt + (a - lo) * step
      let x2 = 30pt + (b - lo) * step
      let peak = -24pt
      place(dx: x1, dy: h - 26pt, curve(curve.move((0pt, 0pt)), curve.quad(((x2 - x1) / 2, peak), (x2 - x1, 0pt)), stroke: 2.6pt + accent))
      place(dx: x2 - 5pt, dy: h - 30pt, polygon(fill: accent, ..((0pt, 0pt), (10pt, 3pt), (0pt, 6pt))))
    }
  }))
}

// ---------- number bond house ----------
#let bondhouse(tv: none, lv: none, rv: none, accent: C-sunny, sz: 0.95cm) = {
  let w = sz * 7.6
  let h = sz * 4.0
  let lc = (w * 0.25 - sz, h - sz - 4pt)
  let rc = (w * 0.75 - sz, h - sz - 4pt)
  let tc = (w / 2 - sz, 4pt)
  box(width: w, height: h, place(top + left, {
    place(dx: tc.at(0), dy: tc.at(1), circle(radius: sz, fill: C-sunny.lighten(82%), stroke: 1.8pt + accent))
    place(dx: lc.at(0), dy: lc.at(1), circle(radius: sz, fill: white, stroke: 1.8pt + accent))
    place(dx: rc.at(0), dy: rc.at(1), circle(radius: sz, fill: white, stroke: 1.8pt + accent))
    place(dx: 0pt, dy: 0pt, line(start: (lc.at(0) + sz * 0.85, lc.at(1) + sz * 0.3), end: (tc.at(0) + sz * 1.15, tc.at(1) + 2 * sz * 0.82), stroke: 1.8pt + accent))
    place(dx: 0pt, dy: 0pt, line(start: (rc.at(0) + sz * 0.15, rc.at(1) + sz * 0.3), end: (tc.at(0) + sz * 0.85, tc.at(1) + 2 * sz * 0.82), stroke: 1.8pt + accent))
    // values
    place(dx: tc.at(0), dy: tc.at(1), box(width: 2 * sz, height: 2 * sz, align(center + horizon, text(font: F-head, size: 17pt, fill: accent.darken(20%), weight: "bold", if tv == none { "?" } else { str(tv) }))))
    place(dx: lc.at(0), dy: lc.at(1), box(width: 2 * sz, height: 2 * sz, align(center + horizon, text(font: F-head, size: 17pt, fill: C-ink, weight: "bold", if lv == none { "?" } else { str(lv) }))))
    place(dx: rc.at(0), dy: rc.at(1), box(width: 2 * sz, height: 2 * sz, align(center + horizon, text(font: F-head, size: 17pt, fill: C-ink, weight: "bold", if rv == none { "?" } else { str(rv) }))))
  }))
}

// ---------- equation with blanks ----------
#let eqbox(w: 1.15cm, h: 0.85cm) = box(rect(width: w, height: h, radius: 8pt, stroke: 1.5pt + C-wline, fill: white))
#let eq(..parts) = {
  let parts = parts.pos()
  for p in parts {
    if type(p) == int { box(text(font: F-head, size: 21pt, fill: C-ink, weight: "bold", str(p))) }
    else if type(p) == str and p.len() == 1 { box(text(font: F-head, size: 21pt, fill: C-soft, weight: "bold", p)) }
    else if type(p) == str { eqbox() }
    else if p == none { eqbox() }
    else { p }
    h(7pt)
  }
}

// ---------- tracing ----------
#let startdot = place(dx: 4pt, dy: 2pt, circle(radius: 3.2pt, fill: C-coral))
#let traceDigit(d, size: 56pt) = box(width: 1.6cm, height: 1.9cm, place(top + left, {
  place(dx: 8pt, dy: 2pt, text(font: F-head, size: size, fill: C-guide, weight: "bold", d))
  startdot
}))
#let traceRow(d, boxes: 3, accent: C-wline) = grid(columns: (auto, auto), align: (left, right),
  traceDigit(d), { wboxes(boxes, accent: accent) })

// ---------- matching helper ----------
#let mline() = h(1.3cm)

// ---------- maze ----------
#let maze(cols, rows, cell, walls, cells: (), grass: (), accent: C-leaf) = {
  let W = cols * cell
  let H = rows * cell
  box(width: W, height: H, place(top + left, {
    // grass cells
    for g in grass {
      let (c, r) = g
      place(dx: c * cell, dy: r * cell, rect(width: cell, height: cell, fill: C-leaf.lighten(86%)))
    }
    // cell labels
    for cd in cells {
      let (c, r, label, colr) = cd
      place(dx: c * cell, dy: r * cell, box(width: cell, height: cell, align(center + horizon,
        if type(label) == str { obj(label, 0.85cm) } else { box(circle(radius: 0.62cm, fill: white, stroke: 1.6pt + colr, align(center + horizon, text(font: F-head, size: 15pt, fill: colr, weight: "bold", str(label))))) })))
    }
    // walls
    for wl in walls {
      let (x1, y1, x2, y2) = wl
      line(start: (x1 * cell, y1 * cell), end: (x2 * cell, y2 * cell), stroke: 3pt + accent)
    }
  }))
}

// ---------- pictograph ----------
#let picto(rowsData, maxCols, cellw: 0.78cm, labelw: 3.2cm) = grid(columns: (labelw, auto), row-gutter: 7pt, column-gutter: 10pt,
  ..rowsData.map(rd => {
    let (label, kind, colr, n) = rd
    (txt(label, size: 12pt, font: F-head, fill: C-ink), { for i in range(n) { h(3pt) ; obj(kind, cellw, col: colr) } })
  }).flatten())

// ---------- cut cards ----------
#let cutcard(body, w: 3.9cm, h: 2.5cm, accent: C-mango) = box(rect(width: w, height: h, radius: 10pt,
  stroke: (paint: accent, thickness: 1.6pt, dash: "dashed"), fill: white,
  align(center + horizon, body)))

// ---------- misc ----------
#let kiki(hgt) = box(radius: 14pt, fill: rgb("FFF6E9"), inset: 8pt, image("assets_local/kiki_wave.png", height: hgt))
#let kikiThink(hgt) = box(radius: 14pt, fill: rgb("FFF6E9"), inset: 8pt, image("assets_local/kiki_think.png", height: hgt))
#let kikiCheer(hgt) = box(radius: 14pt, fill: rgb("FFF6E9"), inset: 8pt, image("assets_local/kiki_cheer.png", height: hgt))
#let kikiWrite(hgt) = box(radius: 14pt, fill: rgb("FFF6E9"), inset: 8pt, image("assets_local/kiki_write.png", height: hgt))
#let coverArt(hgt) = image("assets_local/cover_art.png", height: hgt)

#let starbow(n: 3, sz: 0.55cm) = { for i in range(n) { h(2pt) ; obj("star", sz) } }

#let choicesRow(nums, accent: C-mango) = grid(columns: nums.len(), column-gutter: 12pt, align: center,
  ..nums.map(n => if type(n) == int { box(circle(radius: 0.62cm, fill: white, stroke: 1.6pt + accent,
    align(center + horizon, text(font: F-head, size: 14pt, fill: C-ink, weight: "bold", str(n))))) } else {
    box(fill: accent.lighten(88%), radius: 9pt, stroke: 1.6pt + accent, inset: (x: 10pt, y: 4pt),
      text(font: F-head, size: 12pt, fill: C-ink, weight: "bold", n))
  }))

#let seqRow(nums, accent: C-leaf) = grid(columns: nums.len(), column-gutter: 8pt, align: center + horizon,
  ..nums.map(nm => if nm == none { eqbox(w: 1.0cm, h: 0.8cm) } else { box(text(font: F-head, size: 17pt, fill: C-ink, weight: "bold", str(nm))) }))

// ---------- static page frame for adult-facing books ----------
// Drawn as page background so EVERY page (incl. overflow continuations) is framed.
#let pageframe = {
  place(top + left, rect(width: 15.97cm, height: 24.87cm, radius: 22pt, stroke: 1.6pt + C-guide, fill: none))
  place(bottom + left, dx: -22pt, dy: 22pt, circle(radius: 50pt, fill: C-guide.lighten(70%)))
  place(top + right, dx: 22pt, dy: -22pt, circle(radius: 44pt, fill: C-guide.lighten(72%)))
  place(bottom + center, dy: -4pt,
    text(font: F-body, size: 8.5pt, fill: C-soft, "BIJAK • Langkah Pertama ke Tahun 1"))
  place(bottom + right, dx: -8pt, dy: -8pt,
    context circle(radius: 15pt, fill: white, stroke: 1.8pt + C-guide,
      align(center + horizon, text(font: F-head, size: 11.5pt, fill: C-soft, weight: "bold", str(counter(page).get().first())))))
}

// adult-facing page opener: in-flow accent chip (works with pageframe)
#let pfdoc(accent, chip, body) = {
  box(width: 100%, fill: accent, radius: 12pt, inset: (x: 12pt, y: 5pt),
    text(font: F-head, size: 11.5pt, fill: white, weight: "bold", tracking: 0.6pt, chip))
  v(14pt)
  body
}
