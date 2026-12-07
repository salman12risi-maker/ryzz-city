# RYZZ CITY 0.1 — Ubuntu Edition

Prototipe game 3D open-world berbasis browser. Ubuntu menjalankan server lokal; game dimainkan lewat Firefox atau Chrome.

## Jalankan di Ubuntu

```bash
git clone https://github.com/salman12risi-maker/ryzz-city.git
cd ryzz-city
bash START-UBUNTU.sh
```

Buka browser ke http://127.0.0.1:8000 jika tidak terbuka otomatis. Biarkan Terminal tetap berjalan. Tekan Ctrl+C untuk menghentikan server.

Jika Python 3 belum ada:
```bash
sudo apt update
sudo apt install python3 -y
```

Jika port 8000 sedang dipakai:
```bash
PORT=8001 bash START-UBUNTU.sh
```

## Kontrol
- WASD / tombol panah: bergerak atau mengemudi
- Shift: berlari saat berjalan
- Space: melompat saat berjalan / rem saat mengemudi
- E: masuk atau keluar mobil saat dekat
- R: reset mobil dan perbaiki bodi
- Seret mouse: putar kamera

## Isi prototipe
- Kota prosedural yang dimuat per area saat pemain menjelajah
- Karakter orang ketiga dengan model sementara
- Sedan yang dapat dikendarai
- Fisika kendaraan, suspensi, dan tabrakan
- Deformasi visual pada beberapa panel bodi dan bumper yang dapat terlepas pada benturan kuat
- Kontrol sentuh untuk browser mobile

## Batasan
Ini prototipe awal, belum setara GTA 5 dan belum memiliki manusia fotorealistis, lalu lintas AI, misi, interior mobil lengkap, atau simulasi penghancuran seluruh rangka. Untuk model humanoid sendiri, gunakan file .glb yang memiliki rig dan klip animasi melalui tombol IMPORT CHARACTER GLB.

Internet diperlukan untuk memuat Three.js dan Rapier dari CDN.