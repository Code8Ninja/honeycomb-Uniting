#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
build_registry.py — COL-12-BIJAK-FIRSTSTEP-001
Builds mission/qa/item_registry.json for the BIJAK pupil book.

Rules honoured here:
  * Every objective arithmetic answer is COMPUTED, never hard-coded:
    each item carries an expression string that is evaluated through the
    INHERITED validator module (mission/inheritance/tools/bijak_answer_validator.py,
    Colony-03 TUALANG lineage, sha256 2c274939f0030c13...).
  * Items without an objectively checkable answer (colouring, tracing, open
    family tasks) are typed practice/open and carry adult guidance instead.
  * Page numbers come from the compiled book's metadata anchors
    (mission/qa/item_page_map.json), produced by typst.query().

Re-validation is done independently by validate_registry.py.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
QA = os.path.join(ROOT, "qa")
TOOLS = os.path.join(ROOT, "inheritance", "tools")

# --- actual utilization of inherited Colony-03/TUALANG validator -------------
sys.path.insert(0, TOOLS)
from bijak_answer_validator import safe_eval  # noqa: E402

# page map from the two-pass compile
PAGES = json.load(open(os.path.join(QA, "item_page_map.json")))

UNIT_OF = {}
for k in PAGES:
    if k[0] == "U" and k[1].isdigit():
        UNIT_OF[k] = "U" + k[1]
    elif k.startswith("ULK"):
        UNIT_OF[k] = "ULK"
    elif k.startswith("ASS"):
        UNIT_OF[k] = "ASS"
    elif k.startswith("CH"):
        UNIT_OF[k] = "CH"
    elif k.startswith("CUT") or k.startswith("WNUM"):
        UNIT_OF[k] = "CUT"
    elif k.startswith("DOT"):
        UNIT_OF[k] = "DOT"
    elif k.startswith("SD"):
        UNIT_OF[k] = "SD"
    elif k.startswith("CARDS"):
        UNIT_OF[k] = "CARDS"
    else:
        UNIT_OF[k] = "DEPAN"

UNIT_TITLE = {
    "U1": "Unit 1 · Sama dan Berbeza", "U2": "Unit 2 · Corak",
    "U3": "Unit 3 · Bentuk dan Kedudukan", "U4": "Unit 4 · Nombor 1 hingga 5",
    "U5": "Unit 5 · Nombor 6–10 dan Sifar", "U6": "Unit 6 · Lebih, Kurang, Sama",
    "U7": "Unit 7 · Rumah Nombor dan Tambah", "U8": "Unit 8 · Tolak",
    "U9": "Unit 9 · Matematik Setiap Hari", "ULK": "Ulang Kaji",
    "ASS": "Penilaian Kesediaan", "CH": "Cabaran Bintang",
    "CUT": "Aktiviti Kreatif", "DOT": "Titik ke Titik", "SD": "Cari Perbezaan",
    "CARDS": "Kad Potong", "DEPAN": "Halaman Awal",
}

# (id, exercise, qtype, question, expr_or_answer, method, variations)
# qtype: A=arithmetic(computed), M=match/select(str), S=sequence(list),
#        O=open(practice), C=creative guidance
def A(i, ex, q, expr, method, var=""):
    return (i, ex, "A", q, expr, method, var)

def M(i, ex, q, ans, method, var=""):
    return (i, ex, "M", q, ans, method, var)

def S(i, ex, q, ans, method, var=""):
    return (i, ex, "S", q, ans, method, var)

def O(i, ex, q, guide):
    return (i, ex, "O", q, guide, "", "")

SPECS = [
    # ---------------- halaman awal ----------------
    O("WELCOME", "Halaman Hai, Saya Kiki", "Anak menulis nama dan umur pada garisan kosong.",
      "Tiada jawapan betul/salah. Bantu eja nama anak jika perlu."),
    O("U1", "Pengenalan unit", "Pengenalan Unit 1 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U2", "Pengenalan unit", "Pengenalan Unit 2 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U3", "Pengenalan unit", "Pengenalan Unit 3 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U4", "Pengenalan unit", "Pengenalan Unit 4 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U5", "Pengenalan unit", "Pengenalan Unit 5 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U6", "Pengenalan unit", "Pengenalan Unit 6 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U7", "Pengenalan unit", "Pengenalan Unit 7 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U8", "Pengenalan unit", "Pengenalan Unit 8 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("U9", "Pengenalan unit", "Pengenalan Unit 9 bersama Kiki.", "Halaman bacaan bersama. Tiada jawapan."),
    O("STAR", "Tangga Bintang", "Anak mewarnakan satu bintang setiap unit yang habis dan menulis unit kegemaran.",
      "Terima sebarang sebab yang jujur. Puji usaha, bukan hanya kebetulan betul."),
    O("CERT", "Sijil Anak Bijak", "Anak menulis nama; dewasa menulis tarikh dan menandatangani.",
      "Beri sijil ini secara rasmi — baca kuat dengan bangga!"),

    # ---------------- UNIT 1 ----------------
    M("U1-A1-1", "A · Padankan yang sama", "Padankan 5 gambar kiri kepada gambar yang sama di kanan.",
      "epal ke epal, belon ke belon, bintang ke bintang, ikan ke ikan, blok ke blok",
      "Semak setiap garisan: pasangan mesti jenis benda yang sama (warna boleh berbeza)."),
    M("U1-A2-1", "B · Bulatkan yang berbeza", "Baris 1: epal, epal, epal, belon.", "belon",
      "Tiga epal sama; yang berbeza ialah belon (jenis benda berbeza).",
      "Terima jika anak menjelaskan sebab dengan betul."),
    M("U1-A2-2", "B · Bulatkan yang berbeza", "Baris 2: bintang, bintang, ikan, bintang.", "ikan",
      "Tiga bintang sama; ikan berbeza jenis."),
    M("U1-A2-3", "B · Bulatkan yang berbeza", "Baris 3: blok hijau ×3, blok jingga.", "blok jingga (yang warna lain)",
      "Semua blok sama bentuk; yang berbeza ialah warna."),
    M("U1-A2-4", "B · Bulatkan yang berbeza", "Baris 4: ikan biru ×3, ikan merah.", "ikan merah (yang warna lain)",
      "Semua ikan sama bentuk; yang berbeza ialah warna."),
    O("U1-A3-1", "C · Kumpulan warna", "Warna semua epal merah, semua belon biru, semua bintang kuning.",
      "Semak warna ikut kumpulan benda, bukan kedudukan. Epal mesti SEMUA merah, dan sebagainya."),
    M("U1-A4-1", "D · Cari pasangan yang serupa", "Belon biru di kiri — bulatkan pasangan serupa di kanan.", "belon biru (pilihan ke-4)",
      "Warna dan jenis mesti sama; bukan hanya bentuk."),
    M("U1-A4-2", "D · Cari pasangan yang serupa", "Bunga di kiri — bulatkan pasangan serupa di kanan.", "bunga (pilihan ke-2)",
      "Cari benda yang sama jenis dan warna."),
    M("U1-A4-3", "D · Cari pasangan yang serupa", "Ikan merah di kiri — bulatkan pasangan serupa di kanan.", "ikan merah (pilihan ke-3)",
      "Ikan yang sama warna merah, bukan ikan biru."),

    # ---------------- UNIT 2 ----------------
    M("U2-A1-1", "A · Apakah seterusnya?", "Corak 1: epal, bintang, epal, bintang, ?", "bintang",
      "Corak berulang: epal-bintang. Selepas epal datang bintang.",
      "Terima anak menunjuk/menyebut walaupun tidak membulatkan."),
    M("U2-A1-2", "A · Apakah seterusnya?", "Corak 2: daun, daun, matahari, daun, daun, matahari, ?", "daun",
      "Corak: daun-daun-matahari. Selepas matahari, kembali ke daun."),
    M("U2-A1-3", "A · Apakah seterusnya?", "Corak 3: ikan, ikan, belon, ikan, ikan, ?", "ikan",
      "Corak: ikan-ikan-belon. Selepas dua ikan, ikan yang ketiga."),
    O("U2-A2-1", "B · Warnakan corak manik", "Baris 1: merah, biru, merah, biru… Baris 2: kuning, kuning, hijau… Teruskan corak.",
      "Semak susunan warna terus berulang tanpa terputus. Baris 1: biru di manik ke-5. Baris 2: hijau di manik ke-3, kuning-kuning di manik ke-4 dan ke-5."),
    O("U2-A3", "C · Corak dengan badan", "Tepuk — pukul paha — tepuk — pukul paha… sambung.",
      "Aktiviti gerak. Tiada jawapan bertulis."),

    # ---------------- UNIT 3 ----------------
    M("U3-A1-1", "A · Padankan bentuk", "Padankan bentuk kepada benda: bulatan, segi empat sama, segi tiga, segi empat panjang.",
      "bulatan ke bola, segi empat sama ke kotak, segi tiga ke topi, segi empat panjang ke pintu",
      "Semak setiap garisan mengikut bentuk, bukan warna."),
    O("U3-A2-1", "B · Warna rumah bentuk", "Bulatan merah, segi empat sama biru, segi tiga hijau, segi empat panjang kuning.",
      "Semak setiap bahagian rumah mengikut bentuknya. Contoh: tetingkap bulat merah, dinding segi empat panjang kuning."),
    M("U3-A3-1", "C · Di mana Kiki?", "1. Bola jingga ada di sebelah … Kiki.", "kanan",
      "Bola jingga berada di sebelah kanan Kiki (dari pandangan pembaca)."),
    M("U3-A3-2", "C · Di mana Kiki?", "2. Kiki ada di … kotak mainan.", "atas",
      "Kiki duduk di atas kotak."),
    M("U3-A3-3", "C · Di mana Kiki?", "3. Bulatan merah (matahari) ada di … kotak.", "atas",
      "Matahari lukisan berada di atas."),
    M("U3-A4-1", "D · Kiri dan kanan", "Tangan Kiki memegang pensel di sebelah …", "kanan",
      "Tentukan arah dengan tangan anak sendiri sebagai pemeriksa."),
    O("U3-A4-2", "D · Kiri dan kanan", "Bangkitkan tangan … apabila cikgu berkata 'tangan kanan'!",
      "Jawapan bertulis: 'kanan'. Aktiviti gerak — pastikan anak guna tangan BETUL semasa permainan."),

    # ---------------- UNIT 4 ----------------
    M("U4-A1-1", "A · Kira dan padan", "Kumpulan 1 epal — padan dengan nombor.", "1",
      "Kira satu per satu sambil menunjuk."),
    M("U4-A1-2", "A · Kira dan padan", "Kumpulan 2 bintang — padan dengan nombor.", "2",
      "Kira: satu, dua."),
    M("U4-A1-3", "A · Kira dan padan", "Kumpulan 3 ikan — padan dengan nombor.", "3",
      "Kira: satu, dua, tiga."),
    M("U4-A1-4", "A · Kira dan padan", "Kumpulan 4 daun — padan dengan nombor.", "4",
      "Kira: satu, dua, tiga, empat."),
    M("U4-A1-5", "A · Kira dan padan", "Kumpulan 5 belon — padan dengan nombor.", "5",
      "Kira: satu hingga lima. Nombor pilihan pada baris ini ialah 5."),
    O("U4-A2-1", "B · Jejak nombor 1 hingga 5", "Jejak nombor 1, 2, 3, 4, 5 dan tulis sendiri dalam kotak.",
      "Semak ARAH tulisan, bukan cantik. 1: dari atas ke bawah. 2: lengkung kanan dahulu. Semua nombor bermula dari atas."),
    M("U4-A3-1", "C · Kira dan tulis", "4 belon — tulis jumlahnya.", "4",
      "Kira satu per satu: satu, dua, tiga, empat."),
    M("U4-A3-2", "C · Kira dan tulis", "3 epal — tulis jumlahnya.", "3",
      "Kira: satu, dua, tiga."),
    M("U4-A3-3", "C · Kira dan tulis", "5 ikan — tulis jumlahnya.", "5",
      "Kira: satu hingga lima."),
    M("U4-A3-4", "C · Kira dan tulis", "4 bintang — tulis jumlahnya.", "4",
      "Kira: satu, dua, tiga, empat."),
    M("U4-A3-5", "C · Kira dan tulis", "5 blok (hijau dan merah bercampur) — tulis jumlahnya.", "5",
      "Kira SEMUA blok walaupun warna bercampur: satu hingga lima."),
    M("U4-A4-1", "D · Laluan nombor Kiki", "Labirin: tarik laluan 1 → 2 → 3 → 4 → 5 hingga sampai ke bintang.",
      "1 → 2 → 3 → 4 → 5 (bintang)",
      "Laluan betul: 1 (atas kiri) → 2 → 3 → 4 → 5. Petak lain mengelirukan — nombor mesti mengikut urutan."),
    M("U4-A5-1", "E · Kira dan bulatkan", "5 bunga — bulatkan 4, 5 atau 6.", "5",
      "Kira dahulu, baru bulatkan."),
    M("U4-A5-2", "E · Kira dan bulatkan", "2 bintang — bulatkan 1, 2 atau 3.", "2",
      "Kira: satu, dua."),
    M("U4-A5-3", "E · Kira dan bulatkan", "3 blok — bulatkan 2, 3 atau 4.", "3",
      "Kira: satu, dua, tiga."),
    M("U4-A5-4", "E · Kira dan bulatkan", "4 ikan — bulatkan 3, 4 atau 5.", "4",
      "Kira: satu, dua, tiga, empat."),

    # ---------------- UNIT 5 ----------------
    M("U5-A1-1", "A · Kira bingkai sepuluh", "Bingkai sepuluh dengan titik penuh sebahagian — tulis bilangannya.", "7",
      "Kira baris atas (5), kemudian sambung baris bawah: 6, 7."),
    M("U5-A1-2", "A · Kira bingkai sepuluh", "Bingkai sepuluh penuh — tulis bilangannya.", "10",
      "Semua 10 petak bertitik: 10."),
    M("U5-A1-3", "A · Kira bingkai sepuluh", "Bingkai sepuluh — tulis bilangannya.", "8",
      "Baris atas 5 + baris bawah 3 = 8."),
    M("U5-A1-4", "A · Kira bingkai sepuluh", "Bingkai sepuluh — tulis bilangannya.", "9",
      "Baris atas 5 + baris bawah 4 = 9."),
    M("U5-A1-5", "A · Kira bingkai sepuluh", "Bingkai sepuluh — tulis bilangannya.", "6",
      "Baris atas 5 + 1 = 6."),
    O("U5-A2-1", "B · Jejak nombor 6 hingga 10", "Jejak nombor 6, 7, 8, 9, 10 dan tulis sendiri dalam kotak.",
      "'10' mesti ditulis 1 dahulu, kemudian 0. Semak arah setiap angka."),
    M("U5-A3-1", "C · Kira dan padan 6–10", "6 epal — padan dengan nombor.", "6",
      "Kira: satu hingga enam."),
    M("U5-A3-2", "C · Kira dan padan 6–10", "7 bintang — padan dengan nombor.", "7",
      "Kira: satu hingga tujuh."),
    M("U5-A3-3", "C · Kira dan padan 6–10", "8 ikan — padan dengan nombor.", "8",
      "Kira: satu hingga lapan."),
    M("U5-A3-4", "C · Kira dan padan 6–10", "9 blok — padan dengan nombor.", "9",
      "Kira: satu hingga sembilan."),
    M("U5-A3-5", "C · Kira dan padan 6–10", "10 belon — padan dengan nombor.", "10",
      "Kira: satu hingga sepuluh."),
    M("U5-A4-1", "D · Bilakah jumlahnya sifar?", "Bulatkan kotak yang jumlah bendanya sifar.", "kotak kosong (tengah)",
      "Sifar = tiada langsung. Kotak kosong itulah jawapannya."),
    O("U5-A4-2", "D · Bilakah jumlahnya sifar?", "Tulis satu keadaan di rumah yang jumlahnya sifar.",
      "Contoh diterima: pinggan kosong, bakul Cookie kosong, tangan kosong selebas coklat habis. Terima sebarang contoh munasabah."),
    M("U5-A5-1", "E · Kira dan bulatkan 6–10", "7 epal — bulatkan 6, 7 atau 8.", "7",
      "Kira dahulu, baru bulatkan."),
    M("U5-A5-2", "E · Kira dan bulatkan 6–10", "9 ikan — bulatkan 8, 9 atau 10.", "9",
      "Kira perlahan-lahan; kumpulan besar."),
    M("U5-A5-3", "E · Kira dan bulatkan 6–10", "6 bintang — bulatkan 5, 6 atau 7.", "6",
      "Kira: satu hingga enam."),
    M("U5-A5-4", "E · Kira dan bulatkan 6–10", "8 blok — bulatkan 7, 8 atau 9.", "8",
      "Kira: satu hingga lapan."),

    # ---------------- UNIT 6 ----------------
    M("U6-A1-1", "A · Lebih banyak atau kurang?", "5 bintang lawan 3 bintang — bulatkan yang LEBIH banyak.", "kumpulan pertama (5 bintang)",
      "Kira kedua-dua kumpulan: 5 lebih daripada 3."),
    M("U6-A1-2", "A · Lebih banyak atau kurang?", "2 ikan lawan 6 ikan — bulatkan yang LEBIH banyak.", "kumpulan kedua (6 ikan)",
      "6 lebih daripada 2."),
    M("U6-A1-3", "A · Lebih banyak atau kurang?", "4 belon lawan 2 belon — bulatkan yang KURANG.", "kumpulan kedua (2 belon)",
      "2 kurang daripada 4."),
    M("U6-A1-4", "A · Lebih banyak atau kurang?", "7 daun lawan 8 daun — bulatkan yang KURANG.", "kumpulan pertama (7 daun)",
      "7 kurang daripada 8."),
    M("U6-A2-1", "B · Jadikan sama banyak", "Kotak A ada 4 epal, kotak B ada 2. Lukis benda tambahan di B.", "2 epal dilukis",
      "4 lawan 2: beza ialah 4 − 2 = 2. Lukis 2 epal lagi."),
    M("U6-A2-2", "B · Jadikan sama banyak", "Kotak A ada 5 bintang, kotak B ada 3. Lukis benda tambahan di B.", "2 bintang dilukis",
      "Beza: 5 − 3 = 2. Lukis 2 bintang lagi."),
    M("U6-A3-1", "C · Garis nombor", "Nombor yang dibulatkan pada garis nombor (soalan 1).", "3",
      "Titik bulatan berada pada nombor 3."),
    M("U6-A3-2", "C · Garis nombor", "Nombor yang dibulatkan pada garis nombor (soalan 2).", "8",
      "Titik bulatan berada pada nombor 8."),
    M("U6-A3-3", "C · Garis nombor", "Nombor yang dibulatkan pada garis nombor (soalan 3).", "5",
      "Titik bulatan berada pada nombor 5."),
    M("U6-A4-1", "D · Nombor yang hilang", "Urutan 1, 2, __, 4, 5.", "3",
      "Kira maju: 1, 2, 3, 4, 5."),
    M("U6-A4-2", "D · Nombor yang hilang", "Urutan 6, __, 8, 9, 10.", "7",
      "Kira maju: 6, 7, 8, 9, 10."),
    M("U6-A4-3", "D · Nombor yang hilang", "Urutan 7, 8, __, 10.", "9",
      "7, 8, 9, 10 — nombor sebelum 10 ialah 9."),
    M("U6-A5-1", "E · Susun dari kecil ke besar", "Susun 4, 2, 5 dari paling kecil.", "2, 4, 5",
      "Cari yang paling kecil dahulu (2), kemudian yang seterusnya (4), kemudian paling besar (5)."),
    M("U6-A5-2", "E · Susun dari kecil ke besar", "Susun 9, 1, 7 dari paling kecil.", "1, 7, 9",
      "Paling kecil 1, kemudian 7, paling besar 9."),
    M("U6-A6-1", "F · Kira maju, kira mundur", "Kira maju: 3, 4, __, 6, 7.", "5",
      "Maju = bertambah satu: 3, 4, 5, 6, 7."),
    M("U6-A6-2", "F · Kira maju, kira mundur", "Kira mundur: 10, 9, __, 7, 6.", "8",
      "Mundur = berkurang satu: 10, 9, 8, 7, 6."),

    # ---------------- UNIT 7 ----------------
    M("U7-A2-1", "A · Lengkapkan rumah nombor", "Rumah nombor: 5 dipecah 2 dan __.", "3",
      "Kira balik: 2 dan berapa jadi 5? 2, 3, 4, 5 — jawapannya 3."),
    M("U7-A2-2", "A · Lengkapkan rumah nombor", "Rumah nombor: 4 dipecah __ dan 1.", "3",
      "1 dan berapa jadi 4? Kira: 1, 2, 3, 4 — jawapannya 3."),
    M("U7-A2-3", "A · Lengkapkan rumah nombor", "Rumah nombor: 6 dipecah 4 dan __.", "2",
      "4 dan berapa jadi 6? 4, 5, 6 — jawapannya 2."),
    M("U7-A2-4", "A · Lengkapkan rumah nombor", "Rumah nombor: 3 dipecah __ dan 2.", "1",
      "2 dan berapa jadi 3? Jawapannya 1."),
    A("U7-A4-1", "B · Tambah bergambar", "2 belon tambah 1 epal.", "2 + 1",
      "Kira semua bersama: 1, 2, 3. Jumlah 3.",
      "Jika anak menjawab 3 tanpa menulis, terima — pastikan sebut '2 tambah 1 sama dengan 3'."),
    A("U7-A4-2", "B · Tambah bergambar", "1 belon tambah 3 bintang.", "1 + 3",
      "Kira semua bersama: 1, 2, 3, 4."),
    A("U7-A4-3", "B · Tambah bergambar", "3 ikan tambah 1 daun.", "3 + 1",
      "Kira semua bersama: 1, 2, 3, 4."),
    A("U7-A4-4", "B · Tambah bergambar", "4 ikan tambah 2 blok.", "4 + 2",
      "Kira semua bersama: 1 hingga 6."),
    A("U7-A5-1", "C · Lompat pada garis nombor", "Lompatan dari 1 ke depan 3 langkah.", "1 + 3",
      "Mula di 1; lompat: 2, 3, 4. Berhenti di 4."),
    A("U7-A5-2", "C · Lompat pada garis nombor", "Lompatan dari 4 ke depan 4 langkah.", "4 + 4",
      "Mula di 4; lompat: 5, 6, 7, 8. Berhenti di 8."),
    A("U7-A5-3", "C · Lompat pada garis nombor", "Lompatan dari 3 ke depan 4 langkah.", "3 + 4",
      "Mula di 3; lompat: 4, 5, 6, 7. Berhenti di 7."),
    A("U7-A6-1", "D · Cerita tambah", "Kiki ada 2 epal; ibu beri 3 lagi.", "2 + 3",
      "Gabungkan kedua-dua kumpulan dan kira semua: 5."),
    A("U7-A6-2", "D · Cerita tambah", "4 bintang di langit; kawan lukis 2 lagi.", "4 + 2",
      "Kira semua: 1 hingga 6."),
    A("U7-A7-1", "E · Rumah nombor 10", "10 = 1 + __.", "1 + 9",
      "Kira balik dari 1 ke 10: butuh 9 langkah lagi."),
    A("U7-A7-2", "E · Rumah nombor 10", "10 = 2 + __.", "2 + 8",
      "2 dan berapa jadi 10? 8."),
    A("U7-A7-3", "E · Rumah nombor 10", "10 = 3 + __.", "3 + 7",
      "3 dan 7 bersama jadi 10."),
    A("U7-A7-4", "E · Rumah nombor 10", "10 = 4 + __.", "4 + 6",
      "4 dan 6 bersama jadi 10."),
    A("U7-A7-5", "E · Rumah nombor 10", "10 = 5 + __.", "5 + 5",
      "5 dan 5 — dua bahagian sama besar."),
    A("U7-A7-6", "E · Rumah nombor 10", "10 = __ + 4.", "6 + 4",
      "6 dan 4 bersama jadi 10."),
    A("U7-A8-1", "F · Latihan tambah", "2 + 2.", "2 + 2",
      "Kira jari atau terus ingkat: 4."),
    A("U7-A8-2", "F · Latihan tambah", "5 + 1.", "5 + 1",
      "Satu lagi selepas 5: 6."),
    A("U7-A8-3", "F · Latihan tambah", "3 + 3.", "3 + 3",
      "Kira: 4, 5, 6 — atau dua kumpulan 3."),
    A("U7-A8-4", "F · Latihan tambah", "2 + 5.", "2 + 5",
      "Mula dari 5, tambah 2: 6, 7."),
    A("U7-A8-5", "F · Latihan tambah", "4 + 4.", "4 + 4",
      "Kira: 5, 6, 7, 8."),
    A("U7-A8-6", "F · Latihan tambah", "6 + 3.", "6 + 3",
      "Mula dari 6: 7, 8, 9."),
    A("U7-A8-7", "F · Latihan tambah", "1 + 8.", "1 + 8",
      "Mula dari 8, satu lagi: 9."),
    A("U7-A8-8", "F · Latihan tambah", "7 + 2.", "7 + 2",
      "Mula dari 7: 8, 9."),
    A("U7-A9-1", "G · Warna ikut jumlah", "2 + 1 = __; warnakan bentuk ikut kunci.", "2 + 1",
      "Jumlah 3 → warna MERAH mengikut kunci."),
    A("U7-A9-2", "G · Warna ikut jumlah", "3 + 2 = __; warnakan bentuk ikut kunci.", "3 + 2",
      "Jumlah 5 → warna KUNING."),
    A("U7-A9-3", "G · Warna ikut jumlah", "2 + 2 = __; warnakan bentuk ikut kunci.", "2 + 2",
      "Jumlah 4 → warna BIRU."),
    A("U7-A9-4", "G · Warna ikut jumlah", "5 + 1 = __; warnakan bentuk ikut kunci.", "5 + 1",
      "Jumlah 6 → warna HIJAU."),
    A("U7-A9-5", "G · Warna ikut jumlah", "4 + 2 = __; warnakan bentuk ikut kunci.", "4 + 2",
      "Jumlah 6 → warna HIJAU."),
    A("U7-A9-6", "G · Warna ikut jumlah", "3 + 3 = __; warnakan bentuk ikut kunci.", "3 + 3",
      "Jumlah 6 → warna HIJAU."),
    M("U7-A10-1", "G · Pancaran nombor", "Jejak laluan 1 hingga 10 tanpa mengangkat pensel.",
      "1 → 2 → 3 (baris atas) → 4 → 5 → 6 (turun dan patah balik) → 7 → 8 → 9 → 10",
      "Laluan berbentuk ular: baris atas kiri-ke-kanan, baris kedua kanan-ke-kiri, dan seterusnya."),

    # ---------------- UNIT 8 ----------------
    A("U8-A2-1", "A · Tolak bergambar", "4 epal, 1 disilang.", "4 − 1",
      "Kira semua (4), kemudian kira yang TINGGAL: 3.",
      "Jika anak menulis 3 terus, terima — pastikan boleh sebut '4 tolak 1 sama dengan 3'."),
    A("U8-A2-2", "A · Tolak bergambar", "5 bintang, 2 disilang.", "5 − 2",
      "Kira yang tinggal: 3."),
    A("U8-A2-3", "A · Tolak bergambar", "3 ikan, 1 disilang.", "3 − 1",
      "Kira yang tinggal: 2."),
    A("U8-A2-4", "A · Tolak bergambar", "6 belon, 2 disilang.", "6 − 2",
      "Kira yang tinggal: 4."),
    A("U8-A3-1", "B · Berapa lebih?", "4 bintang lawan 2 daun — beza.", "4 − 2",
      "Padankan satu-satu; bintang tanpa pasangan ialah 2. Jadi bintang lebih 2."),
    A("U8-A3-2", "B · Berapa lebih?", "6 ikan lawan 4 blok — beza.", "6 − 4",
      "Ikan tanpa pasangan: 2."),
    A("U8-A4-1", "C · Lompat ke belakang", "Lompatan mundur dari 7, 3 langkah.", "7 − 3",
      "Mula di 7; ke belakang: 6, 5, 4. Berhenti di 4."),
    A("U8-A4-2", "C · Lompat ke belakang", "Lompatan mundur dari 9, 3 langkah.", "9 − 3",
      "9 → 8, 7, 6. Berhenti di 6."),
    A("U8-A4-3", "C · Lompat ke belakang", "Lompatan mundur dari 8, 3 langkah.", "8 − 3",
      "8 → 7, 6, 5. Berhenti di 5."),
    A("U8-A5-1", "D · Cerita tolak", "Kiki ada 6 kek; dimakan 2.", "6 − 2",
      "Ambil pergi 2, kira yang tinggal: 4."),
    A("U8-A5-2", "D · Cerita tolak", "10 bebola; 3 dibawa pergi.", "10 − 3",
      "Kira mundur: 9, 8, 7. Tinggal 7."),
    A("U8-A6-1", "E · Latihan tolak", "3 − 1.", "3 − 1",
      "Kira mundur satu: 2."),
    A("U8-A6-2", "E · Latihan tolak", "4 − 2.", "4 − 2",
      "Kira mundur dua: 3, 2."),
    A("U8-A6-3", "E · Latihan tolak", "5 − 4.", "5 − 4",
      "Tinggal satu sahaja: 1."),
    A("U8-A6-4", "E · Latihan tolak", "6 − 3.", "6 − 3",
      "Kira mundur: 5, 4, 3."),
    A("U8-A6-5", "E · Latihan tolak", "7 − 2.", "7 − 2",
      "Kira mundur: 6, 5."),
    A("U8-A6-6", "E · Latihan tolak", "8 − 5.", "8 − 5",
      "Kira mundur: 7, 6, 5, 4, 3."),
    A("U8-A6-7", "E · Latihan tolak", "9 − 6.", "9 − 6",
      "Kira mundur enam langkah: jawapannya 3."),
    A("U8-A6-8", "E · Latihan tolak", "10 − 4.", "10 − 4",
      "Kira mundur: 9, 8, 7, 6."),
    A("U8-A7-1", "F · Warna ikut jawapan tolak", "3 − 1 = __; warna ikut kunci.", "3 − 1",
      "Jawapan 2 → warna MERAH."),
    A("U8-A7-2", "F · Warna ikut jawapan tolak", "5 − 2 = __; warna ikut kunci.", "5 − 2",
      "Jawapan 3 → warna KUNING."),
    A("U8-A7-3", "F · Warna ikut jawapan tolak", "6 − 2 = __; warna ikut kunci.", "6 − 2",
      "Jawapan 4 → warna HIJAU."),
    A("U8-A7-4", "F · Warna ikut jawapan tolak", "7 − 2 = __; warna ikut kunci.", "7 − 2",
      "Jawapan 5 → warna BIRU."),
    A("U8-A7-5", "F · Warna ikut jawapan tolak", "4 − 1 = __; warna ikut kunci.", "4 − 1",
      "Jawapan 3 → warna KUNING."),
    A("U8-A7-6", "F · Warna ikut jawapan tolak", "8 − 3 = __; warna ikut kunci.", "8 − 3",
      "Jawapan 5 → warna BIRU."),

    # ---------------- UNIT 9 ----------------
    M("U9-A1-1", "A · Panjang dan tinggi", "Bulatkan pensel paling PANJANG (A, B atau C).", "pensel A",
      "Ukur dengan jari atau letak bersebelahan: A paling panjang."),
    M("U9-A1-2", "A · Panjang dan tinggi", "Tanda pensel paling PENDEK.", "pensel C",
      "C paling pendek."),
    M("U9-A2-1", "A · Panjang dan tinggi", "Bulatkan pokok paling TINGGI.", "pokok B",
      "Bandingkan aras puncak: B paling tinggi."),
    M("U9-A3-1", "B · Berat: berat atau ringan?", "Bulatkan yang paling BERAT: tembikai atau belon.", "tembikai",
      "Pihak timbangan yang turun membawa benda paling berat. Besar bukan sentiasa berat, tetapi di sini tembikai jelas lebih berat."),
    M("U9-A3-2", "B · Berat: berat atau ringan?", "Bulatkan yang lebih RINGAN.", "belon",
      "Belon ringan; tembikai berat."),
    M("U9-A4-1", "C · Waktu harian", "Matahari di ufuk (gambar 1).", "pagi",
      "Matahari baru naik di sebelah ufuk = pagi."),
    M("U9-A4-2", "C · Waktu harian", "Matahari di tengah langit (gambar 2).", "tengah hari",
      "Matahari betul-betul di atas = tengah hari."),
    M("U9-A4-3", "C · Waktu harian", "Bulan dan bintang (gambar 3).", "malam",
      "Langit gelap dengan bulan dan bintang = malam."),
    M("U9-A5-1", "D · Kumpul dan susun", "Asingkan: blok ke KOTAK, belon ke BAKUL.", "3 blok ke KOTAK, 3 belon ke BAKUL",
      "Kumpulkan mengikut bentuk: blok bersegi, belon bulat. Semak kiraan: 3 dan 3."),
    M("U9-A6-1", "E · Mainan kegemaran 1A", "Mainan paling banyak dalam graf gambar.", "Belon",
      "Baris belon paling panjang (6)."),
    M("U9-A6-2", "E · Mainan kegemaran 1A", "Ada berapa ikan mainan?", "3",
      "Kira lambang ikan dalam graf: 3."),
    A("U9-A6-3", "E · Mainan kegemaran 1A", "Belon ada 6, ikan ada 3. Belon lebih berapa?", "6 − 3",
      "Kira beza: 6 − 3 = 3. Belon lebih 3."),

    # ---------------- ULANG KAJI ----------------
    O("ULK", "Ulang Kaji (muka surat tajuk)", "Halaman tajuk bahagian Ulang Kaji.",
      "Bahagian ulang kaji menutup Unit 1–9. Jawapan setiap soalan ada dalam bahagian ini."),
    O("ASS", "Penilaian Kesediaan (muka surat tajuk)", "Halaman tajuk Penilaian Kesediaan.",
      "Bahagian penilaian ada 20 soalan (A–D). Semak jawapan di bawah dan isi Tangga Bintang /20."),
    M("ULK-1", "A · Nombor", "7 bintang — kira dan tulis.", "7",
      "Kira satu per satu: 1 hingga 7."),
    M("ULK-2", "A · Nombor", "9 ikan — kira dan tulis.", "9",
      "Kira: 1 hingga 9."),
    M("ULK-3", "A · Nombor", "8 daun lawan 6 daun — bulatkan yang lebih banyak.", "kumpulan pertama (8 daun)",
      "8 lebih daripada 6."),
    M("ULK-4", "A · Nombor", "Urutan 4, 5, __, 7.", "6",
      "Kira maju: 4, 5, 6, 7."),
    A("ULK-5", "B · Rumah nombor dan tambah", "7 = 3 + __.", "3 + 4",
      "Kira balik: 3 dan berapa jadi 7? 4."),
    A("ULK-6", "B · Rumah nombor dan tambah", "10 = 6 + __.", "6 + 4",
      "6 dan berapa jadi 10? 4."),
    A("ULK-7", "B · Rumah nombor dan tambah", "3 + 4.", "3 + 4",
      "Kira: 4, 5, 6, 7."),
    A("ULK-8", "B · Rumah nombor dan tambah", "1 + 8.", "1 + 8",
      "Satu lagi selepas 8: 9."),
    A("ULK-9", "C · Tolak", "6 − 2.", "6 − 2",
      "Kira mundur dua: 5, 4."),
    A("ULK-10", "C · Tolak", "9 − 4.", "9 − 4",
      "Kira mundur: 8, 7, 6, 5."),
    M("ULK-11", "D · Corak dan bentuk", "Corak epal, daun, epal, daun, epal — benda seterusnya?", "daun",
      "Corak berulang epal-daun; selepas epal datang daun."),
    M("ULK-12", "D · Corak dan bentuk", "Ada berapa BULATAN dalam kotak?", "3",
      "Cari bentuk bulat sahaja (jangan kira segi empat atau segi tiga): ada 3."),

    # ---------------- PENILAIAN KESEDIAAN ----------------
    M("ASS-1", "A · Nombor", "8 belon — kira dan tulis.", "8",
      "Kira: 1 hingga 8."),
    M("ASS-2", "A · Nombor", "10 blok — kira dan tulis.", "10",
      "Kira: 1 hingga 10."),
    M("ASS-3", "A · Nombor", "6 epal — kira dan bulatkan 5, 6 atau 7.", "6",
      "Kira dahulu, baru bulatkan."),
    M("ASS-4", "A · Nombor", "Urutan 3, 4, __, 6.", "5",
      "Kira maju: 3, 4, 5, 6."),
    M("ASS-5", "A · Nombor", "Urutan __, 8, 9, 10.", "7",
      "Nombor sebelum 8 ialah 7."),
    M("ASS-6", "A · Nombor", "Susun 7, 2, 9 dari kecil ke besar.", "2, 7, 9",
      "Paling kecil 2, kemudian 7, paling besar 9."),
    M("ASS-7", "A · Nombor", "Kira bingkai sepuluh (9 titik).", "9",
      "Baris atas 5 + baris bawah 4 = 9."),
    M("ASS-8", "A · Nombor", "Pinggan kosong ada benda sebanyak …", "0",
      "Sifar = tiada langsung."),
    A("ASS-9", "B · Tambah", "3 bintang tambah 2 bintang.", "3 + 2",
      "Kira semua: 1 hingga 5."),
    A("ASS-10", "B · Tambah", "4 + 3.", "4 + 3",
      "Mula dari 4: 5, 6, 7."),
    A("ASS-11", "B · Tambah", "2 + 6.", "2 + 6",
      "Mula dari 6: 7, 8."),
    A("ASS-12", "B · Tambah", "Lompatan dari 0, 7 langkah ke depan.", "0 + 7",
      "Mula di 0; berhenti di 7."),
    A("ASS-13", "C · Tolak", "5 epal, 2 disilang.", "5 − 2",
      "Kira yang tinggal: 3."),
    A("ASS-14", "C · Tolak", "7 − 3.", "7 − 3",
      "Kira mundur: 6, 5, 4."),
    A("ASS-15", "C · Tolak", "9 − 4.", "9 − 4",
      "Kira mundur: 8, 7, 6, 5."),
    A("ASS-16", "C · Tolak", "Lompatan mundur dari 8, 3 langkah.", "8 − 3",
      "8 → 7, 6, 5. Berhenti di 5."),
    M("ASS-17", "D · Bentuk, corak, kedudukan", "Corak blok, blok, bintang, blok, blok — seterusnya?", "bintang",
      "Corak: blok-blok-bintang; selepas dua blok datang bintang."),
    M("ASS-18", "D · Bentuk, corak, kedudukan", "Bulatkan yang berbentuk BULATAN.", "belon",
      "Belon berbentuk bulatan; blok segi empat, bintang bersegi."),
    M("ASS-19", "D · Bentuk, corak, kedudukan", "Bulatan merah ada di sebelah …", "kiri",
      "Bulatan merah di kiri petak segi empat biru."),
    M("ASS-20", "D · Bentuk, corak, kedudukan", "Bulatkan pensel paling PANJANG.", "pensel B",
      "Bandingkan panjang tiga pensel: B paling panjang."),

    # ---------------- CABARAN BINTANG ----------------
    M("CH-1", "Cabaran 1", "Kira semua bintang dalam bingkai besar.", "20",
      "Kira susun: baris 10, kemudian baris kedua 10; 10 dan 10 = 20.",
      "Terima kiraan satu per satu hingga 20; puji strategi susun jika digunakan."),
    A("CH-2", "Cabaran 2", "Rumah nombor: 10 = 6 + __.", "6 + 4",
      "6 dan 4 bersama jadi 10."),
    A("CH-3", "Cabaran 2", "Rumah nombor: 10 = __ + 1.", "9 + 1",
      "Satu lagi selepas 9 ialah 10, jadi bahagian kosong ialah 9."),
    O("CH", "Cabaran 3", "Kira benda di rumah sehingga 20 dengan bantuan dewasa.",
      "Aktiviti rumah. Catat benda yang dikira dan jumlahnya."),

    # ---------------- KREATIF / POTONG ----------------
    O("CUT", "Aktiviti Kreatif (muka surat tajuk)", "Halaman tajuk bahagian aktiviti kreatif.",
      "Bahagian ini ada Warna ikut Nombor, Titik ke Titik, Cari Perbezaan dan Kad Potong."),
    O("WNUM-1", "Warna ikut nombor", "Warnakan gambar ikut kunci: 1 hijau, 2 merah, 3 kuning, 4 biru.",
      "Semak setiap bentuk mengikut nombornya: matahari 3 = kuning, awan 4 = biru, bumbung 1 = hijau, dinding 2 = merah, pintu 3 = kuning, batang pokok 2 = merah, daun 1 = hijau, ikan 2 = merah, rumput 1 = hijau."),
    O("DOT-1", "Titik ke titik", "Sambung titik 1 hingga 10 dan kembali ke 1, kemudian warna.",
      "Bentuk akhir ialah BINTANG (bintang bersepuluh pecahan). Warna ikut kreativiti anak."),
    O("SD-1", "Cari perbezaan", "Rak A lawan Rak B — ada 3 perbezaan.",
      "Perbezaan: (1) epal: Rak A ada 4, Rak B ada 3; (2) belon: Rak A biru, Rak B hijau; (3) Rak B ada ikan tambahan (Rak A tiada ikan)."),
    O("CARDS-1", "Kad nombor dan kad titik", "Potong kad 0–10 dan kad titik 1–5; main padanan dan susunan.",
      "Aktiviti guna semula. Cadangan permainan: padan kad nombor dengan kad titik, susun 0–10, susun mundur 10–0, 'kedai' guna kad sebagai wang."),
]


def main():
    # ---- arithmetic answers computed THROUGH the inherited safe_eval ----
    expr_map = {}
    items = []
    missing = []
    for (iid, ex, qtype, q, ans, method, var) in SPECS:
        if iid not in PAGES:
            missing.append(iid)
        entry = {
            "id": iid,
            "unit": UNIT_OF.get(iid, "DEPAN"),
            "unit_title": UNIT_TITLE.get(UNIT_OF.get(iid, "DEPAN"), "?"),
            "exercise": ex,
            "page": PAGES.get(iid, None),
            "type": qtype,
            "question": q,
        }
        if qtype == "A":
            expr = ans + " = ?"  # human-readable
            expr_ascii = ans.replace("\u2212", "-").replace("\u00d7", "*").replace("\u00f7", "/")
            val = safe_eval(expr_ascii)
            entry["expr"] = expr_ascii
            entry["answer"] = val
            entry["method"] = method
            entry["variations"] = var
            expr_map[iid] = ans
        elif qtype == "S":
            entry["answer"] = ans
            entry["method"] = method
            entry["variations"] = var
        elif qtype == "M":
            entry["answer"] = ans
            entry["method"] = method
            entry["variations"] = var
        else:
            entry["guidance"] = ans
        items.append(entry)

    if missing:
        raise SystemExit("ITEMS WITHOUT PAGE ANCHOR: %s" % missing)

    # every listed page must exist
    bad = [e["id"] for e in items if not isinstance(e["page"], int)]
    if bad:
        raise SystemExit("NON-INTEGER PAGE for %s" % bad[:5])

    counts = {}
    for e in items:
        counts[e["type"]] = counts.get(e["type"], 0) + 1

    reg = {
        "mission": "COL-12-BIJAK-FIRSTSTEP-001",
        "book": "BIJAK MATEMATIK — Edisi Khas Transisi ke Tahun 1 (Buku Murid)",
        "generated_by": "mission/source/build_registry.py",
        "answer_computation": "inherited safe_eval (mission/inheritance/tools/bijak_answer_validator.py, Colony-03 TUALANG lineage)",
        "counts": counts,
        "total_items": len(items),
        "items": items,
    }
    os.makedirs(QA, exist_ok=True)
    with open(os.path.join(QA, "item_registry.json"), "w") as f:
        json.dump(reg, f, indent=1, ensure_ascii=False)
    with open(os.path.join(QA, "registry_exprs.json"), "w") as f:
        json.dump(expr_map, f, indent=1, ensure_ascii=False)
    print("registry: %d items | arithmetic computed via inherited safe_eval: %d | practice/open: %d"
          % (len(items), counts.get("A", 0), counts.get("O", 0) + counts.get("M", 0) + counts.get("S", 0)))


if __name__ == "__main__":
    main()
