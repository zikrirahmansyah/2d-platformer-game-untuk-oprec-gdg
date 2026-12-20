# 2D Platformer

Game 2D platformer sederhana yang dibuat dengan **Godot 4.5.1 (GDScript)** untuk tugas open recruitment GDGoC, divisi Game Development (jalur Game Programmer).

Kamu mengendalikan seorang astronot yang harus melewati rintangan, mengumpulkan koin, dan mencapai bendera di ujung level.

## Fitur

- Pergerakan pemain dengan animasi diam, jalan, dan lompat, serta karakter menghadap kiri dan kanan
- Kamera yang mengikuti pemain
- Koin yang bisa dikumpulkan, dengan penghitung di layar (ikon koin)
- Bahaya: duri, jurang, dan musuh jeli yang berpatroli dan berbalik di tepi platform
- Bendera sebagai tujuan akhir
- Layar **Game Over** dan **Menang** dengan tombol restart
- Latar berlapis (parallax)
- Musik latar dan efek suara (koin, lompat, mati, menang)

## Kontrol

| Aksi | Tombol |
| --- | --- |
| Bergerak kiri / kanan | Panah kiri / kanan (atau A / D) |
| Lompat | Spasi |

## Cara menjalankan

1. Pasang **Godot 4.5.1** dari [godotengine.org](https://godotengine.org/download).
2. Buka Godot, pilih **Import**, lalu pilih file `project.godot` di folder `2d-platformer`.
3. Tekan **F5** untuk menjalankan game.

Saat pertama kali dibuka, Godot akan membuat folder `.godot` secara otomatis. Itu normal.

## Struktur folder

```
2d-platformer/
├── assets/     gambar tileset, musik, dan efek suara
├── scenes/     scene: world, player, coin, spike, flag, enemy
├── scripts/    script GDScript
└── project.godot
```

## Kredit

- Grafis: [Kenney Pixel Platformer](https://kenney.nl/assets/pixel-platformer) (lisensi CC0)

## Pembuat

M. Zikri Rahmansyah, Teknik Informatika, Universitas Sriwijaya
