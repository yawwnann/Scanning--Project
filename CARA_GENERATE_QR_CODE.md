# Cara Generate QR Code untuk Testing

## Metode 1: Online QR Code Generator (Paling Mudah)

### 1. QR Code Generator
**Website:** https://www.qr-code-generator.com/

**Langkah:**
1. Buka website
2. Pilih tab **"Text"**
3. Di kolom text, masukkan NIM (contoh: `2024001`)
4. Klik **"Create QR Code"**
5. Download gambar QR Code
6. Print atau tampilkan di layar untuk di-scan

### 2. QR.io
**Website:** https://qr.io/

**Langkah:**
1. Pilih "Text"
2. Masukkan NIM
3. Generate dan download

### 3. The QR Code Generator
**Website:** https://www.the-qrcode-generator.com/

**Langkah:**
1. Pilih type "Text"
2. Input NIM mahasiswa
3. Customize jika perlu
4. Download

## Metode 2: Menggunakan Python

Jika Anda familiar dengan Python, bisa generate QR Code secara batch:

```python
import qrcode

# Daftar NIM mahasiswa
nim_list = ['2024001', '2024002', '2024003', '2024004', '2024005']

for nim in nim_list:
    # Create QR Code
    qr = qrcode.QRCode(
        version=1,
        error_correction=qrcode.constants.ERROR_CORRECT_L,
        box_size=10,
        border=4,
    )
    qr.add_data(nim)
    qr.make(fit=True)
    
    # Create image
    img = qr.make_image(fill_color="black", back_color="white")
    img.save(f"qr_code_{nim}.png")
    print(f"QR Code untuk NIM {nim} berhasil dibuat!")
```

**Install library terlebih dahulu:**
```bash
pip install qrcode[pil]
```

## Metode 3: Menggunakan Google Chrome Extension

### QR Code Generator Extension
1. Install extension dari Chrome Web Store
2. Klik icon extension
3. Pilih "Text"
4. Masukkan NIM
5. Download atau print

## Metode 4: Menggunakan Microsoft Excel/Word

### Excel:
1. Install add-in "QR4Office"
2. Buat kolom berisi NIM
3. Generate QR Code untuk setiap cell
4. Print

### Word:
1. Insert > Quick Parts > Field
2. Pilih DisplayBarcode
3. Masukkan NIM
4. Format sebagai QR Code

## Tips untuk Testing

### 1. Print QR Code
- Print dengan ukuran minimal 3x3 cm untuk scan yang optimal
- Gunakan printer dengan kualitas baik
- Print pada kertas putih bersih

### 2. Display di Layar
- Gunakan brightness maksimal
- Pastikan tidak ada refleksi cahaya
- Ukuran QR Code cukup besar (minimal 200x200 pixel)

### 3. Multiple QR Codes
Buat beberapa QR Code dengan NIM berbeda:
- 2024001 - Ahmad Rizki Pratama
- 2024002 - Siti Nurhaliza
- 2024003 - Budi Santoso
- 2024004 - Dewi Lestari
- 2024005 - Eko Prasetyo

## Contoh QR Code Content

Setiap QR Code hanya berisi **NIM saja**, contoh:
```
2024001
```

**JANGAN** gunakan format seperti:
- ❌ NIM: 2024001
- ❌ Mahasiswa-2024001
- ❌ {"nim": "2024001"}

**Hanya gunakan NIM murni:**
- ✅ 2024001

## Testing di Aplikasi

1. Pastikan data mahasiswa dengan NIM tersebut sudah ada di database
2. Buka aplikasi
3. Tekan "Mulai Scan"
4. Arahkan kamera ke QR Code
5. Data mahasiswa akan muncul otomatis

## Troubleshooting

### QR Code tidak terbaca
- Pastikan pencahayaan cukup
- Jangan terlalu dekat/jauh dari kamera (jarak ideal: 10-20 cm)
- Pastikan QR Code tidak terlalu kecil
- Cek tidak ada bayangan atau refleksi

### Data tidak muncul
- Pastikan NIM di QR Code sesuai dengan data di database
- Cek tidak ada spasi atau karakter tambahan di QR Code
- NIM harus exact match

### QR Code rusak/blur
- Re-generate QR Code dengan resolusi lebih tinggi
- Print ulang dengan printer yang lebih baik
- Gunakan layar dengan brightness maksimal

## Rekomendasi

Untuk testing yang optimal:
1. ✅ Gunakan online generator (mudah dan cepat)
2. ✅ Generate QR Code dengan resolusi minimal 300x300 pixel
3. ✅ Test dengan beberapa NIM berbeda
4. ✅ Simpan QR Code dalam folder khusus untuk reuse

---

**Happy Testing! 🚀**
